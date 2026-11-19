<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

final class PageantRosterGuard
{
    /** Call while holding the competition row lock in the surrounding transaction. */
    public static function assertRegistrationAllowed(object $event): void
    {
        if (strtolower(trim((string) ($event->event_category ?? ''))) !== 'pageant') return;
        if (!Schema::hasTable('competition_pageant_categories') || !Schema::hasTable('competition_pageant_category_scores')) {
            throw ValidationException::withMessages(['event_id'=>'Pageant scoring information is unavailable. Candidate registration is paused for safety.']);
        }
        $started = DB::table('competition_pageant_categories as c')->where('c.event_id', $event->event_id)->where(function ($query) {
            $query->whereNotNull('c.closed_at')->orWhereExists(fn ($q) => $q->selectRaw('1')->from('competition_pageant_category_scores as s')->whereColumn('s.category_id', 'c.id'));
        })->exists();
        if ($started) throw ValidationException::withMessages(['event_id'=>'Candidates cannot be added after pageant scoring has started.']);
    }
}