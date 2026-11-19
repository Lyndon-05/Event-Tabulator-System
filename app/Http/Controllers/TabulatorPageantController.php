<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TabulatorPageantController
{
    public function index(Request $request)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        $pageantNames = \App\Support\PageantNames::LABELS + ['mr-and-ms-asian'=>'Mr. & Ms. ADFC', 'queen-of-asian'=>'Queen of Asian', 'queen-adfc'=>'Queen of Asian'];
        $selectedPageant = $request->query('pageant');
        abort_if($selectedPageant !== null && (!is_string($selectedPageant) || !isset($pageantNames[$selectedPageant])), 404);
        $activePageant = match ($selectedPageant) { 'mr-and-ms-asian' => 'mr-ms-adfc', 'queen-of-asian', 'queen-adfc' => 'queen-asian', default => $selectedPageant };
        $pageantName = $selectedPageant === null ? null : $pageantNames[$selectedPageant];

        $events = DB::table('competitions as e')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])
            ->when($pageantName, fn ($query) => $query->whereIn(DB::raw('LOWER(TRIM(e.event_name))'), \App\Support\PageantNames::matches($selectedPageant)))
            ->whereExists(function ($query) use ($user) {
                $query->selectRaw('1')->from('competition_tabulator_assignments as a')
                    ->whereColumn('a.event_id', 'e.event_id')->where('a.user_id', $user->user_id);
            })->select('e.event_id', 'e.event_name', 'e.event_date', 'e.status', 'e.is_published')
            ->orderBy('e.event_name')->get();

        $entries = DB::table('competition_entries as en')->whereIn('en.event_id', $events->pluck('event_id'))
            ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
            ->leftJoin('competition_teams as t', 't.team_id', '=', 'en.team_id')
            ->leftJoin('competition_results as r', 'r.entry_id', '=', 'en.entry_id')
            ->select('en.event_id', 'en.entry_code', 'en.status', 'p.first_name', 'p.last_name', 't.team_name', 'r.total_score', 'r.rank_position', 'r.result_status')
            ->orderBy('en.entry_code')->get();

        $pairs = DB::table('competition_pageant_judge_tabulator_pairs as pair')->join('competition_judges as j', 'j.assignment_id', '=', 'pair.assignment_id')->join('competitions as e', 'e.event_id', '=', 'j.event_id')->join('users as judge', 'judge.user_id', '=', 'j.judge_user_id')->where('pair.active_user_id', $user->user_id)->where('j.status', 'Active')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->when($pageantName, fn ($query) => $query->whereIn(DB::raw('LOWER(TRIM(e.event_name))'), \App\Support\PageantNames::matches($selectedPageant)))->select('j.assignment_id', 'j.event_id', 'e.event_name', 'judge.full_name as judge_name')->get();
        $rounds = DB::table('competition_pageant_rounds')->whereIn('event_id', $pairs->pluck('event_id'))->orderBy('round_order')->get();
        $criteria = DB::table('competition_pageant_round_criteria')->whereIn('round_id', $rounds->pluck('id'))->get();
        $candidates = DB::table('competition_entries as en')->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')->whereIn('en.event_id', $pairs->pluck('event_id'))->where('en.status', 'Registered')->whereNotNull('p.student_id')->whereNull('en.team_id')->select('en.entry_id', 'en.entry_code', 'en.event_id', 'p.first_name', 'p.last_name')->orderBy('en.entry_code')->get();
        $submitted = DB::table('competition_pageant_round_scores as s')->join('competition_pageant_round_criteria as c', 'c.id', '=', 's.criterion_id')->whereIn('s.assignment_id', $pairs->pluck('assignment_id'))->select('s.assignment_id', 's.entry_id', 'c.round_id')->distinct()->get();
        $panelJudges = DB::table('competition_pageant_panel_judges as j')->join('competitions as e', 'e.event_id', '=', 'j.event_id')->where('j.active_user_id', $user->user_id)->whereNull('j.deleted_at')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->when($pageantName, fn ($query) => $query->whereIn(DB::raw('LOWER(TRIM(e.event_name))'), \App\Support\PageantNames::matches($selectedPageant)))->select('j.*', 'e.event_name')->get();
        $panelCategories = DB::table('competition_pageant_categories')->whereIn('event_id', $panelJudges->pluck('event_id'))->whereNull('closed_at')->orderBy('category_order')->get();
        $panelCandidates = DB::table('competition_entries as en')->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')->whereIn('en.event_id', $panelJudges->pluck('event_id'))->where('en.status', 'Registered')->whereNull('en.team_id')->whereNotNull('p.student_id')->select('en.entry_id', 'en.entry_code', 'en.event_id', 'p.first_name', 'p.last_name')->orderBy('en.entry_code')->get();
        $panelScores = DB::table('competition_pageant_category_scores')->whereIn('judge_id', $panelJudges->pluck('id'))->get();
        $sheetLocksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks');
        $sheetLocks = $sheetLocksAvailable ? DB::table('competition_pageant_sheet_locks')->whereIn('judge_id', $panelJudges->pluck('id'))->get() : collect();
        return response()->view('staff.pageants', compact('user', 'events', 'entries', 'pairs', 'rounds', 'criteria', 'candidates', 'submitted', 'pageantName', 'activePageant', 'panelJudges', 'panelCategories', 'panelCandidates', 'panelScores', 'sheetLocks', 'sheetLocksAvailable'))->header('Cache-Control', 'no-store, private');
    }
}