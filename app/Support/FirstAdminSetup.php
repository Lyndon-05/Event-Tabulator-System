<?php
namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class FirstAdminSetup
{
    public const MARKER = 'first_admin_initialized';

    public static function tokenFile(): string { return storage_path('app/private/event-admin-setup.token'); }

    public static function create(array $data): void
    {
        $path = self::tokenFile();
        $stored = @file_get_contents($path);
        $parts = is_string($stored) ? explode(':', trim($stored), 2) : [];
        if (count($parts) !== 2 || !ctype_digit($parts[0]) || (int) $parts[0] < time() || !hash_equals($parts[1], hash('sha256', $data['setup_token']))) {
            throw ValidationException::withMessages(['setup_token' => 'The setup code is invalid or expired. Generate a new code on the application host.']);
        }
        DB::transaction(function () use ($data) {
            // The unique role name serializes concurrent setup attempts even across hosts.
            DB::table('access_roles')->insertOrIgnore(['role_name' => EventAdministrator::ROLE, 'description' => 'Administrator for Event Tabulation', 'is_active' => true]);
            $role = DB::table('access_roles')->where('role_name', EventAdministrator::ROLE)->lockForUpdate()->first();
            if (!$role || !$role->is_active) throw ValidationException::withMessages(['setup_token' => 'The event administrator role is inactive. Contact the OneCampus administrator.']);
            $initialized = DB::table('system_settings')->where('module_code', EventAdministrator::MODULE)->where('setting_key', self::MARKER)->exists();
            $assigned = DB::table('user_access_roles')->where('module_code', EventAdministrator::MODULE)->where('role_id', $role->role_id)->exists();
            if ($initialized || $assigned) throw ValidationException::withMessages(['setup_token' => 'First-administrator setup is already complete or an administrator has already been assigned.']);
            $id = DB::table('users')->insertGetId([
                'user_uid' => (string) Str::uuid(), 'username' => $data['username'], 'full_name' => $data['full_name'],
                'password_hash' => Hash::make($data['password']), 'status' => 'Active', 'must_change_password' => false,
            ]);
            DB::table('user_access_roles')->insert(['user_id' => $id, 'role_id' => $role->role_id, 'module_code' => EventAdministrator::MODULE]);
            DB::table('system_settings')->insert(['module_code' => EventAdministrator::MODULE, 'setting_key' => self::MARKER, 'setting_value' => '1']);
        }, 3);
        // A leftover token is harmless: the database marker prevents further setup.
        @unlink($path);
    }
}