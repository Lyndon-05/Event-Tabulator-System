<?php
namespace App\Support;

use Illuminate\Support\Facades\DB;

class EventRoles
{
    public const MODULE = 'event';
    public const STAFF = ['Event Organizer' => 'Event Tabulation Organizer', 'Judge' => 'Event Tabulation Judge', 'Tabulator' => 'Event Tabulation Tabulator'];

    public static function users(string $role)
    {
        if (!isset(self::STAFF[$role])) throw new \InvalidArgumentException('Unknown event role');
        return DB::table('users as u')->where('u.status', 'Active')->whereExists(function ($q) use ($role) {
            $q->selectRaw('1')->from('user_access_roles as a')->join('access_roles as r', 'r.role_id', '=', 'a.role_id')
                ->whereColumn('a.user_id', 'u.user_id')->where('a.module_code', self::MODULE)
                ->where('r.role_name', self::STAFF[$role])->where('r.is_active', true);
        });
    }

    public static function has(?object $user, string $role): bool
    {
        return $user && $user->status === 'Active' && isset(self::STAFF[$role])
            && DB::table('user_access_roles as assignment')->join('access_roles as role', 'role.role_id', '=', 'assignment.role_id')
                ->where('assignment.user_id', $user->user_id)->where('assignment.module_code', self::MODULE)
                ->where('role.role_name', self::STAFF[$role])->where('role.is_active', true)->exists();
    }
}