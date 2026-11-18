<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class TemporaryPasswordController
{
    public function show(Request $request)
    {
        abort_unless($request->session()->has('password_change_user'), 403);
        return response()->view('staff.change-password')->header('Cache-Control', 'no-store, private');
    }

    public function update(Request $request)
    {
        $id = $request->session()->get('password_change_user');
        abort_unless($id, 403);
        $data = $request->validate(['current_password' => ['required', 'string', 'max:72'], 'password' => ['required', 'string', 'min:8', 'max:72', 'confirmed', 'different:current_password']]);
        $user = DB::table('users')->where('user_id', $id)->where('status', 'Active')->where('must_change_password', true)->first();
        if (!$user || !Hash::check($data['current_password'], $user->password_hash)) {
            throw ValidationException::withMessages(['current_password' => 'The temporary password is incorrect or no longer valid.']);
        }
        $changed = DB::table('users')->where('user_id', $id)->where('status', 'Active')->where('must_change_password', true)->where('password_hash', $user->password_hash)
            ->update(['password_hash' => Hash::make($data['password']), 'must_change_password' => false]);
        abort_unless($changed, 409);
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('login')->with('status', 'Password changed. Sign in with your new password.');
    }
}