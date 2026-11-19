<?php

namespace App\Http\Controllers;

use App\Support\PageantCategorySummary;
use Illuminate\Http\Request;

class PageantCategorySummaryController
{
    public function show(Request $request, int $category)
    {
        $summary = PageantCategorySummary::calculate($category);
        $filter = $request->query('filter', 'all');
        abort_unless(is_string($filter) && in_array($filter, ['all', 'top5'], true), 404);
        $summary['totalCandidates'] = count($summary['rows']);
        $summary['filter'] = $filter;
        $summary['cutoffTied'] = false;
        if ($filter === 'top5') {
            $top = PageantCategorySummary::topFive($summary['rows']);
            $summary['rows'] = $top['rows'];
            $summary['cutoffTied'] = $top['cutoffTied'];
        }
        return response()->view('admin.pageant-category-summary', $summary)->header('Cache-Control', 'no-store, private');
    }
}