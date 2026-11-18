<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Support\EventRoles;
use Illuminate\Database\QueryException;

class StaffWorkspaceController
{
    public function show(Request $request)
    {
        $role = $request->session()->get('staff_role');
        $user = DB::table('users')->where('user_id', $request->session()->get('staff_id'))->where('status', 'Active')->first();
        if (!in_array($role, ['Event Organizer', 'Judge'], true) || !EventRoles::has($user, $role) || !empty($user->must_change_password)) {
            $request->session()->forget('staff_id');
            return redirect()->route('login');
        }
        $user->role = $role;
        $events = collect();
        $pageantCandidates = collect();
        $eventsAvailable = true;
        if ($role === 'Event Organizer') {
            try {
                $events = DB::table('competitions')
                    ->select('event_id', 'event_name', 'event_category', 'event_date', 'status', 'description', 'is_published')
                    ->orderBy('event_date')->orderBy('event_id')->get();
                $pageantCandidates = DB::table('competition_participants as p')
                    ->join('students as s', 's.student_id', '=', 'p.student_id')
                    ->where('p.status', 'Active')
                    ->whereExists(fn ($q) => $q->selectRaw('1')->from('enrollments as e')->whereColumn('e.student_id', 's.student_id')->where('e.enrollment_status', 'Confirmed'))
                    ->orderBy('p.last_name')->orderBy('p.first_name')
                    ->get(['p.participant_id', 'p.first_name', 'p.last_name', 's.student_number']);
            } catch (QueryException $exception) {
                report($exception);
                $eventsAvailable = false;
            }
        }
        return response()->view('staff.workspace', compact('user', 'events', 'eventsAvailable', 'pageantCandidates'))->header('Cache-Control', 'no-store, private');
    }
}