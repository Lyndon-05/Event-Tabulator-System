<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class PageantScoreReportController
{
    public function combined(\Illuminate\Http\Request $request, int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant' && (\App\Support\PageantNames::is($pageant->event_name, 'miss-sports') || \App\Support\PageantNames::is($pageant->event_name, 'queen-asian')), 404);
        $method = \App\Support\PageantCombinedSettings::method($event);
        if (!$method) throw \Illuminate\Validation\ValidationException::withMessages(['event'=>'No scoring system was saved for this event. An administrator data review is required.']);
        $result = \App\Support\PageantCombinedTopFive::calculate($event, $method);
        $profiles = Schema::hasTable('competition_pageant_candidate_profiles') ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event)->get()->keyBy('entry_id') : collect();
        foreach ($result['rows'] as &$row) {
            $profile = $profiles->get($row['entry']->entry_id);
            $row['number'] = $profile->production_number ?? $row['entry']->entry_code;
            $row['name'] = trim((string) ($profile->display_name ?? '')) ?: trim($row['entry']->first_name.' '.$row['entry']->last_name);
        }
        unset($row);
        return response()->view('admin.pageant-combined-top-five', compact('pageant', 'method', 'result'))->header('Cache-Control', 'no-store, private');
    }

    public function category(int $category)
    {
        $event = DB::table('competition_pageant_categories')->where('id', $category)->value('event_id');
        abort_if($event === null, 404);
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant', 404);
        $summary = \App\Support\PageantCategorySummary::calculate($category);
        $top = \App\Support\PageantCategorySummary::topFive($summary['rows']);
        return response()->view('admin.pageant-category-top-five-report', [
            'pageant'=>$pageant, 'category'=>$summary['category'], 'rows'=>$top['rows'],
            'cutoffTied'=>$top['cutoffTied'], 'snapshotAvailable'=>$summary['snapshotAvailable'],
        ])->header('Cache-Control', 'no-store, private');
    }

    public function show(int $event, ?int $categoryId = null)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant', 404);
        $categories = DB::table('competition_pageant_categories')->where('event_id', $event)->when($categoryId !== null, fn ($query) => $query->where('id', $categoryId))->orderBy('category_order')->get();
        abort_if($categoryId !== null && $categories->isEmpty(), 404);
        $scores = DB::table('competition_pageant_category_scores as s')
            ->join('competition_pageant_categories as c', 'c.id', '=', 's.category_id')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
            ->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
            ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->leftJoin('users as u', 'u.user_id', '=', 's.recorded_by')
            ->where('c.event_id', $event)->where('j.event_id', $event)->where('e.event_id', $event)->when($categoryId !== null, fn ($query) => $query->where('c.id', $categoryId))
            ->select('s.*', 'j.label as judge_label', 'j.deleted_at as judge_deleted_at', 'e.entry_code', 'e.status as entry_status', 'p.first_name', 'p.last_name', 'u.full_name as recorder_name')
            ->orderBy('e.entry_code')->orderBy('j.label')->get();
        $profilesAvailable = Schema::hasTable('competition_pageant_candidate_profiles');
        $profiles = $profilesAvailable ? DB::table('competition_pageant_candidate_profiles')->where('event_id',$event)->get()->keyBy('entry_id') : collect();
        $isMrMs = \App\Support\PageantNames::is($pageant->event_name, 'mr-ms-adfc');
        $divisionsAvailable = Schema::hasTable('competition_pageant_divisions');
        $divisions = $divisionsAvailable ? DB::table('competition_pageant_divisions as d')->join('competition_entries as e','e.entry_id','=','d.entry_id')->where('e.event_id',$event)->select('d.entry_id','d.division')->get()->keyBy('entry_id') : collect();
        $scoreTables = [];
        foreach ($categories as $category) {
            $categoryScores = $scores->where('category_id',$category->id);
            $judgeColumns = $categoryScores->unique('judge_id')->sortBy('judge_label')->values();
            if ($category->closed_at && Schema::hasTable('competition_pageant_category_roster_judges')) {
                $savedJudges = DB::table('competition_pageant_category_roster_judges')->where('category_id',$category->id)->get();
                foreach ($savedJudges as $savedJudge) if (!$judgeColumns->contains('judge_id',$savedJudge->judge_id)) $judgeColumns->push((object)['judge_id'=>$savedJudge->judge_id,'judge_label'=>$savedJudge->label,'judge_deleted_at'=>null]);
                $judgeColumns = $judgeColumns->sortBy('judge_label')->values();
            }
            $candidateRows = [];
            foreach ($categoryScores->groupBy('entry_id') as $entryId => $candidateScores) {
                $first = $candidateScores->first();
                $profile = $profiles->get($entryId);
                $candidateRows[] = ['entry_code'=>$first->entry_code, 'status'=>$first->entry_status, 'number'=>$profile->production_number ?? null, 'name'=>$profile->display_name ?? (trim(($first->first_name ?? '').' '.($first->last_name ?? '')) ?: 'Participant unavailable'), 'division'=>$divisions->get($entryId)->division ?? null, 'scores'=>$candidateScores->keyBy('judge_id')];
            }
            if ($category->closed_at && Schema::hasTable('competition_pageant_category_roster_entries')) {
                $savedEntries = DB::table('competition_pageant_category_roster_entries')->where('category_id',$category->id)->get();
                foreach ($savedEntries as $savedEntry) if (!$categoryScores->contains('entry_id',$savedEntry->entry_id)) {
                    $profile = $profiles->get($savedEntry->entry_id);
                    $candidateRows[] = ['entry_code'=>$savedEntry->entry_code, 'status'=>'Saved roster', 'number'=>$profile->production_number ?? null, 'name'=>$profile->display_name ?? trim($savedEntry->first_name.' '.$savedEntry->last_name), 'division'=>$divisions->get($savedEntry->entry_id)->division ?? null, 'scores'=>collect()];
                }
            }
            if ($isMrMs) {
                $groups = ['Mr.'=>[], 'Ms.'=>[], 'Division not assigned'=>[]];
                foreach ($candidateRows as $candidate) {
                    $group = match ($candidate['division']) { 'Mr'=>'Mr.', 'Ms'=>'Ms.', default=>'Division not assigned' };
                    $groups[$group][] = $candidate;
                }
                if (!$groups['Division not assigned']) unset($groups['Division not assigned']);
            } else $groups = ['Candidates'=>$candidateRows];
            $scoreTables[$category->id] = ['judges'=>$judgeColumns, 'groups'=>$groups];
        }
        $auditAvailable = Schema::hasTable('competition_pageant_score_audit');
        $audit = $auditAvailable ? DB::table('competition_pageant_score_audit as a')
            ->join('competition_pageant_category_scores as s', 's.id', '=', 'a.score_id')
            ->join('competition_pageant_categories as c', 'c.id', '=', 's.category_id')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
            ->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
            ->leftJoin('users as u', 'u.user_id', '=', 'a.changed_by')
            ->where('c.event_id', $event)->where('j.event_id', $event)->where('e.event_id', $event)->when($categoryId !== null, fn ($query) => $query->where('c.id', $categoryId))
            ->select('a.*', 'c.name as category_name', 'j.label as judge_label', 'e.entry_code', 'u.full_name as actor_name')
            ->orderBy('a.changed_at')->orderBy('a.id')->get() : collect();
        $unlocksAvailable = Schema::hasTable('competition_pageant_sheet_unlocks');
        $unlocks = $unlocksAvailable ? DB::table('competition_pageant_sheet_unlocks as h')
            ->join('competition_pageant_categories as c', 'c.id', '=', 'h.category_id')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 'h.judge_id')
            ->leftJoin('users as u', 'u.user_id', '=', 'h.unlocked_by')
            ->where('c.event_id', $event)->where('j.event_id', $event)->when($categoryId !== null, fn ($query) => $query->where('c.id', $categoryId))
            ->select('h.*', 'c.name as category_name', 'j.label as judge_label', 'u.full_name as actor_name')
            ->orderBy('h.unlocked_at')->orderBy('h.id')->get() : collect();
        $divisionUnlocksAvailable = Schema::hasTable('competition_pageant_division_unlocks');
        $divisionUnlocks = $divisionUnlocksAvailable ? DB::table('competition_pageant_division_unlocks as h')->join('competition_pageant_categories as c','c.id','=','h.category_id')->join('competition_pageant_panel_judges as j','j.id','=','h.judge_id')->leftJoin('users as u','u.user_id','=','h.unlocked_by')->where('c.event_id',$event)->where('j.event_id',$event)->when($categoryId !== null, fn ($query) => $query->where('c.id', $categoryId))->select('h.*','c.name as category_name','j.label as judge_label','u.full_name as actor_name')->orderBy('h.unlocked_at')->orderBy('h.id')->get() : collect();
        $backSelection = \App\Support\PageantNames::currentSelection($pageant->event_name, (int)$pageant->event_id);
        return response()->view('admin.pageant-score-report', compact('pageant', 'categories', 'scores', 'scoreTables', 'profilesAvailable', 'isMrMs', 'divisionsAvailable', 'audit', 'auditAvailable', 'unlocks', 'unlocksAvailable', 'divisionUnlocks', 'divisionUnlocksAvailable', 'backSelection'))->header('Cache-Control', 'no-store, private');
    }
}