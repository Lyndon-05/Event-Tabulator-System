<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

final class PageantSetup
{
    /** Setup requirements vary by pageant. */
    public static function missing(object $event): array
    {
        if (PageantCombinedSettings::applies($event)) {
            $missing = PageantCombinedSettings::method((int) $event->event_id) ? [] : ['Save a scoring system for the combined Top 5.'];
            $entries = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->where('e.event_id', $event->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->pluck('e.entry_id');
            if ($entries->isEmpty()) $missing[] = 'Register at least one student candidate.';
            $profiles = Schema::hasTable('competition_pageant_candidate_profiles') ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event->event_id)->whereIn('entry_id', $entries)->get()->keyBy('entry_id') : collect();
            $numbers = []; $names = []; $duplicateName = false;
            foreach ($entries as $id) {
                $profile = $profiles->get($id);
                if (!$profile || (int) $profile->production_number < 1 || trim((string) $profile->display_name) === '' || isset($numbers[(int) $profile->production_number])) { $missing[] = 'Save a unique production number and display name for every candidate.'; break; }
                $numbers[(int) $profile->production_number] = true;
                $name = PageantDisplayName::key((string) $profile->display_name);
                if (isset($names[$name])) $duplicateName = true;
                $names[$name] = true;
            }
            if ($duplicateName) $missing[] = 'Each candidate must have a unique display name within this event.';
            if (!Schema::hasTable('competition_pageant_candidate_profiles')) $missing[] = 'Candidate profile storage is unavailable.';
            return $missing;
        }
        if (!PageantNames::is((string) $event->event_name, 'mr-ms-adfc')) return [];
        $missing = [];
        $tables = ['competition_pageant_top_six_methods', 'competition_pageant_top_six_order', 'competition_pageant_top_six_tie_decisions'];
        if (collect($tables)->contains(fn ($table) => !Schema::hasTable($table)) || !in_array(DB::table('competition_pageant_top_six_methods')->where('event_id', $event->event_id)->value('method'), ['percentage', 'ranking'], true)) $missing[] = 'Save a Top 6 selection method.';
        $entries = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->where('e.event_id', $event->event_id)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->pluck('e.entry_id');
        if ($entries->isEmpty()) $missing[] = 'Register at least one student candidate.';
        $divisions = Schema::hasTable('competition_pageant_divisions') ? DB::table('competition_pageant_divisions')->whereIn('entry_id', $entries)->get()->keyBy('entry_id') : collect();
        $profiles = Schema::hasTable('competition_pageant_candidate_profiles') ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event->event_id)->whereIn('entry_id', $entries)->get()->keyBy('entry_id') : collect();
        $divisionMissing = false; $profileMissing = false; $names = []; $duplicateName = false;
        foreach ($entries as $id) {
            $division = $divisions->get($id)->division ?? null;
            $profile = $profiles->get($id);
            if (!in_array($division, ['Mr', 'Ms'], true)) $divisionMissing = true;
            if (!$profile || !in_array($division, ['Mr', 'Ms'], true) || $profile->division !== $division || (int) $profile->production_number < 1 || trim((string) $profile->display_name) === '') $profileMissing = true;
            if ($profile && trim((string) $profile->display_name) !== '') {
                $name = PageantDisplayName::key((string) $profile->display_name);
                if (isset($names[$name])) $duplicateName = true;
                $names[$name] = true;
            }
        }
        if ($divisionMissing || !Schema::hasTable('competition_pageant_divisions')) $missing[] = 'Assign a division to every candidate.';
        if ($profileMissing || !Schema::hasTable('competition_pageant_candidate_profiles')) $missing[] = 'Save a production number and display name for every candidate.';
        if ($duplicateName) $missing[] = 'Each candidate must have a unique display name within this event.';
        return $missing;
    }

    public static function ensureReady(object $event): void
    {
        $missing = self::missing($event);
        if ($missing) throw ValidationException::withMessages(['setup'=>'Complete pageant setup before proceeding: '.implode(' ', $missing)]);
    }
}