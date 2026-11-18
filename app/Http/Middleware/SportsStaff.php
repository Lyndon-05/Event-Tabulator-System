<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Support\EventAdministrator;
use App\Support\EventRoles;

class SportsStaff
{
    public function handle(Request $request, Closure $next)
    {
        $adminId = $request->session()->get('admin_id');
        $tabulatorId = $request->session()->get('tabulator_id');
        // Ambiguous sessions must not elevate privileges.
        if ($request->session()->has('admin_id') && $request->session()->has('tabulator_id')) {
            $request->session()->forget(['admin_id', 'tabulator_id']);
            return redirect()->route('login');
        }
        $user = DB::table('users')->where('user_id', $adminId ?: $tabulatorId)
            ->where('status', 'Active')->first();
        if (!$user || ($adminId ? !EventAdministrator::allows($user) : !EventRoles::has($user, 'Tabulator'))) {
            $request->session()->forget(['admin_id', 'tabulator_id']);
            return redirect()->route('login');
        }
        if (!empty($user->must_change_password)) {
            $request->session()->forget(['admin_id', 'tabulator_id']);
            return redirect()->route('login')->withErrors(['username' => 'Please sign in again to change your temporary password.']);
        }

        $user = clone $user; $user->role = $adminId ? 'Administrator' : 'Tabulator';
        $request->attributes->set('staffUser', $user);
        view()->share('staffUser', $user);
        return $next($request);
    }
}
