<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use App\Support\EventAdministrator;
use App\Support\EventRoles;

class LoginController
{
    private const ROLES = ['organizer' => 'Event Organizer', 'judge' => 'Judge', 'tabulator' => 'Tabulator'];
    public function show() { return view('login'); }
    public function showRole(string $role) { abort_unless(isset(self::ROLES[$role]), 404); return view('staff.login', ['role' => $role, 'roleLabel' => self::ROLES[$role]]); }
    public function loginRole(Request $request, string $role) { abort_unless(isset(self::ROLES[$role]), 404); return $this->authenticate($request, self::ROLES[$role]); }
    public function login(Request $request)
    {
        return $this->authenticate($request, null);
    }
    private function authenticate(Request $request, ?string $role)
    {
        $data = $request->validate(['username'=>'required|string|max:50', 'password'=>'required|string|max:255']);
        $query = DB::table('users')->where('username', $data['username'])->where('status', 'Active');
        $user = $query->first();
        if (!$user || !Hash::check($data['password'], $user->password_hash)) {
            return back()->withErrors(['username'=>'Incorrect username or password.'])->withInput($request->only('username'));
        }
        $isAdmin = $role === null && EventAdministrator::allows($user);
        $selectedRole = $role ?? ($isAdmin ? null : 'Tabulator');
        if (!$isAdmin && (!$selectedRole || !EventRoles::has($user, $selectedRole))) {
            return back()->withErrors(['username'=>'Incorrect username or password.'])->withInput($request->only('username'));
        }
        $request->session()->regenerate();
        $request->session()->forget(['admin_id', 'tabulator_id', 'staff_id', 'password_change_user']);
        if (!empty($user->must_change_password)) {
            $request->session()->put('password_change_user', $user->user_id);
            return redirect()->route('staff.password');
        }
        $key = $isAdmin ? 'admin_id' : ($selectedRole === 'Tabulator' ? 'tabulator_id' : 'staff_id');
        $request->session()->put($key, $user->user_id);
        if ($key === 'staff_id') $request->session()->put('staff_role', $selectedRole);
        return $isAdmin ? redirect()->route('page', 'dashboard') : ($selectedRole === 'Tabulator' ? redirect()->route('sports.index') : redirect()->route('staff.workspace'));
    }
    public function logout(Request $request)
    {
        $request->session()->invalidate(); $request->session()->regenerateToken();
        return redirect()->route('login');
    }
}