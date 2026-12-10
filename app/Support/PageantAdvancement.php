<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

final class PageantAdvancement
{
    public static function finalCategory($category): bool
    {
        return strtolower(trim((string)$category->name)) === 'final q&a';
    }

    public static function entries($category): ?array
    {
        $event = DB::table('competitions')->where('event_id',$category->event_id)->first();
        if (!$event || !PageantNames::is($event->event_name,'mr-ms-adfc') || !self::finalCategory($category)) return null;
        foreach (['competition_pageant_advancements','competition_pageant_advancement_entries'] as $table) if (!Schema::hasTable($table)) throw ValidationException::withMessages(['category'=>'Top 6 storage is unavailable. Ask the administrator to complete setup.']);
        $record = DB::table('competition_pageant_advancements')->where('event_id',$event->event_id)->where('final_category_id',$category->id)->first();
        if (!$record) throw ValidationException::withMessages(['category'=>'Top 6 must be confirmed before Final Q&A scoring.']);
        $rows = DB::table('competition_pageant_advancement_entries')->where('event_id',$event->event_id)->get();
        $preliminary = DB::table('competition_pageant_categories')->where('event_id', $event->event_id)->where('category_order', '<', $category->category_order)->orderBy('category_order')->first();
        if (!$preliminary) throw ValidationException::withMessages(['category'=>'Preliminary roster is unavailable.']);
        $roster = DB::table('competition_pageant_category_roster_entries as r')->join('competition_entries as e','e.entry_id','=','r.entry_id')->join('competition_pageant_divisions as d','d.entry_id','=','e.entry_id')->where('r.category_id',$preliminary->id)->where('e.event_id',$event->event_id)->select('e.entry_id','d.division')->get();
        foreach (['Mr','Ms'] as $division) {
            $eligible = $roster->where('division', $division);
            $selected = $rows->where('division', $division);
            $count = $eligible->count();
            if ($count < 1 || $selected->count() !== min(6, $count) || $selected->where('selection_type','score')->count() !== min(5, $count) || $selected->where('selection_type','peoples_choice')->count() !== ($count >= 6 ? 1 : 0) || $selected->whereNotIn('entry_id', $eligible->pluck('entry_id'))->isNotEmpty()) throw ValidationException::withMessages(['category'=>'Top 6 records are incomplete. Contact the administrator.']);
        }
        if ($rows->whereNotIn('division', ['Mr','Ms'])->isNotEmpty()) throw ValidationException::withMessages(['category'=>'Top 6 division records need review.']);
        $actual = DB::table('competition_entries as e')->join('competition_pageant_divisions as d','d.entry_id','=','e.entry_id')->where('e.event_id',$event->event_id)->whereIn('e.entry_id',$rows->pluck('entry_id'))->get(['e.entry_id','d.division'])->keyBy('entry_id');
        foreach ($rows as $row) if (!$actual->has($row->entry_id) || $actual->get($row->entry_id)->division !== $row->division) throw ValidationException::withMessages(['category'=>'Top 6 division records need review.']);
        return $rows->pluck('entry_id')->map(fn ($id)=>(int)$id)->all();
    }
}