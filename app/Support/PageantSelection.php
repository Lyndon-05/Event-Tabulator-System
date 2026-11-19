<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

final class PageantSelection
{
    /** Invoke inside a transaction before modifying a tab-scoped event. */
    public static function lock(string $key, $eventId): object
    {
        if (!isset(PageantNames::LABELS[$key])) throw ValidationException::withMessages(['event_id'=>'Choose a valid pageant tab.']);
        $events = DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant'])
            ->whereIn(DB::raw('LOWER(TRIM(event_name))'), PageantNames::matches($key))
            ->orderBy('event_id')->lockForUpdate()->get();
        if ($events->count() !== 1 || (int) $events->first()->event_id !== (int) $eventId) {
            throw ValidationException::withMessages(['event_id'=>'The selected pageant must match exactly one event. Check the pageant tab and event names.']);
        }
        return $events->first();
    }
}