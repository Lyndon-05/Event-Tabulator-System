<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

final class PageantAdvancementSettings
{
    public static function method(int $event): string
    {
        if (!Schema::hasTable('competition_pageant_top_six_methods')) return 'percentage';
        $method = DB::table('competition_pageant_top_six_methods')->where('event_id', $event)->value('method') ?? 'percentage';
        if (!in_array($method, ['percentage', 'ranking'], true)) throw ValidationException::withMessages(['event'=>'Invalid Top 6 method; contact the administrator.']);
        return $method;
    }

    public static function started(int $event): bool
    {
        return DB::table('competition_pageant_categories as c')->where('c.event_id', $event)->where(function ($query) {
            $query->whereNotNull('c.closed_at')->orWhereExists(fn ($scores) => $scores->selectRaw('1')->from('competition_pageant_category_scores as s')->whereColumn('s.category_id', 'c.id'));
        })->exists();
    }
}