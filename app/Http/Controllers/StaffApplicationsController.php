<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;
use Illuminate\Database\UniqueConstraintViolationException;
use App\Support\EventRoles;

class StaffApplicationsController
{
    public function index()
    {
        $requests = DB::table('competition_staff_requests')->select('id', 'full_name', 'username', 'requested_role', 'status', 'created_at')->orderByDesc('id')->get();
        $employees = DB::table('employee_details as e')->join('users as u', 'u.user_id', '=', 'e.user_id')
            ->where('e.employment_status', 'Active')->where('u.status', 'Active')
            ->orderBy('u.full_name')->get(['u.user_id', 'u.full_name', 'u.username', 'e.employee_code']);
        $students = DB::table('students as s')->join('users as u', 'u.student_id', '=', 's.student_id')
            ->where('s.record_status', 'Active')->where('u.status', 'Active')
            ->orderBy('s.last_name')->orderBy('s.first_name')
            ->get(['u.user_id', 'u.username', 's.first_name', 's.last_name', 's.student_number']);
        return view('admin.staff-accounts', compact('requests', 'employees', 'students'));
    }
    private function roleId(string $role): int
    {
        if (!isset(EventRoles::STAFF[$role])) throw ValidationException::withMessages(['role'=>'Invalid event role.']);
        $name = EventRoles::STAFF[$role];
        // The unique role name handles concurrent first-use requests. Never reactivate a disabled role.
        DB::table('access_roles')->insertOrIgnore(['role_name'=>$name, 'description'=>'Event Tabulation '.$role.' access', 'is_active'=>true]);
        $record = DB::table('access_roles')->where('role_name', $name)->lockForUpdate()->first();
        if (!$record || !$record->is_active) throw ValidationException::withMessages(['role'=>'This event role is disabled. Ask the OneCampus administrator to review it.']);
        return (int) $record->role_id;
    }

    public function review(Request $request, int $id)
    {
        $data=$request->validate(['decision'=>['required',Rule::in(['approve','reject'])]]);
        try {
            DB::transaction(function () use ($request,$id,$data) {
                $application=DB::table('competition_staff_requests')->where('id',$id)->lockForUpdate()->first();
                abort_unless($application,404);
                if ($application->status !== 'Pending') throw ValidationException::withMessages(['decision'=>'This application has already been reviewed.']);
                $userId=null;
                if ($data['decision']==='approve') {
                    $roleId=$this->roleId($application->requested_role);
                    if (DB::table('users')->where('username',$application->username)->exists()) throw ValidationException::withMessages(['decision'=>'The username is already in use. Existing OneCampus accounts must be handled by their administrator.']);
                    $userId=DB::table('users')->insertGetId(['user_uid'=>(string)Str::uuid(),'full_name'=>$application->full_name,'username'=>$application->username,'password_hash'=>$application->password_hash,'status'=>'Active','must_change_password'=>false]);
                    DB::table('user_access_roles')->insert(['user_id'=>$userId,'role_id'=>$roleId,'module_code'=>EventRoles::MODULE]);
                }
                DB::table('competition_staff_requests')->where('id',$id)->update(['status'=>$data['decision']==='approve'?'Approved':'Rejected','reviewed_by'=>$request->session()->get('admin_id'),'reviewed_at'=>now(),'updated_at'=>now(),'user_id'=>$userId,'password_hash'=>'']);
            });
        } catch (UniqueConstraintViolationException $e) { throw ValidationException::withMessages(['decision'=>'The username is already in use.']); }
        return redirect()->route('staff.accounts')->with('success', 'Application reviewed.');
    }

    public function create(Request $request)
    {
        $data=$request->validate(['full_name'=>['required','string','max:150'],'username'=>['required','string','max:50','alpha_dash:ascii',Rule::unique('users','username'),Rule::unique('competition_staff_requests','username')],'role'=>['required',Rule::in(['Judge'])],'password'=>['required','string','min:8','max:72','confirmed']]);
        try {
            DB::transaction(function () use ($data) {
                $roleId=$this->roleId($data['role']);
                $id=DB::table('users')->insertGetId(['user_uid'=>(string)Str::uuid(),'full_name'=>$data['full_name'],'username'=>$data['username'],'password_hash'=>Hash::make($data['password']),'status'=>'Active','must_change_password'=>true]);
                DB::table('user_access_roles')->insert(['user_id'=>$id,'role_id'=>$roleId,'module_code'=>EventRoles::MODULE]);
            });
        } catch (UniqueConstraintViolationException $e) { throw ValidationException::withMessages(['username'=>'This username is already in use.']); }
        return redirect()->route('staff.accounts')->with('success','Account created. Share the temporary password securely.');
    }

    public function assignExisting(Request $request)
    {
        $data = $request->validate([
            'role' => ['required', Rule::in(['Event Organizer', 'Tabulator'])],
            'user_id' => ['required', 'integer', 'min:1'],
        ]);
        DB::transaction(function () use ($data) {
            $user = DB::table('users')->where('user_id', $data['user_id'])->where('status', 'Active')->lockForUpdate()->first();
            $employee = $user && DB::table('employee_details')->where('user_id', $user->user_id)->where('employment_status', 'Active')->exists();
            $student = $user && $user->student_id && DB::table('students')->where('student_id', $user->student_id)->where('record_status', 'Active')->exists();
            if (!$user || (!$employee && !($data['role'] === 'Tabulator' && $student))) {
                throw ValidationException::withMessages(['user_id' => 'Choose an eligible active employee or student for this role.']);
            }
            $roleId = $this->roleId($data['role']);
            if (DB::table('user_access_roles')->where('user_id', $user->user_id)->where('role_id', $roleId)->where('module_code', EventRoles::MODULE)->exists()) {
                throw ValidationException::withMessages(['user_id' => 'This person already has the selected event role.']);
            }
            DB::table('user_access_roles')->insert(['user_id' => $user->user_id, 'role_id' => $roleId, 'module_code' => EventRoles::MODULE]);
        });
        return redirect()->route('staff.accounts')->with('success', 'Event role assigned. The person can use their existing account.');
    }
}
