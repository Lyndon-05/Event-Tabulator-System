<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

final class PageantSheetTheme
{
    public const OPTIONS = ['classic'=>'Classic blue', 'midnight'=>'Midnight gold', 'rose'=>'Rose quartz', 'emerald'=>'Emerald gala', 'custom'=>'Custom image'];

    public static function forEvents($eventIds)
    {
        if (!Schema::hasTable('competition_pageant_sheet_themes')) return collect();
        return DB::table('competition_pageant_sheet_themes')->whereIn('event_id', $eventIds)->pluck('theme', 'event_id');
    }

    public static function safe($theme): string
    {
        return is_string($theme) && isset(self::OPTIONS[$theme]) ? $theme : 'classic';
    }
}