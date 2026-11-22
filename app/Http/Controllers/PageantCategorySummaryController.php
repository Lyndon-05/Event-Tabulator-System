<?php

namespace App\Http\Controllers;

use App\Support\PageantCategorySummary;
use Illuminate\Http\Request;

class PageantCategorySummaryController
{
    public function show(Request $request, int $category)
    {
        $summary = PageantCategorySummary::calculate($category);
        $event = \Illuminate\Support\Facades\DB::table('competitions')->where('event_id',$summary['category']->event_id)->first();
        $summary['finalReset'] = $event && \App\Support\PageantNames::is($event->event_name,'mr-ms-adfc') && \App\Support\PageantAdvancement::finalCategory($summary['category']) && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && \Illuminate\Support\Facades\DB::table('competition_pageant_advancements')->where('event_id',$event->event_id)->where('final_category_id',$category)->exists();
        $eventName = \Illuminate\Support\Facades\DB::table('competitions')->where('event_id', $summary['category']->event_id)->value('event_name');
        $summary['backSelection'] = \App\Support\PageantNames::currentSelection((string)$eventName, (int)$summary['category']->event_id);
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