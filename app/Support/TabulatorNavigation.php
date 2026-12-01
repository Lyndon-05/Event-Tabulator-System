<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;

final class TabulatorNavigation
{
    public static function forUser(int $userId): array
    {
        $events = DB::table('competitions as e')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])
            ->where(function ($query) use ($userId) {
                $query->whereExists(fn ($q) => $q->selectRaw('1')->from('competition_tabulator_assignments as a')->whereColumn('a.event_id', 'e.event_id')->where('a.user_id', $userId))
                    ->orWhereExists(fn ($q) => $q->selectRaw('1')->from('competition_pageant_panel_judges as j')->whereColumn('j.event_id', 'e.event_id')->where('j.active_user_id', $userId)->whereNull('j.deleted_at'))
                    ->orWhereExists(fn ($q) => $q->selectRaw('1')->from('competition_pageant_judge_tabulator_pairs as p')->join('competition_judges as j', 'j.assignment_id', '=', 'p.assignment_id')->whereColumn('j.event_id', 'e.event_id')->where('p.active_user_id', $userId)->where('j.status', 'Active'));
            })->pluck('e.event_name');

        $pageants = [];
        foreach ($events as $name) {
            $key = PageantNames::editionKey((string) $name);
            if ($key !== null) $pageants[$key] = PageantNames::LABELS[$key];
        }
        $pageants = array_intersect_key(PageantNames::LABELS, $pageants);
        $hasSports = DB::table('competitions as e')->join('competition_tabulator_assignments as a', 'a.event_id', '=', 'e.event_id')
            ->where('a.user_id', $userId)->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports'])->exists();

        return ['pageants' => $pageants, 'hasSports' => $hasSports];
    }
}