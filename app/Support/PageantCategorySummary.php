<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/** Review-only category averages; never writes results or advances candidates. */
final class PageantCategorySummary
{
    public static function calculate(int $categoryId): array
    {
        $category = DB::table('competition_pageant_categories')->where('id', $categoryId)->first();
        if (!$category || !$category->closed_at || !is_numeric($category->maximum_score) || (float) $category->maximum_score <= 0) throw ValidationException::withMessages(['category'=>'Only a saved category with a valid maximum can be reviewed.']);
        $snapshotAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_category_rosters')
            && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_category_roster_judges')
            && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_category_roster_entries')
            && DB::table('competition_pageant_category_rosters')->where('category_id', $categoryId)->exists();
        $judges = $snapshotAvailable ? DB::table('competition_pageant_category_roster_judges')->where('category_id', $categoryId)->pluck('judge_id')->all() : DB::table('competition_pageant_panel_judges')->where('event_id', $category->event_id)->whereNull('deleted_at')->pluck('id')->all();
        $entries = $snapshotAvailable ? DB::table('competition_pageant_category_roster_entries')->where('category_id', $categoryId)->select('entry_id', 'entry_code', 'first_name', 'last_name')->orderBy('entry_code')->get() : DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->where('e.event_id', $category->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')
            ->select('e.entry_id', 'e.entry_code', 'p.first_name', 'p.last_name')->orderBy('e.entry_code')->get();
        if (!$judges || $entries->isEmpty()) throw ValidationException::withMessages(['category'=>'A current judge panel and registered candidates are required.']);
        $scores = DB::table('competition_pageant_category_scores')->where('category_id', $categoryId)->get();
        $expectedEntries = $entries->pluck('entry_id')->map(fn ($id) => (int) $id)->all();
        $expectedJudges = array_map('intval', $judges);
        foreach ($scores as $score) {
            if (!in_array((int) $score->entry_id, $expectedEntries, true) || !in_array((int) $score->judge_id, $expectedJudges, true) || !is_numeric($score->score) || (float) $score->score < 0 || (float) $score->score > (float) $category->maximum_score) throw ValidationException::withMessages(['category'=>'The candidate list, judge panel, or recorded scores need review before calculating averages.']);
        }
        $rows = [];
        foreach ($entries as $entry) {
            $candidateScores = $scores->where('entry_id', $entry->entry_id);
            if ($candidateScores->count() !== count($judges) || $candidateScores->pluck('judge_id')->unique()->count() !== count($judges)) throw ValidationException::withMessages(['category'=>'Every current judge must have one score for every current candidate.']);
            $rows[] = ['entry'=>$entry, 'average'=>(float) $candidateScores->avg('score')];
        }
        return ['category'=>$category, 'rows'=>$rows, 'judges'=>count($judges), 'snapshotAvailable'=>$snapshotAvailable];
    }

    /** Includes everyone tied at the fifth displayed average; this is not advancement. */
    public static function topFive(array $rows): array
    {
        usort($rows, static function ($a, $b) {
            $difference = round($b['average'], 2) <=> round($a['average'], 2);
            return $difference ?: strcmp((string) $a['entry']->entry_code, (string) $b['entry']->entry_code);
        });
        if (count($rows) <= 5) return ['rows'=>$rows, 'cutoffTied'=>false];
        $cutoff = round($rows[4]['average'], 2);
        $count = 5;
        while ($count < count($rows) && round($rows[$count]['average'], 2) === $cutoff) $count++;
        return ['rows'=>array_slice($rows, 0, $count), 'cutoffTied'=>$count > 5];
    }
}