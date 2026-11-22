<?php

namespace App\Http\Controllers;

use App\Support\PageantWeightedTotals;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class PageantWeightedTotalsController
{
    public function show(int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant', 404);
        $rows = PageantWeightedTotals::calculate($event);
        $isMrMs = \App\Support\PageantNames::is($pageant->event_name, 'mr-ms-adfc');
        $divisionsAvailable = Schema::hasTable('competition_pageant_divisions');
        $divisions = $divisionsAvailable ? DB::table('competition_pageant_divisions')->whereIn('entry_id', array_map(fn ($row) => $row['entry']->entry_id, $rows))->get()->keyBy('entry_id') : collect();
        $divisionRankings = [];
        if ($isMrMs && $divisionsAvailable && $divisions->count() === count($rows) && $divisions->every(fn ($division) => in_array($division->division, ['Mr','Ms'], true))) {
            foreach (['Mr', 'Ms'] as $division) {
                $divisionRows = array_values(array_filter($rows, fn ($row) => $divisions->get($row['entry']->entry_id)->division === $division));
                $divisionRankings[$division] = \App\Support\PageantRanking::rank(array_map(fn ($row) => ['id'=>(int) $row['entry']->entry_id, 'score'=>(float) $row['total'], 'tie_breaks'=>[]], $divisionRows), 4);
            }
        }
        $pageantKey = \App\Support\PageantNames::editionKey($pageant->event_name);
        return response()->view('admin.pageant-weighted-totals', compact('pageant', 'rows', 'isMrMs', 'divisionsAvailable', 'divisions', 'divisionRankings', 'pageantKey'))->header('Cache-Control', 'no-store, private');
    }
}