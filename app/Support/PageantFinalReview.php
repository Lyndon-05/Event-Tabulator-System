<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/** Read-only final Q&A review; never assigns titles or publishes results. */
final class PageantFinalReview
{
    public static function calculate(int $event): array
    {
        $pageant = DB::table('competitions')->where('event_id',$event)->first();
        if (!$pageant || strtolower(trim((string)$pageant->event_category)) !== 'pageant' || !PageantNames::is($pageant->event_name,'mr-ms-adfc')) throw ValidationException::withMessages(['event'=>'Choose an eligible pageant.']);
        $advancement = DB::table('competition_pageant_advancements')->where('event_id',$event)->first();
        if (!$advancement) throw ValidationException::withMessages(['event'=>'Top 6 has not been confirmed.']);
        $category = DB::table('competition_pageant_categories')->where('id',$advancement->final_category_id)->where('event_id',$event)->first();
        if (!$category || !PageantAdvancement::finalCategory($category) || !$category->closed_at) throw ValidationException::withMessages(['event'=>'Final Q&A must be saved before review.']);
        $eligible = PageantAdvancement::entries($category);
        $summary = PageantCategorySummary::calculate($category->id);
        if (!$summary['snapshotAvailable']) throw ValidationException::withMessages(['event'=>'Final Q&A must have a saved roster snapshot.']);
        $snapshotIds = array_map(fn ($row)=>(int)$row['entry']->entry_id, $summary['rows']); sort($snapshotIds); sort($eligible);
        if ($snapshotIds !== $eligible) throw ValidationException::withMessages(['event'=>'Final Q&A roster does not match the confirmed Top 6.']);
        $divisionRows = DB::table('competition_pageant_advancement_entries')->where('event_id',$event)->get()->keyBy('entry_id');
        $groups = ['Mr'=>[], 'Ms'=>[]];
        foreach ($summary['rows'] as $row) {
            $division = $divisionRows->get($row['entry']->entry_id)->division ?? null;
            if (!isset($groups[$division])) throw ValidationException::withMessages(['event'=>'Finalist divisions are invalid.']);
            $groups[$division][] = ['id'=>(int)$row['entry']->entry_id, 'score'=>(float)$row['average'], 'tie_breaks'=>[], 'entry'=>$row['entry']];
        }
        $rankings = [];
        foreach ($groups as $division=>$candidates) $rankings[$division] = PageantRanking::rank($candidates,4);
        return compact('pageant','category','rankings');
    }
}