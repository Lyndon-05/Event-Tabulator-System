<?php

namespace App\Support;

use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

/** Deletes only event-owned data; shared people and teams are never deleted. */
final class EventDeletion
{
    public static function delete(int $event, string $confirmation): void
    {
        try {
            $background = DB::transaction(function () use ($event, $confirmation) {
                $record = DB::table('competitions')->where('event_id',$event)->lockForUpdate()->first();
                abort_unless($record,404);
                if ($confirmation !== $record->event_name) throw ValidationException::withMessages(['confirmation'=>'Type the exact event name to confirm deletion.']);
                if ($record->is_published) throw ValidationException::withMessages(['event'=>'Withdraw or archive the event before deleting it.']);
                $background = Schema::hasTable('competition_pageant_sheet_themes') && Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename') ? DB::table('competition_pageant_sheet_themes')->where('event_id', $event)->value('image_filename') : null;
                $entries = DB::table('competition_entries')->where('event_id',$event)->pluck('entry_id');
                $judges = Schema::hasTable('competition_judges') ? DB::table('competition_judges')->where('event_id',$event)->pluck('assignment_id') : collect();
                $panel = Schema::hasTable('competition_pageant_panel_judges') ? DB::table('competition_pageant_panel_judges')->where('event_id',$event)->pluck('id') : collect();
                $categories = Schema::hasTable('competition_pageant_categories') ? DB::table('competition_pageant_categories')->where('event_id',$event)->pluck('id') : collect();
                $segments = Schema::hasTable('competition_pageant_segments') ? DB::table('competition_pageant_segments')->where('event_id',$event)->pluck('id') : collect();
                $segmentCriteria = Schema::hasTable('competition_pageant_segment_criteria') ? DB::table('competition_pageant_segment_criteria')->whereIn('segment_id',$segments)->pluck('id') : collect();
                $rounds = Schema::hasTable('competition_pageant_rounds') ? DB::table('competition_pageant_rounds')->where('event_id',$event)->pluck('id') : collect();
                $roundCriteria = Schema::hasTable('competition_pageant_round_criteria') ? DB::table('competition_pageant_round_criteria')->whereIn('round_id',$rounds)->pluck('id') : collect();
                $categoryScores = Schema::hasTable('competition_pageant_category_scores') ? DB::table('competition_pageant_category_scores')->whereIn('category_id',$categories)->pluck('id') : collect();
                $results = Schema::hasTable('competition_results') ? DB::table('competition_results')->whereIn('entry_id',$entries)->pluck('result_id') : collect();
                $matches = Schema::hasTable('sports_matches') ? DB::table('sports_matches')->where('event_id',$event)->pluck('match_id') : collect();
                $criteria = Schema::hasTable('competition_criteria') ? DB::table('competition_criteria')->where('event_id',$event)->pluck('criterion_id') : collect();
                $remove = static function ($table,$column,$ids) { if (Schema::hasTable($table) && $ids->isNotEmpty()) DB::table($table)->whereIn($column,$ids)->delete(); };
                if (Schema::hasTable('competition_scores') && DB::table('competition_scores')->where(function ($q) use ($entries,$judges,$criteria) { $q->whereIn('entry_id',$entries)->orWhereIn('assignment_id',$judges)->orWhereIn('criterion_id',$criteria); })->whereNotIn('entry_id',$entries)->exists()) throw ValidationException::withMessages(['event'=>'Cross-event score references require administrator review before deletion.']);
                if (Schema::hasTable('competition_sync_queue') && DB::table('competition_sync_queue')->whereIn('record_uuid', DB::table('competitions')->where('event_id',$event)->select('record_uuid'))->exists()) throw ValidationException::withMessages(['event'=>'This event has synchronization records. Review them before deletion.']);
                $remove('competition_pageant_segment_scores','criterion_id',$segmentCriteria);
                $remove('competition_pageant_segment_criteria','segment_id',$segments);
                $remove('competition_pageant_segments','id',$segments);
                $remove('competition_pageant_round_scores','criterion_id',$roundCriteria);
                $remove('competition_pageant_round_criteria','round_id',$rounds);
                $remove('competition_pageant_rounds','id',$rounds);
                $remove('competition_pageant_score_audit','score_id',$categoryScores);
                foreach (['competition_pageant_division_unlocks','competition_pageant_sheet_unlocks','competition_pageant_division_sheet_locks','competition_pageant_sheet_locks','competition_pageant_category_roster_entries','competition_pageant_category_roster_judges','competition_pageant_category_weights'] as $table) $remove($table,'category_id',$categories);
                $remove('competition_pageant_category_rosters','category_id',$categories);
                foreach (['competition_pageant_top_six_tie_decisions', 'competition_pageant_top_six_order', 'competition_pageant_top_six_methods', 'competition_pageant_combined_methods', 'competition_pageant_sheet_themes'] as $table) $remove($table, 'event_id', collect([$event]));
                $remove('competition_pageant_advancement_entries','event_id',collect([$event]));
                $remove('competition_pageant_advancements','event_id',collect([$event]));
                $remove('competition_pageant_category_scores','category_id',$categories);
                $remove('competition_pageant_categories','id',$categories);
                $remove('competition_pageant_takeovers','judge_id',$panel);
                $remove('competition_pageant_panel_judges','id',$panel);
                $remove('competition_pageant_judge_tabulator_pairs','assignment_id',$judges);
                $remove('competition_scores','entry_id',$entries);
                $remove('competition_point_awards','result_id',$results);
                $remove('competition_results','entry_id',$entries);
                $remove('competition_volleyball_sets','match_id',$matches);
                $remove('sports_placement_matches','event_id',collect([$event]));
                $remove('sports_result_configs','event_id',collect([$event]));
                $remove('sports_matches','event_id',collect([$event]));
                $remove('competition_pageant_candidate_profiles','entry_id',$entries);
                $remove('competition_pageant_divisions','entry_id',$entries);
                if (Schema::hasTable('competition_reports') && DB::table('competition_reports')->where('event_id',$event)->exists()) throw ValidationException::withMessages(['event'=>'Stored reports exist for this event and require administrator review before deletion.']);
                foreach (['competition_event_schedules','competition_tabulator_assignments','competition_point_rules','competition_event_archives'] as $table) $remove($table,'event_id',collect([$event]));
                $remove('competition_judges','event_id',collect([$event]));
                $remove('competition_criteria','event_id',collect([$event]));
                $remove('competition_entries','event_id',collect([$event]));
                DB::table('competitions')->where('event_id',$event)->delete();
                return $background;
            });
            if ($background && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $background)) {
                try {
                    $referenced = Schema::hasTable('competition_pageant_sheet_themes') && Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename') && DB::table('competition_pageant_sheet_themes')->where('image_filename', $background)->exists();
                    if (!$referenced) \App\Http\Controllers\PageantSheetBackgroundController::disk()->delete($background);
                } catch (\Throwable $exception) { report($exception); }
            }
        } catch (QueryException $exception) {
            report($exception);
            throw ValidationException::withMessages(['event'=>'Deletion was rolled back because related records or database constraints need administrator review. No partial deletion was committed.']);
        }
    }
}