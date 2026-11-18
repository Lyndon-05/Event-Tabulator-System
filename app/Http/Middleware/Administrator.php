<?php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Support\EventAdministrator;

class Administrator
{
    public function handle(Request $request, Closure $next)
    {
        if ($request->session()->has('admin_id') && $request->session()->has('tabulator_id')) {
            $request->session()->forget(['admin_id', 'tabulator_id']);
            return redirect()->route('login');
        }
        $user = DB::table('users')->where('user_id', $request->session()->get('admin_id'))->where('status', 'Active')->first();
        if (!EventAdministrator::allows($user)) {
            $request->session()->forget('admin_id');
            return redirect()->route('login');
        }
        if (!empty($user->must_change_password)) {
            $request->session()->forget('admin_id');
            return redirect()->route('login')->withErrors(['username' => 'Please sign in again to change your temporary password.']);
        }
        view()->share('adminUser', $user);
        return $next($request);
    }
}