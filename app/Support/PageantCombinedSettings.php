<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

final class PageantCombinedSettings
{
    public static function applies(object $event): bool
    {
        return PageantNames::is((string) $event->event_name, 'miss-sports') || PageantNames::is((string) $event->event_name, 'queen-asian');
    }

    public static function method(int $event): ?string
    {
        if (!Schema::hasTable('competition_pageant_combined_methods')) return null;
        $method = DB::table('competition_pageant_combined_methods')->where('event_id', $event)->value('method');
        return in_array($method, ['points', 'ranking'], true) ? $method : null;
    }
}