<?php

namespace App\Http\Middleware;

use App\Support\EventRoles;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class Organizer
{
    public function handle(Request $request, Closure $next)
    {
        $user = DB::table('users')->where('user_id', $request->session()->get('staff_id'))->where('status', 'Active')->first();
        if ($request->session()->get('staff_role') !== 'Event Organizer' || !EventRoles::has($user, 'Event Organizer') || !empty($user->must_change_password)) {
            return redirect()->route('login');
        }
        return $next($request);
    }
}