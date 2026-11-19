<?php

namespace App\Http\Controllers;

use App\Support\PageantWeightedTotals;
use Illuminate\Support\Facades\DB;

class PageantWeightedTotalsController
{
    public function show(int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant', 404);
        $rows = PageantWeightedTotals::calculate($event);
        return response()->view('admin.pageant-weighted-totals', compact('pageant', 'rows'))->header('Cache-Control', 'no-store, private');
    }
}