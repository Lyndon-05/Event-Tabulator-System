<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TabulatorPageantController
{
    public function candidatePhoto(Request $request, int $judge, int $entry)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        abort_unless(\Illuminate\Support\Facades\Schema::hasTable('competition_participant_photos'), 404);
        $candidate = DB::table('competition_pageant_panel_judges as j')
            ->join('competitions as e', 'e.event_id', '=', 'j.event_id')
            ->join('competition_entries as en', 'en.event_id', '=', 'j.event_id')
            ->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
            ->join('competition_participant_photos as photo', 'photo.participant_id', '=', 'p.participant_id')
            ->where('j.id', $judge)->where('j.active_user_id', $user->user_id)->whereNull('j.deleted_at')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])
            ->where('en.entry_id', $entry)->where('en.status', 'Registered')->whereNull('en.team_id')->whereNotNull('p.student_id')
            ->select('photo.filename')->first();
        $filename = $candidate->filename ?? null;
        abort_unless($filename && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $filename), 404);
        $disk = ParticipantPhotoController::disk();
        abort_unless($disk->exists($filename), 404);
        return $disk->response($filename, null, ['Cache-Control'=>'private, no-store', 'X-Content-Type-Options'=>'nosniff']);
    }

    public function currentCategory(Request $request, int $judge)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        $assignment = DB::table('competition_pageant_panel_judges as j')->join('competitions as e', 'e.event_id', '=', 'j.event_id')
            ->where('j.id', $judge)->where('j.active_user_id', $user->user_id)->whereNull('j.deleted_at')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->select('j.event_id')->first();
        abort_unless($assignment, 403);
        $current = DB::table('competition_pageant_categories')->where('event_id', $assignment->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
        $ready = true;
        if ($current !== null) {
            $category = DB::table('competition_pageant_categories')->where('id',$current)->first();
            try { \App\Support\PageantAdvancement::entries($category); } catch (\Illuminate\Validation\ValidationException $exception) { $ready = false; }
        }
        return response()->json(['category_id'=>$current === null ? null : (int) $current, 'ready'=>$ready])->header('Cache-Control', 'no-store, private');
    }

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
            ->when($pageantName, fn ($query) => \App\Support\PageantNames::query($query, $selectedPageant, 'e.event_name'))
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

        $pairs = DB::table('competition_pageant_judge_tabulator_pairs as pair')->join('competition_judges as j', 'j.assignment_id', '=', 'pair.assignment_id')->join('competitions as e', 'e.event_id', '=', 'j.event_id')->join('users as judge', 'judge.user_id', '=', 'j.judge_user_id')->where('pair.active_user_id', $user->user_id)->where('j.status', 'Active')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->when($pageantName, fn ($query) => \App\Support\PageantNames::query($query, $selectedPageant, 'e.event_name'))->select('j.assignment_id', 'j.event_id', 'e.event_name', 'judge.full_name as judge_name')->get();
        $pairConfigured = DB::table('competition_pageant_categories')->whereIn('event_id', $pairs->pluck('event_id'))->distinct()->pluck('event_id');
        $pairOpen = DB::table('competition_pageant_categories')->whereIn('event_id', $pairs->pluck('event_id'))->whereNull('closed_at')->distinct()->pluck('event_id');
        $pairs = $pairs->reject(fn ($pair) => $pairConfigured->contains($pair->event_id) && !$pairOpen->contains($pair->event_id))->values();
        $rounds = DB::table('competition_pageant_rounds')->whereIn('event_id', $pairs->pluck('event_id'))->orderBy('round_order')->get();
        $criteria = DB::table('competition_pageant_round_criteria')->whereIn('round_id', $rounds->pluck('id'))->get();
        $candidates = DB::table('competition_entries as en')->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')->whereIn('en.event_id', $pairs->pluck('event_id'))->where('en.status', 'Registered')->whereNotNull('p.student_id')->whereNull('en.team_id')->select('en.entry_id', 'en.entry_code', 'en.event_id', 'p.first_name', 'p.last_name')->orderBy('en.entry_code')->get();
        $submitted = DB::table('competition_pageant_round_scores as s')->join('competition_pageant_round_criteria as c', 'c.id', '=', 's.criterion_id')->whereIn('s.assignment_id', $pairs->pluck('assignment_id'))->select('s.assignment_id', 's.entry_id', 'c.round_id')->distinct()->get();
        $panelJudges = DB::table('competition_pageant_panel_judges as j')->join('competitions as e', 'e.event_id', '=', 'j.event_id')->where('j.active_user_id', $user->user_id)->whereNull('j.deleted_at')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->when($pageantName, fn ($query) => \App\Support\PageantNames::query($query, $selectedPageant, 'e.event_name'))->select('j.*', 'e.event_name')->get();
        $panelCategories = DB::table('competition_pageant_categories')->whereIn('event_id', $panelJudges->pluck('event_id'))->whereNull('closed_at')->orderBy('category_order')->get();
        $configuredEventIds = DB::table('competition_pageant_categories')->whereIn('event_id', $panelJudges->pluck('event_id'))->distinct()->pluck('event_id');
        // Keep unconfigured events visible so the tabulator knows setup is pending.
        // Hide only events that have categories and all of them are closed.
        $panelJudges = $panelJudges->filter(fn ($judge) => !$configuredEventIds->contains($judge->event_id) || $panelCategories->contains('event_id', $judge->event_id))->values();
        $allConfigured = DB::table('competition_pageant_categories')->whereIn('event_id', $events->pluck('event_id'))->distinct()->pluck('event_id');
        $allOpen = DB::table('competition_pageant_categories')->whereIn('event_id', $events->pluck('event_id'))->whereNull('closed_at')->distinct()->pluck('event_id');
        $events = $events->reject(fn ($event) => $allConfigured->contains($event->event_id) && !$allOpen->contains($event->event_id))->values();
        $panelCandidates = DB::table('competition_entries as en')->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')->whereIn('en.event_id', $panelJudges->pluck('event_id'))->where('en.status', 'Registered')->whereNull('en.team_id')->whereNotNull('p.student_id')->select('en.entry_id', 'en.entry_code', 'en.event_id', 'p.first_name', 'p.last_name')->orderBy('en.entry_code')->get();
        $photoEntryIds = \Illuminate\Support\Facades\Schema::hasTable('competition_participant_photos')
            ? DB::table('competition_entries as en')->join('competition_participant_photos as photo', 'photo.participant_id', '=', 'en.participant_id')->whereIn('en.entry_id', $panelCandidates->pluck('entry_id'))->pluck('en.entry_id')->all() : [];
        $advancementPending = [];
        foreach ($panelCategories->groupBy('event_id') as $eventId => $eventCategories) {
            $currentCategory = $eventCategories->first();
            try {
                $eligible = \App\Support\PageantAdvancement::entries($currentCategory);
                if ($eligible !== null) $panelCandidates = $panelCandidates->reject(fn ($candidate) => $candidate->event_id == $eventId && !in_array((int)$candidate->entry_id,$eligible,true));
            } catch (\Illuminate\Validation\ValidationException $exception) {
                $advancementPending[] = (int)$eventId;
                $panelCandidates = $panelCandidates->reject(fn ($candidate) => $candidate->event_id == $eventId);
            }
        }
        $panelScores = DB::table('competition_pageant_category_scores')->whereIn('judge_id', $panelJudges->pluck('id'))->get();
        $divisionsAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_divisions');
        $divisions = $divisionsAvailable ? DB::table('competition_pageant_divisions')->whereIn('entry_id', $panelCandidates->pluck('entry_id'))->get()->keyBy('entry_id') : collect();
        if (\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles')) {
            $profiles = DB::table('competition_pageant_candidate_profiles')->whereIn('entry_id',$panelCandidates->pluck('entry_id'))->get()->keyBy('entry_id');
            foreach ($panelCandidates as $candidate) {
                $profile = $profiles->get($candidate->entry_id);
                $candidate->production_number = $profile->production_number ?? null;
                $candidate->display_name = $profile->display_name ?? null;
            }
        }
        $sheetLocksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks');
        $sheetLocks = $sheetLocksAvailable ? DB::table('competition_pageant_sheet_locks')->whereIn('judge_id', $panelJudges->pluck('id'))->get() : collect();
        $divisionLocksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_division_sheet_locks');
        $divisionLocks = $divisionLocksAvailable ? DB::table('competition_pageant_division_sheet_locks')->whereIn('judge_id', $panelJudges->pluck('id'))->get() : collect();
        $sheetThemes = \App\Support\PageantSheetTheme::forEvents($panelJudges->pluck('event_id'));
        return response()->view('staff.pageants', compact('user', 'events', 'entries', 'pairs', 'rounds', 'criteria', 'candidates', 'submitted', 'pageantName', 'activePageant', 'panelJudges', 'panelCategories', 'panelCandidates', 'panelScores', 'sheetLocks', 'sheetLocksAvailable', 'divisionsAvailable', 'divisions', 'divisionLocksAvailable', 'divisionLocks', 'advancementPending', 'photoEntryIds', 'sheetThemes'))->header('Cache-Control', 'no-store, private');
    }
}