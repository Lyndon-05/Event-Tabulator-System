<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class OrganizerPageantOverviewController
{
    public function index(Request $request)
    {
        $user = DB::table('users')->where('user_id', $request->session()->get('staff_id'))->where('status', 'Active')->first();
        $user->role = 'Event Organizer';
        $events = $judges = $categories = $candidates = collect();
        $available = true;
        try {
            $events = DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant'])->orderBy('event_name')->get(['event_id', 'event_name', 'event_date', 'status', 'is_published']);
            $judges = DB::table('competition_pageant_panel_judges as j')->join('users as p', 'p.user_id', '=', 'j.primary_user_id')->join('users as b', 'b.user_id', '=', 'j.backup_user_id')->whereNull('j.deleted_at')->whereIn('j.event_id', $events->pluck('event_id'))->select('j.event_id', 'j.label', 'j.primary_user_id', 'j.active_user_id', 'p.full_name as primary_name', 'b.full_name as backup_name')->orderBy('j.label')->get();
            $categories = DB::table('competition_pageant_categories')->whereIn('event_id', $events->pluck('event_id'))->orderBy('category_order')->get();
            $candidates = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->whereIn('e.event_id', $events->pluck('event_id'))->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->select('e.event_id', 'e.entry_code', 'p.first_name', 'p.last_name')->orderBy('e.entry_code')->get();
        } catch (QueryException $exception) {
            report($exception);
            $available = false;
        }
        return response()->view('staff.organizer-pageants', compact('user', 'events', 'judges', 'categories', 'candidates', 'available'))->header('Cache-Control', 'no-store, private');
    }
}