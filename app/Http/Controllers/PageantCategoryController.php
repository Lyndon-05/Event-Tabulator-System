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
        $scores = DB::table('competition_pageant_category_scores as s')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
            ->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
            ->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->where('s.category_id', $category)->where('j.event_id', $item->event_id)->whereNull('j.deleted_at')
            ->where('e.event_id', $item->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')
            ->get(['s.judge_id', 's.entry_id', 's.score']);
        return response()->json(['current' => (int) $current === $category, 'scores' => $scores])->header('Cache-Control', 'no-store, private');
    }

    public function setup(Request $request, int $event)
    {
        $data = $request->validate(['maximums'=>'required|array|size:4', 'maximums.*'=>'required|numeric|gt:0|max:99999.99|decimal:0,2']);
        DB::transaction(function () use ($event, $data) {
            $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
            abort_unless($pageant && strtolower(trim($pageant->event_category)) === 'pageant', 404);
            if (DB::table('competition_pageant_categories')->where('event_id', $event)->exists()) throw ValidationException::withMessages(['maximums'=>'Categories have already been configured.']);
            foreach (self::NAMES as $index => $name) DB::table('competition_pageant_categories')->insert(['event_id'=>$event, 'category_order'=>$index + 1, 'name'=>$name, 'maximum_score'=>array_values($data['maximums'])[$index], 'created_at'=>now(), 'updated_at'=>now()]);
        });
        return back()->with('success', 'Pageant categories configured.');
    }

    public function score(Request $request, int $category)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        $data = $request->validate(['judge_id'=>'required|integer|min:1', 'scores'=>'required|array|min:1', 'scores.*'=>'required|numeric|min:0|max:99999.99|decimal:0,2', 'sheet_version'=>'required|string|size:64']);
        try {
            DB::transaction(function () use ($category, $data, $user) {
                $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
                abort_unless($item, 404);
                DB::table('competitions')->where('event_id', $item->event_id)->lockForUpdate()->first();
                $item = DB::table('competition_pageant_categories')->where('id', $category)->lockForUpdate()->first();
                $judge = DB::table('competition_pageant_panel_judges')->where('id', $data['judge_id'])->where('event_id', $item->event_id)->whereNull('deleted_at')->lockForUpdate()->first();
                abort_unless($judge && (int) $judge->active_user_id === (int) $user->user_id, 403);
                $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
                if ((int) $current !== $category) throw ValidationException::withMessages(['score'=>'Only the current open category accepts scores.']);
                $entries = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->where('e.event_id', $item->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->lockForUpdate()->pluck('e.entry_id')->map(fn ($id) => (string) $id)->sort()->values()->all();
                $submitted = array_map('strval', array_keys($data['scores']));
                sort($submitted);
                if (!$entries || $entries !== $submitted) throw ValidationException::withMessages(['scores'=>'The candidate list changed or scores are missing. Reload and enter every candidate score.']);
                $existing = DB::table('competition_pageant_category_scores')->where('category_id', $category)->where('judge_id', $judge->id)->lockForUpdate()->get();
                if (!hash_equals(PageantScoreSheet::fingerprint($existing), $data['sheet_version'])) throw ValidationException::withMessages(['scores'=>'This score sheet changed since you opened it. Reload before saving.']);
                foreach ($data['scores'] as $entryId => $value) {
                    if ((float) $value > (float) $item->maximum_score) throw ValidationException::withMessages(['scores.'.$entryId=>'Score exceeds the category maximum.']);
                    $previous = $existing->firstWhere('entry_id', $entryId);
                    if ($previous && (float) $previous->score === (float) $value) continue;
                    if ($previous) {
                        DB::table('competition_pageant_category_scores')->where('id', $previous->id)->update(['score'=>$value, 'recorded_by'=>$user->user_id, 'updated_at'=>now()]);
                    } else {
                        DB::table('competition_pageant_category_scores')->insert(['category_id'=>$category, 'judge_id'=>$judge->id, 'entry_id'=>$entryId, 'recorded_by'=>$user->user_id, 'score'=>$value, 'created_at'=>now(), 'updated_at'=>now()]);
                    }
                }
            });
        } catch (UniqueConstraintViolationException $e) {
            throw ValidationException::withMessages(['scores'=>'The score sheet changed while saving. Reload and try again.']);
        }
        return back()->with('success', 'All candidate scores saved. You can edit them until the administrator closes this category.');
    }

    public function close(Request $request, int $category)
    {
        DB::transaction(function () use ($request, $category) {
            $item = DB::table('competition_pageant_categories')->where('id', $category)->first();
            abort_unless($item, 404);
            DB::table('competitions')->where('event_id', $item->event_id)->lockForUpdate()->first();
            $item = DB::table('competition_pageant_categories')->where('id', $category)->lockForUpdate()->first();
            $current = DB::table('competition_pageant_categories')->where('event_id', $item->event_id)->whereNull('closed_at')->orderBy('category_order')->value('id');
            if ((int) $current !== $category) throw ValidationException::withMessages(['category'=>'Only the current category can be saved.']);
            $judges = DB::table('competition_pageant_panel_judges')->where('event_id', $item->event_id)->whereNull('deleted_at')->pluck('id');
            $entries = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->where('e.event_id', $item->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->pluck('e.entry_id');
            $count = DB::table('competition_pageant_category_scores')->where('category_id', $category)->whereIn('judge_id', $judges)->whereIn('entry_id', $entries)->count();
            if ($judges->isEmpty() || $entries->isEmpty() || $count !== $judges->count() * $entries->count()) throw ValidationException::withMessages(['category'=>'Every active judge must have a score for every registered student candidate.']);
            DB::table('competition_pageant_categories')->where('id', $category)->update(['closed_at'=>now(), 'closed_by'=>$request->session()->get('admin_id'), 'updated_at'=>now()]);
        });
        return back()->with('success', 'Category saved. The next category is now open.');
    }
}