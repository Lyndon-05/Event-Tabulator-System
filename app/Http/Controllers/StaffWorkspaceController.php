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
        $profileEntries = collect(); $profiles = collect(); $profileDivisions = collect();
        $profilesAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles') && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_divisions');
        $eventsAvailable = true;
        if ($role === 'Event Organizer') {
            try {
                $events = DB::table('competitions')
                    ->select('event_id', 'event_name', 'event_category', 'event_date', 'status', 'description', 'is_published')
                    ->orderBy('event_date')->orderBy('event_id')->get();
                if (\Illuminate\Support\Facades\Schema::hasTable('competition_event_schedules')) {
                    $schedules = DB::table('competition_event_schedules')->whereIn('event_id', $events->pluck('event_id'))->get()->keyBy('event_id');
                    foreach ($events as $event) {
                        $schedule = $schedules->get($event->event_id);
                        $event->venue = $schedule->venue ?? null;
                        $event->start_time = $schedule->start_time ?? null;
                        $event->end_time = $schedule->end_time ?? null;
                    }
                }
                $pageantCandidates = DB::table('competition_participants as p')
                    ->join('students as s', 's.student_id', '=', 'p.student_id')
                    ->where('p.status', 'Active')
                    ->whereExists(fn ($q) => $q->selectRaw('1')->from('enrollments as e')->whereColumn('e.student_id', 's.student_id')->where('e.enrollment_status', 'Confirmed'))
                    ->orderBy('p.last_name')->orderBy('p.first_name')
                    ->get(['p.participant_id', 'p.first_name', 'p.last_name', 's.student_number']);
                if ($profilesAvailable) {
                    $profileEntries = DB::table('competition_entries as e')->join('competition_participants as p','p.participant_id','=','e.participant_id')->whereIn('e.event_id',$events->pluck('event_id'))->where('e.status','Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->select('e.entry_id','e.event_id','e.entry_code','p.first_name','p.last_name')->get();
                    $profiles = DB::table('competition_pageant_candidate_profiles')->whereIn('entry_id',$profileEntries->pluck('entry_id'))->get()->keyBy('entry_id');
                    $profileDivisions = DB::table('competition_pageant_divisions')->whereIn('entry_id',$profileEntries->pluck('entry_id'))->get()->keyBy('entry_id');
                }
            } catch (QueryException $exception) {
                report($exception);
                $eventsAvailable = false;
            }
        }
        return response()->view('staff.workspace', compact('user', 'events', 'eventsAvailable', 'pageantCandidates', 'profilesAvailable', 'profileEntries', 'profiles', 'profileDivisions'))->header('Cache-Control', 'no-store, private');
    }
}