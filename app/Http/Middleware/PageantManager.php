<?php

namespace App\Http\Middleware;

use App\Support\EventAdministrator;
use App\Support\EventRoles;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PageantManager
{
    public function handle(Request $request, Closure $next)
    {
        $session = $request->session();
        $admin = $session->get('admin_id');
        $staff = $session->get('staff_id');
        if (($admin && ($staff || $session->has('tabulator_id'))) || (!$admin && (!$staff || $session->get('staff_role') !== 'Event Organizer'))) {
            abort(403);
        }
        $user = DB::table('users')->where('user_id', $admin ?: $staff)->where('status', 'Active')->first();
        abort_unless($user && empty($user->must_change_password) && ($admin ? EventAdministrator::allows($user) : EventRoles::has($user, 'Event Organizer')), 403);
        $user->role = $admin ? 'Administrator' : 'Event Organizer';
        $request->attributes->set('pageantManager', $user);
        return $next($request);
    }
}