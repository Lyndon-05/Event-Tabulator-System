<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

final class PageantSelection
{
    public static function choose($editions, $requested)
    {
        if ($requested === null) return $editions->count() === 1 ? $editions->first() : null;
        abort_unless(is_string($requested) && ctype_digit($requested) && (int) $requested > 0, 404);
        $edition = $editions->firstWhere('event_id', (int) $requested);
        abort_unless($edition, 404);
        return $edition;
    }

    /** Invoke inside a transaction before modifying a tab-scoped event. */
    public static function lock(string $key, $eventId): object
    {
        if (!isset(PageantNames::LABELS[$key])) throw ValidationException::withMessages(['event_id'=>'Choose a valid pageant tab.']);
        $event = DB::table('competitions')->where('event_id', $eventId)->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant'])->lockForUpdate()->first();
        if (!$event || !PageantNames::is($event->event_name, $key)) throw ValidationException::withMessages(['event_id'=>'The selected event does not match this pageant.']);
        return $event;
    }
}