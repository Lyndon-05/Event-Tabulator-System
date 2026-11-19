<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class PageantScoreReportController
{
    public function show(int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant', 404);
        $categories = DB::table('competition_pageant_categories')->where('event_id', $event)->orderBy('category_order')->get();
        $scores = DB::table('competition_pageant_category_scores as s')
            ->join('competition_pageant_categories as c', 'c.id', '=', 's.category_id')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
            ->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
            ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->leftJoin('users as u', 'u.user_id', '=', 's.recorded_by')
            ->where('c.event_id', $event)->where('j.event_id', $event)->where('e.event_id', $event)
            ->select('s.*', 'j.label as judge_label', 'j.deleted_at as judge_deleted_at', 'e.entry_code', 'e.status as entry_status', 'p.first_name', 'p.last_name', 'u.full_name as recorder_name')
            ->orderBy('e.entry_code')->orderBy('j.label')->get();
        $auditAvailable = Schema::hasTable('competition_pageant_score_audit');
        $audit = $auditAvailable ? DB::table('competition_pageant_score_audit as a')
            ->join('competition_pageant_category_scores as s', 's.id', '=', 'a.score_id')
            ->join('competition_pageant_categories as c', 'c.id', '=', 's.category_id')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')
            ->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')
            ->leftJoin('users as u', 'u.user_id', '=', 'a.changed_by')
            ->where('c.event_id', $event)->where('j.event_id', $event)->where('e.event_id', $event)
            ->select('a.*', 'c.name as category_name', 'j.label as judge_label', 'e.entry_code', 'u.full_name as actor_name')
            ->orderBy('a.changed_at')->orderBy('a.id')->get() : collect();
        $unlocksAvailable = Schema::hasTable('competition_pageant_sheet_unlocks');
        $unlocks = $unlocksAvailable ? DB::table('competition_pageant_sheet_unlocks as h')
            ->join('competition_pageant_categories as c', 'c.id', '=', 'h.category_id')
            ->join('competition_pageant_panel_judges as j', 'j.id', '=', 'h.judge_id')
            ->leftJoin('users as u', 'u.user_id', '=', 'h.unlocked_by')
            ->where('c.event_id', $event)->where('j.event_id', $event)
            ->select('h.*', 'c.name as category_name', 'j.label as judge_label', 'u.full_name as actor_name')
            ->orderBy('h.unlocked_at')->orderBy('h.id')->get() : collect();
        return response()->view('admin.pageant-score-report', compact('pageant', 'categories', 'scores', 'audit', 'auditAvailable', 'unlocks', 'unlocksAvailable'))->header('Cache-Control', 'no-store, private');
    }
}