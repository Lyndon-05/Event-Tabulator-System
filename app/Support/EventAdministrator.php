<?php
namespace App\Support;

use Illuminate\Support\Facades\DB;

class EventAdministrator
{
    public const MODULE = 'event';
    public const ROLE = 'Event Tabulation Administrator';

    public static function allows(?object $user): bool
    {
        if (!$user || $user->status !== 'Active') return false;
        return DB::table('user_access_roles as assignment')
            ->join('access_roles as role', 'role.role_id', '=', 'assignment.role_id')
            ->where('assignment.user_id', $user->user_id)
            ->where('assignment.module_code', self::MODULE)
            ->where('role.role_name', self::ROLE)
            ->where('role.is_active', true)->exists();
    }
}