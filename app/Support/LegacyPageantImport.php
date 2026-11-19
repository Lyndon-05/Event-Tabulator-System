<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/** Explicit import; the legacy category workflow must be retired before calling this. */
final class LegacyPageantImport
{
    public static function import(int $eventId): void
    {
        DB::transaction(function () use ($eventId) {
            $event = DB::table('competitions')->where('event_id', $eventId)->lockForUpdate()->first();
            if (!$event || strtolower(trim((string) $event->event_category)) !== 'pageant') throw ValidationException::withMessages(['event'=>'Choose a pageant.']);
            if (DB::table('competition_pageant_segments')->where('event_id', $eventId)->exists()) throw ValidationException::withMessages(['event'=>'Segments already exist for this pageant.']);
            $categories = DB::table('competition_pageant_categories')->where('event_id', $eventId)->orderBy('category_order')->lockForUpdate()->get();
            if ($categories->isEmpty()) throw ValidationException::withMessages(['event'=>'No existing categories are available to import.']);
            foreach ($categories as $category) {
                $sourceScores = DB::table('competition_pageant_category_scores as s')
                    ->leftJoin('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
                    ->leftJoin('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
                    ->where('s.category_id', $category->id)
                    ->select('s.*', 'j.event_id as judge_event', 'e.event_id as entry_event')->lockForUpdate()->get();
                foreach ($sourceScores as $score) {
                    if ((int) $score->judge_event !== $eventId || (int) $score->entry_event !== $eventId || (float) $score->score < 0 || (float) $score->score > (float) $category->maximum_score) throw ValidationException::withMessages(['event'=>'Existing scores contain invalid event relationships or out-of-range values. Review them before import.']);
                }
                $segment = DB::table('competition_pageant_segments')->insertGetId(['event_id'=>$eventId, 'source_category_id'=>$category->id, 'name'=>$category->name, 'segment_order'=>$category->category_order, 'locked_at'=>$category->closed_at, 'locked_by'=>$category->closed_by, 'created_at'=>now(), 'updated_at'=>now()]);
                $criterion = DB::table('competition_pageant_segment_criteria')->insertGetId(['segment_id'=>$segment, 'name'=>'Overall score', 'weight'=>100, 'minimum_score'=>0, 'maximum_score'=>$category->maximum_score]);
                foreach ($sourceScores as $score) DB::table('competition_pageant_segment_scores')->insert(['criterion_id'=>$criterion, 'judge_id'=>$score->judge_id, 'entry_id'=>$score->entry_id, 'recorded_by'=>$score->recorded_by, 'source_score_id'=>$score->id, 'score'=>$score->score, 'created_at'=>$score->created_at, 'updated_at'=>$score->updated_at]);
            }
        });
    }
}