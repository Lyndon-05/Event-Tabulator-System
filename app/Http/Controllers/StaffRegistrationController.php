<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Validation\ValidationException;
class StaffRegistrationController
{
    private const ROLES = ['organizer' => 'Event Organizer', 'judge' => 'Judge', 'tabulator' => 'Tabulator'];
    public function show(string $role) { abort_unless(isset(self::ROLES[$role]), 404); return view('staff.register', ['role' => $role, 'roleLabel' => self::ROLES[$role]]); }
    public function store(Request $request, string $role)
    {
        abort_unless(isset(self::ROLES[$role]), 404);
        $data = $request->validate([
            'full_name' => ['required','string','max:150'],
            'username' => ['required','string','max:50','alpha_dash:ascii',Rule::unique('users','username'),Rule::unique('competition_staff_requests','username')],
            'password' => ['required','string','min:8','max:72','confirmed'],
        ]);
        try {
            DB::table('competition_staff_requests')->insert(['full_name'=>$data['full_name'],'username'=>$data['username'],'password_hash'=>Hash::make($data['password']),'requested_role'=>self::ROLES[$role],'status'=>'Pending','created_at'=>now(),'updated_at'=>now()]);
        } catch (UniqueConstraintViolationException $e) { throw ValidationException::withMessages(['username'=>'This username is already in use.']); }
        return redirect()->route('staff.login', $role)->with('status', 'Your application was submitted. An event administrator must review it before you can sign in.');
    }
}
