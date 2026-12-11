<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/** Provisional review only: ties are retained, never resolved by candidate ID. */
final class PageantCombinedTopFive
{
    public static function calculate(int $event, string $method): array
    {
        if (!in_array($method, ['points', 'ranking'], true)) throw ValidationException::withMessages(['method'=>'Choose a valid scoring system.']);
        // This also validates weights, saved categories, complete scores and matching snapshots.
        $totals = PageantWeightedTotals::calculate($event);
        $rows = [];
        foreach ($totals as $row) $rows[(int) $row['entry']->entry_id] = ['entry'=>$row['entry'], 'total'=>$row['total'], 'places'=>[]];
        if ($method === 'ranking') {
            foreach (DB::table('competition_pageant_categories')->where('event_id', $event)->orderBy('category_order')->get() as $category) {
                $portion = PageantCategorySummary::calculate($category->id)['rows'];
                usort($portion, fn ($a, $b) => round($b['average'], 4) <=> round($a['average'], 4));
                foreach ($portion as $index => $row) {
                    if ($index && round($portion[$index - 1]['average'], 4) === round($row['average'], 4)) {
                        throw ValidationException::withMessages(['event'=>'A category has tied averages. Resolve the category tie before using the ranking system; no candidate order has been assumed.']);
                    }
                    $id = (int) $row['entry']->entry_id;
                    $rows[$id]['places'][$index] = ($rows[$id]['places'][$index] ?? 0) + 1;
                }
            }
            foreach ($rows as &$row) { for ($i = 0; $i < count($rows); $i++) $row['places'][$i] = $row['places'][$i] ?? 0; ksort($row['places']); } unset($row);
        }
        $compare = static function ($a, $b) use ($method) {
            if ($method === 'points') return round($b['total'], 4) <=> round($a['total'], 4);
            foreach ($a['places'] as $index => $count) if ($count !== $b['places'][$index]) return $b['places'][$index] <=> $count;
            return 0;
        };
        $rows = array_values($rows);
        usort($rows, $compare);
        $rank = 0;
        foreach ($rows as $i => &$row) { if (!$i || $compare($rows[$i - 1], $row) !== 0) $rank = $i + 1; $row['rank'] = $rank; } unset($row);
        $top = array_values(array_filter($rows, fn ($row) => $row['rank'] <= 5));
        $ties = false;
        foreach ($top as $row) if (count(array_filter($rows, fn ($other) => $other['rank'] === $row['rank'])) > 1) $ties = true;
        return ['rows'=>$top, 'ties'=>$ties];
    }
}