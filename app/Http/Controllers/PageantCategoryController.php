<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
use App\Support\PageantScoreSheet;

class PageantCategoryController
{
    private const NAMES = ['Best in Swimsuit', 'Best in School Uniform', 'Best in Talent', 'Best in Evening Gown'];

    public function liveScores(int $category)
    {
        $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
        abort_unless($item, 404);
        $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
        $judgeIds = DB::table('competition_pageant_panel_judges')->where('event_id', $item->event_id)->whereNull('deleted_at')->orderBy('id')->pluck('id');
        try { $eligible = \App\Support\PageantAdvancement::entries($item); } catch (ValidationException $exception) { $eligible = []; }
        $entryIds = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->where('e.event_id', $item->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->when($eligible !== null, fn ($q)=>$q->whereIn('e.entry_id',$eligible))->orderBy('e.entry_id')->pluck('e.entry_id');
        $scores = DB::table('competition_pageant_category_scores as s')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
            ->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
            ->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->where('s.category_id', $category)->where('j.event_id', $item->event_id)->whereNull('j.deleted_at')
            ->where('e.event_id', $item->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->whereIn('e.entry_id',$entryIds)
            ->get(['s.judge_id', 's.entry_id', 's.score']);
        $locksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks');
        $lockedJudges = $locksAvailable ? DB::table('competition_pageant_sheet_locks')->where('category_id', $category)->whereIn('judge_id', $judgeIds)->pluck('judge_id') : collect();
        $divisionsAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_divisions');
        $divisionAssignments = $divisionsAvailable ? DB::table('competition_pageant_divisions')->whereIn('entry_id', $entryIds)->get(['entry_id','division']) : collect();
        return response()->json(['current' => (int) $current === $category, 'scores' => $scores, 'judge_ids'=>$judgeIds, 'entry_ids'=>$entryIds, 'locks_available'=>$locksAvailable, 'locked_judge_ids'=>$lockedJudges, 'division_assignments'=>$divisionAssignments])->header('Cache-Control', 'no-store, private');
    }

    public function setup(Request $request, int $event)
    {
        DB::transaction(function () use ($event) {
            $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
            abort_unless($pageant && strtolower(trim($pageant->event_category)) === 'pageant', 404);
            \App\Support\PageantSetup::ensureReady($pageant);
            if (DB::table('competition_pageant_categories')->where('event_id', $event)->exists()) throw ValidationException::withMessages(['maximums'=>'Categories have already been configured.']);
            if (!\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_category_weights')) throw ValidationException::withMessages(['criteria'=>'Pageant criteria storage is unavailable. Contact the administrator.']);
            $criteria = DB::table('competition_criteria')->where('event_id', $event)->orderBy('display_order')->orderBy('criterion_id')->lockForUpdate()->get();
            if ($criteria->isEmpty() || $criteria->count() > 255 || abs((float) $criteria->sum('weight_percentage') - 100) > 0.000001) throw ValidationException::withMessages(['criteria'=>'Add pageant criteria whose weights total 100% before setting up categories.']);
            foreach ($criteria as $index => $criterion) {
                if (!is_numeric($criterion->maximum_score) || (float) $criterion->maximum_score <= 0 || !is_numeric($criterion->weight_percentage) || (float) $criterion->weight_percentage <= 0 || (float) $criterion->weight_percentage > 100 || mb_strlen($criterion->criterion_name) > 100) throw ValidationException::withMessages(['criteria'=>'Each criterion must have a valid name, weight and maximum score.']);
                $id = DB::table('competition_pageant_categories')->insertGetId(['event_id'=>$event, 'category_order'=>$index + 1, 'name'=>$criterion->criterion_name, 'maximum_score'=>$criterion->maximum_score, 'created_at'=>now(), 'updated_at'=>now()]);
                DB::table('competition_pageant_category_weights')->insert(['category_id'=>$id, 'criterion_id'=>$criterion->criterion_id, 'weight_percentage'=>$criterion->weight_percentage]);
            }
        });
        $name = DB::table('competitions')->where('event_id', $event)->value('event_name');
        $key = \App\Support\PageantNames::editionKey((string) $name);
        return $key ? redirect()->route('admin.pageant-panel.index', ['pageant'=>$key, 'event'=>$event])->with('success', 'Pageant categories created from the saved criteria.') : back()->with('success', 'Pageant categories created from the saved criteria.');
    }

    public function score(Request $request, int $category)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        $data = $request->validate(['judge_id'=>'required|integer|min:1', 'division'=>'nullable|in:Mr,Ms', 'scores'=>'required|array|min:1', 'scores.*'=>'required|numeric|min:0|max:99999.99|decimal:0,2', 'sheet_version'=>'required|string|size:64']);
        try {
            DB::transaction(function () use ($category, $data, $user) {
                $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
                abort_unless($item, 404);
                $event = DB::table('competitions')->where('event_id', $item->event_id)->lockForUpdate()->first();
                $item = DB::table('competition_pageant_categories')->where('id', $category)->lockForUpdate()->first();
                $judge = DB::table('competition_pageant_panel_judges')->where('id', $data['judge_id'])->where('event_id', $item->event_id)->whereNull('deleted_at')->lockForUpdate()->first();
                abort_unless($judge && (int) $judge->active_user_id === (int) $user->user_id, 403);
                \App\Support\PageantSetup::ensureReady($event);
                $division = $this->divisionForEvent($item->event_id, $data['division'] ?? null);
                if ($division !== null && DB::table('competition_pageant_division_sheet_locks')->where('category_id',$category)->where('judge_id',$judge->id)->where('division',$division)->exists()) throw ValidationException::withMessages(['scores'=>'This division score sheet is locked.']);
                if (\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks') && DB::table('competition_pageant_sheet_locks')->where('category_id', $category)->where('judge_id', $judge->id)->exists()) throw ValidationException::withMessages(['scores'=>'This score sheet is locked and cannot be edited.']);
                $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
                if ((int) $current !== $category) throw ValidationException::withMessages(['score'=>'Only the current open category accepts scores.']);
                $entries = $this->sheetEntries($item, $division);
                $submitted = array_map('strval', array_keys($data['scores']));
                sort($submitted);
                if (!$entries || $entries !== $submitted) throw ValidationException::withMessages(['scores'=>'The candidate list changed or scores are missing. Reload and enter every candidate score.']);
                $existing = DB::table('competition_pageant_category_scores')->where('category_id', $category)->where('judge_id', $judge->id)->whereIn('entry_id',$entries)->lockForUpdate()->get();
                if (!hash_equals(PageantScoreSheet::fingerprint($existing), $data['sheet_version'])) throw ValidationException::withMessages(['scores'=>'This score sheet changed since you opened it. Reload before saving.']);
                if (!\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_score_audit')) throw ValidationException::withMessages(['scores'=>'Score audit storage is unavailable. Contact the administrator before submitting.']);
                foreach ($data['scores'] as $entryId => $value) {
                    if ((float) $value > (float) $item->maximum_score) throw ValidationException::withMessages(['scores.'.$entryId=>'Score exceeds the category maximum.']);
                    $previous = $existing->firstWhere('entry_id', $entryId);
                    if ($previous && (float) $previous->score === (float) $value) continue;
                    if ($previous) {
                        DB::table('competition_pageant_category_scores')->where('id', $previous->id)->update(['score'=>$value, 'recorded_by'=>$user->user_id, 'updated_at'=>now()]);
                        $scoreId = $previous->id;
                    } else {
                        $scoreId = DB::table('competition_pageant_category_scores')->insertGetId(['category_id'=>$category, 'judge_id'=>$judge->id, 'entry_id'=>$entryId, 'recorded_by'=>$user->user_id, 'score'=>$value, 'created_at'=>now(), 'updated_at'=>now()]);
                    }
                    DB::table('competition_pageant_score_audit')->insert(['score_id'=>$scoreId, 'previous_score'=>$previous->score ?? null, 'new_score'=>$value, 'changed_by'=>$user->user_id, 'changed_at'=>now()]);
                }
            });
        } catch (UniqueConstraintViolationException $e) {
            throw ValidationException::withMessages(['scores'=>'The score sheet changed while saving. Reload and try again.']);
        }
        return back()->with('success', 'All candidate scores saved. You can edit them until the administrator closes this category.');
    }

    public function lockSheet(Request $request, int $category)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        $data = $request->validate(['judge_id'=>'required|integer|min:1', 'division'=>'nullable|in:Mr,Ms', 'sheet_version'=>'required|string|size:64']);
        DB::transaction(function () use ($category, $data, $user) {
            if (!\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks')) throw ValidationException::withMessages(['scores'=>'Score sheet lock storage is unavailable.']);
            $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
            abort_unless($item, 404);
            DB::table('competitions')->where('event_id', $item->event_id)->lockForUpdate()->first();
            $item = DB::table('competition_pageant_categories')->where('id', $category)->lockForUpdate()->first();
            $judge = DB::table('competition_pageant_panel_judges')->where('id', $data['judge_id'])->where('event_id', $item->event_id)->whereNull('deleted_at')->lockForUpdate()->first();
            abort_unless($judge && (int) $judge->active_user_id === (int) $user->user_id, 403);
            $division = $this->divisionForEvent($item->event_id, $data['division'] ?? null);
            $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
            if ((int) $current !== $category || DB::table('competition_pageant_sheet_locks')->where('category_id', $category)->where('judge_id', $judge->id)->exists()) throw ValidationException::withMessages(['scores'=>'Only an unlocked sheet in the current category can be locked.']);
            $entries = array_map('intval', $this->sheetEntries($item, $division)); sort($entries);
            $scores = DB::table('competition_pageant_category_scores')->where('category_id', $category)->where('judge_id', $judge->id)->whereIn('entry_id',$entries)->lockForUpdate()->get();
            $scored = $scores->pluck('entry_id')->map(fn ($id) => (int) $id)->sort()->values()->all();
            if (!$entries || $entries !== $scored || !hash_equals(PageantScoreSheet::fingerprint($scores), $data['sheet_version'])) throw ValidationException::withMessages(['scores'=>'Save and review every current candidate score before locking. Reload if the sheet changed.']);
            foreach ($scores as $score) if (!is_numeric($score->score) || (float) $score->score < 0 || (float) $score->score > (float) $item->maximum_score) throw ValidationException::withMessages(['scores'=>'The sheet contains an invalid score.']);
            if ($division !== null) {
                if (DB::table('competition_pageant_division_sheet_locks')->where('category_id',$category)->where('judge_id',$judge->id)->where('division',$division)->exists()) throw ValidationException::withMessages(['scores'=>'This division sheet is already locked.']);
                DB::table('competition_pageant_division_sheet_locks')->insert(['category_id'=>$category,'judge_id'=>$judge->id,'division'=>$division,'locked_by'=>$user->user_id,'locked_at'=>now()]);
            } else DB::table('competition_pageant_sheet_locks')->insert(['category_id'=>$category, 'judge_id'=>$judge->id, 'locked_by'=>$user->user_id, 'locked_at'=>now()]);
        });
        return back()->with('success', 'Score sheet locked. The administrator can review the category.');
    }

    public function unlockSheet(Request $request, int $category)
    {
        $data = $request->validate(['judge_id'=>'required|integer|min:1', 'division'=>'nullable|in:Mr,Ms', 'reason'=>'required|string|max:1000']);
        DB::transaction(function () use ($request, $category, $data) {
            $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
            abort_unless($item, 404);
            DB::table('competitions')->where('event_id', $item->event_id)->lockForUpdate()->first();
            $item = DB::table('competition_pageant_categories')->where('id', $category)->lockForUpdate()->first();
            $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
            if ((int) $current !== $category) throw ValidationException::withMessages(['reason'=>'Only sheets in the current category can be unlocked.']);
            $judge = DB::table('competition_pageant_panel_judges')->where('id', $data['judge_id'])->where('event_id', $item->event_id)->whereNull('deleted_at')->lockForUpdate()->first();
            abort_unless($judge, 404);
            $legacyLock = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks') && DB::table('competition_pageant_sheet_locks')->where('category_id',$category)->where('judge_id',$judge->id)->exists();
            $division = $legacyLock && empty($data['division']) ? null : $this->divisionForEvent($item->event_id, $data['division'] ?? null);
            $lockTable = $division ? 'competition_pageant_division_sheet_locks' : 'competition_pageant_sheet_locks';
            $historyTable = $division ? 'competition_pageant_division_unlocks' : 'competition_pageant_sheet_unlocks';
            foreach ([$lockTable,$historyTable] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['reason'=>'Sheet unlock history is unavailable.']);
            $lockQuery = DB::table($lockTable)->where('category_id', $category)->where('judge_id', $judge->id);
            if ($division) $lockQuery->where('division', $division);
            $lock = $lockQuery->lockForUpdate()->first();
            if (!$lock) throw ValidationException::withMessages(['reason'=>'This score sheet is not locked.']);
            $history = ['category_id'=>$category, 'judge_id'=>$judge->id, 'previously_locked_by'=>$lock->locked_by, 'previously_locked_at'=>$lock->locked_at, 'unlocked_by'=>$request->session()->get('admin_id'), 'unlocked_at'=>now(), 'reason'=>$data['reason']];
            if ($division) $history['division'] = $division;
            DB::table($historyTable)->insert($history);
            $lockQuery->delete();
        });
        return back()->with('success', 'Score sheet unlocked for correction.');
    }

    private function divisionForEvent(int $eventId, ?string $division): ?string
    {
        $event = DB::table('competitions')->where('event_id',$eventId)->first();
        $isMrMs = $event && \App\Support\PageantNames::is((string)$event->event_name, 'mr-ms-adfc');
        if (!$isMrMs) {
            if ($division !== null) throw ValidationException::withMessages(['division'=>'This event does not use Mr. and Ms. divisions.']);
            return null;
        }
        foreach (['competition_pageant_divisions','competition_pageant_division_sheet_locks'] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['division'=>'Division scoring storage is unavailable.']);
        if (!in_array($division,['Mr','Ms'],true)) throw ValidationException::withMessages(['division'=>'Choose a division score sheet.']);
        return $division;
    }

    private function sheetEntries(object $category, ?string $division): array
    {
        $eligible = \App\Support\PageantAdvancement::entries($category);
        $query = DB::table('competition_entries as e')->join('competition_participants as p','p.participant_id','=','e.participant_id')->where('e.event_id',$category->event_id)->where('e.status','Registered')->whereNull('e.team_id')->whereNotNull('p.student_id');
        if ($eligible !== null) $query->whereIn('e.entry_id',$eligible);
        if ($division !== null) $query->join('competition_pageant_divisions as d','d.entry_id','=','e.entry_id')->where('d.division',$division);
        return $query->lockForUpdate()->pluck('e.entry_id')->map(fn ($id)=>(string)$id)->sort()->values()->all();
    }

    public function close(Request $request, int $category)
    {
        DB::transaction(function () use ($request, $category) {
            $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
            abort_unless($item, 404);
            $event = DB::table('competitions')->where('event_id', $item->event_id)->lockForUpdate()->first();
            $item = DB::table('competition_pageant_categories')->where('id', $category)->lockForUpdate()->first();
            $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
            if ((int) $current !== $category) throw ValidationException::withMessages(['category'=>'Only the current category can be saved.']);
            \App\Support\PageantSetup::ensureReady($event);
            foreach (['competition_pageant_category_rosters', 'competition_pageant_category_roster_judges', 'competition_pageant_category_roster_entries'] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['category'=>'Category roster storage is unavailable. Contact the administrator.']);
            $judges = DB::table('competition_pageant_panel_judges')->where('event_id', $item->event_id)->whereNull('deleted_at')->lockForUpdate()->get(['id', 'label']);
            $eligible = \App\Support\PageantAdvancement::entries($item);
            $entries = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->where('e.event_id', $item->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->when($eligible !== null, fn ($q)=>$q->whereIn('e.entry_id',$eligible))->lockForUpdate()->get(['e.entry_id', 'e.entry_code', 'p.first_name', 'p.last_name']);
            if ($eligible !== null && $entries->count() !== count($eligible)) throw ValidationException::withMessages(['category'=>'A confirmed finalist is no longer eligible. Review the roster before closing.']);
            $eventName = DB::table('competitions')->where('event_id',$item->event_id)->value('event_name');
            if (\App\Support\PageantNames::is((string)$eventName, 'mr-ms-adfc')) {
                $this->divisionForEvent($item->event_id, 'Mr');
                $assigned = DB::table('competition_pageant_divisions')->whereIn('entry_id',$entries->pluck('entry_id'))->whereIn('division',['Mr','Ms'])->count();
                if ($assigned !== $entries->count()) throw ValidationException::withMessages(['category'=>'Assign every candidate to Mr. or Ms. before closing the category.']);
                $represented = DB::table('competition_pageant_divisions')->whereIn('entry_id',$entries->pluck('entry_id'))->distinct()->pluck('division');
                $locks = DB::table('competition_pageant_division_sheet_locks')->where('category_id',$category)->whereIn('judge_id',$judges->pluck('id'))->get();
                foreach ($judges as $judge) foreach ($represented as $division) {
                    $legacyLocked = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks') && DB::table('competition_pageant_sheet_locks')->where('category_id',$category)->where('judge_id',$judge->id)->exists();
                    if (!$legacyLocked && !$locks->where('judge_id',$judge->id)->where('division',$division)->count()) throw ValidationException::withMessages(['category'=>'Every judge must lock each division score sheet before the category can be saved.']);
                }
            }
            $recorded = DB::table('competition_pageant_category_scores')->where('category_id', $category)->lockForUpdate()->get(['judge_id', 'entry_id', 'score']);
            foreach ($recorded as $score) if (!is_numeric($score->score) || (float) $score->score < 0 || (float) $score->score > (float) $item->maximum_score) throw ValidationException::withMessages(['category'=>'Recorded scores contain an invalid value. Review them before saving.']);
            $count = $recorded->whereIn('judge_id', $judges->pluck('id'))->whereIn('entry_id', $entries->pluck('entry_id'))->count();
            if ($judges->isEmpty() || $entries->isEmpty() || $count !== $judges->count() * $entries->count()) throw ValidationException::withMessages(['category'=>'Every active judge must have a score for every registered student candidate.']);
            if ($recorded->count() !== $count) throw ValidationException::withMessages(['category'=>'Some recorded scores do not match the current judge or candidate list. Review them before saving.']);
            DB::table('competition_pageant_category_rosters')->insert(['category_id'=>$category, 'captured_at'=>now()]);
            foreach ($judges as $judge) DB::table('competition_pageant_category_roster_judges')->insert(['category_id'=>$category, 'judge_id'=>$judge->id, 'label'=>$judge->label]);
            foreach ($entries as $entry) DB::table('competition_pageant_category_roster_entries')->insert(['category_id'=>$category, 'entry_id'=>$entry->entry_id, 'entry_code'=>$entry->entry_code, 'first_name'=>$entry->first_name, 'last_name'=>$entry->last_name]);
            DB::table('competition_pageant_categories')->where('id', $category)->update(['closed_at'=>now(), 'closed_by'=>$request->session()->get('admin_id'), 'updated_at'=>now()]);
        });
        return back()->with('success', 'Category saved. The next category is now open.');
    }
}