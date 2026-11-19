<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

final class PageantWeightedTotals
{
    public static function calculate(int $event): array
    {
        if (!Schema::hasTable('competition_pageant_category_weights')) throw ValidationException::withMessages(['event'=>'Category weights are unavailable.']);
        $categories = DB::table('competition_pageant_categories as c')->leftJoin('competition_pageant_category_weights as w', 'w.category_id', '=', 'c.id')->where('c.event_id', $event)->orderBy('c.category_order')->select('c.*', 'w.weight_percentage')->get();
        if ($categories->isEmpty() || $categories->contains(fn ($c) => !$c->closed_at || $c->weight_percentage === null) || abs((float) $categories->sum('weight_percentage') - 100) > 0.000001) throw ValidationException::withMessages(['event'=>'All categories must be saved and have configured weights totaling 100%. Existing categories without weights require review.']);
        $totals = []; $expected = null;
        foreach ($categories as $category) {
            if (!is_numeric($category->weight_percentage) || (float) $category->weight_percentage <= 0 || (float) $category->weight_percentage > 100) throw ValidationException::withMessages(['event'=>'Every category must have a valid positive weight.']);
            $summary = PageantCategorySummary::calculate($category->id);
            if (!$summary['snapshotAvailable']) throw ValidationException::withMessages(['event'=>'Every category must have a saved roster snapshot before calculating weighted totals.']);
            $ids = array_map(fn ($row) => (int) $row['entry']->entry_id, $summary['rows']); sort($ids);
            if ($expected !== null && $expected !== $ids) throw ValidationException::withMessages(['event'=>'Candidate rosters differ between categories. Review them before calculating totals.']);
            $expected = $ids;
            foreach ($summary['rows'] as $row) {
                $id = (int) $row['entry']->entry_id;
                if (!isset($totals[$id])) $totals[$id] = ['entry'=>$row['entry'], 'total'=>0.0];
                $totals[$id]['total'] += $row['average'] / (float) $category->maximum_score * (float) $category->weight_percentage;
            }
        }
        return array_values($totals);
    }
}