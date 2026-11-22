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
        if ($rows->count() !== 12 || $rows->where('division','Mr')->count() !== 6 || $rows->where('division','Ms')->count() !== 6 || $rows->where('division','Mr')->where('selection_type','peoples_choice')->count() !== 1 || $rows->where('division','Ms')->where('selection_type','peoples_choice')->count() !== 1 || $rows->where('selection_type','score')->count() !== 10) throw ValidationException::withMessages(['category'=>'Top 6 records are incomplete. Contact the administrator.']);
        $actual = DB::table('competition_entries as e')->join('competition_pageant_divisions as d','d.entry_id','=','e.entry_id')->where('e.event_id',$event->event_id)->whereIn('e.entry_id',$rows->pluck('entry_id'))->get(['e.entry_id','d.division'])->keyBy('entry_id');
        foreach ($rows as $row) if (!$actual->has($row->entry_id) || $actual->get($row->entry_id)->division !== $row->division) throw ValidationException::withMessages(['category'=>'Top 6 division records need review.']);
        return $rows->pluck('entry_id')->map(fn ($id)=>(int)$id)->all();
    }
}