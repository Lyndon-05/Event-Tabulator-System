<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class SportsMatchController
{
    // Staff middleware must authenticate the user and set the staffUser attribute.
    private function staff(Request $request): array
    {
        $staff = $request->attributes->get('staffUser');
        $role = data_get($staff, 'role');
        $id = data_get($staff, 'user_id');
        abort_unless(in_array($role, ['Administrator', 'Tabulator'], true) && $id, 403);
        return ['role' => $role, 'user_id' => $id];
    }

    private function authorizeEvent(array $staff, $eventId): void
    {
        if ($staff['role'] === 'Administrator') {
            return;
        }
        $assignment = DB::table('competition_tabulator_assignments')
            ->where('event_id', $eventId)->where('user_id', $staff['user_id'])->lockForUpdate()->first();
        abort_unless($assignment, 403);
    }

    public function index(Request $request)
    {
        $staff = $this->staff($request);
        $sportFilter = $staff['role'] === 'Tabulator' ? $request->query('sport') : null;
        if (!in_array($sportFilter, ['basketball', 'volleyball', 'other'], true)) $sportFilter = null;
        $events = DB::table('competitions as e')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports'])
            ->when($staff['role'] === 'Tabulator', function ($query) use ($staff) {
                $query->whereExists(function ($query) use ($staff) {
                    $query->selectRaw('1')->from('competition_tabulator_assignments as a')
                        ->whereColumn('a.event_id', 'e.event_id')->where('a.user_id', $staff['user_id']);
                });
            })->select('e.event_id', 'e.event_name', 'e.is_published')->orderBy('e.event_name')->get();
        $eventIds = $events->pluck('event_id');
        $assigned = function ($query) use ($staff) {
            if ($staff['role'] === 'Tabulator') {
                $query->whereExists(function ($subquery) use ($staff) {
                    $subquery->selectRaw('1')->from('competition_tabulator_assignments as a')
                        ->whereColumn('a.event_id', 'ee.event_id')->where('a.user_id', $staff['user_id']);
                });
            }
        };
        $entries = DB::table('competition_entries as ee')->where($assigned)
            ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'ee.participant_id')
            ->leftJoin('competition_teams as t', 't.team_id', '=', 'ee.team_id')
            ->whereIn('ee.event_id', $eventIds)
            ->select('ee.entry_id', 'ee.event_id', 'ee.entry_code', 'ee.status', 'p.first_name', 'p.last_name', 't.team_name')->get();
        $matches = DB::table('sports_matches as m')->whereIn('m.event_id', $eventIds)
            ->when($sportFilter, fn ($query) => $query->where('m.sport', $sportFilter))
            ->when($staff['role'] === 'Tabulator', function ($query) use ($staff) {
                $query->whereExists(function ($query) use ($staff) {
                    $query->selectRaw('1')->from('competition_tabulator_assignments as a')
                        ->whereColumn('a.event_id', 'm.event_id')->where('a.user_id', $staff['user_id']);
                });
            })->select('m.match_id', 'm.event_id', 'm.entry_a_id', 'm.entry_b_id', 'm.sport', 'm.sport_label', 'm.score_a', 'm.score_b', 'm.period', 'm.status', 'm.version', 'm.created_at', 'm.updated_at')->get();
        $volleyballSetsAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_volleyball_sets');
        $volleyballSets = $volleyballSetsAvailable ? DB::table('competition_volleyball_sets')->whereIn('match_id', $matches->where('sport', 'volleyball')->pluck('match_id'))->orderBy('set_number')->get()->groupBy('match_id') : collect();
        return view('sports.manage', compact('events', 'entries', 'matches', 'sportFilter', 'volleyballSets', 'volleyballSetsAvailable'));
    }

    public function create(Request $request)
    {
        $staff = $this->staff($request);
        $sportFilter = $staff['role'] === 'Tabulator' ? $request->query('sport') : null;
        if ($sportFilter !== null) {
            abort_unless(in_array($sportFilter, ['basketball', 'volleyball', 'other'], true), 404);
            $request->merge(['sport' => $sportFilter]);
            if ($sportFilter !== 'other') $request->merge(['sport_label' => null]);
        }
        $data = $this->validateMatch($request, false);
        $data['status'] = 'ongoing';
        DB::transaction(function () use ($staff, $data) {
            $this->authorizeEvent($staff, $data['event_id']);
            $this->validateSportsEvent($data['event_id']);
            $this->validateEntries($data);
            $data['version'] = 0;
            $data['created_at'] = now();
            $data['updated_at'] = now();
            return DB::table('sports_matches')->insertGetId($data);
        });
        return redirect()->route('sports.index', $sportFilter ? ['sport' => $sportFilter] : [])->with('success', 'Match created.');
    }

    public function store(Request $request)
    {
        return $this->create($request);
    }

    public function update(Request $request, $match)
    {
        $staff = $this->staff($request);
        $data = $this->validateMatch($request, true);
        $sets = $data['sport'] === 'volleyball' ? $this->validateVolleyballSets($request) : null;
        if ($sets !== null) {
            $last = end($sets);
            $data['score_a'] = $last['score_a']; $data['score_b'] = $last['score_b']; $data['period'] = 'Set '.count($sets);
        }
        $data['status'] = 'completed';
        DB::transaction(function () use ($staff, $data, $match, $sets) {
            $current = DB::table('sports_matches')->where('match_id', $match)->first();
            abort_unless($current, 404);
            $this->authorizeEvent($staff, $current->event_id);
            $this->validateSportsEvent($current->event_id);
            if ($current->status === 'completed') {
                throw ValidationException::withMessages(['status' => 'Completed matches cannot be updated.']);
            }
            if ((int) $data['event_id'] !== (int) $current->event_id) {
                throw ValidationException::withMessages(['event_id' => 'The event cannot be changed.']);
            }
            if ((int)$data['entry_a_id'] !== (int)$current->entry_a_id || (int)$data['entry_b_id'] !== (int)$current->entry_b_id) throw ValidationException::withMessages(['entry_a_id'=>'Match entries cannot be changed after creation.']);
            if ($data['sport'] !== $current->sport || ($current->sport === 'other' && ($data['sport_label'] ?? null) !== $current->sport_label)) {
                throw ValidationException::withMessages(['sport' => 'The sport of an existing match cannot be changed.']);
            }
            $this->validateEntries(['event_id' => $current->event_id, 'entry_a_id' => $current->entry_a_id, 'entry_b_id' => $current->entry_b_id]);
            $this->validateEntries($data);
            $version = $data['version'];
            unset($data['version'], $data['event_id']);
            $data['version'] = DB::raw('version + 1');
            $data['updated_at'] = now();
            $updated = DB::table('sports_matches')->where('match_id', $match)
                ->where('version', $version)->where('status', '!=', 'completed')->update($data);
            if (! $updated) {
                throw ValidationException::withMessages(['version' => 'Match has changed; reload before saving.']);
            }
            if ($sets !== null) foreach ($sets as $number => $scores) DB::table('competition_volleyball_sets')->insert(['match_id'=>$match, 'set_number'=>$number] + $scores);
        });
        $filter = $staff['role'] === 'Tabulator' ? ['sport' => $data['sport']] : [];
        return redirect()->route('sports.index', $filter)->with('success', 'Match updated.');
    }

    private function validateVolleyballSets(Request $request): array
    {
        if (!\Illuminate\Support\Facades\Schema::hasTable('competition_volleyball_sets')) throw ValidationException::withMessages(['sets'=>'Volleyball set storage is unavailable. Contact the administrator.']);
        $validated = $request->validate(['sets'=>'required|array|min:1|max:5', 'sets.*.a'=>'nullable|integer|min:0|max:4294967295', 'sets.*.b'=>'nullable|integer|min:0|max:4294967295']);
        $sets = [];
        foreach ($validated['sets'] as $number => $scores) {
            if (!ctype_digit((string) $number) || (int) $number < 1 || (int) $number > 5 || !is_array($scores)) throw ValidationException::withMessages(['sets'=>'Choose valid sets numbered 1 to 5.']);
            $a = $scores['a'] ?? null; $b = $scores['b'] ?? null;
            if (($a === null || $a === '') && ($b === null || $b === '')) continue;
            if ($a === null || $a === '' || $b === null || $b === '' || (int) $a === (int) $b) throw ValidationException::withMessages(['sets'=>'Each recorded set needs two different scores.']);
            $sets[(int) $number] = ['score_a'=>(int) $a, 'score_b'=>(int) $b];
        }
        ksort($sets);
        if (!$sets || array_keys($sets) !== range(1, count($sets))) throw ValidationException::withMessages(['sets'=>'Record at least one set in order, without gaps.']);
        return $sets;
    }

    private function validateMatch(Request $request, bool $updating): array
    {
        return $request->validate([
            'event_id' => ['required', 'integer', 'min:1', 'max:4294967295'],
            'entry_a_id' => ['required', 'integer', 'min:1', 'max:4294967295'],
            'entry_b_id' => ['required', 'integer', 'min:1', 'max:4294967295', 'different:entry_a_id'],
            'sport' => ['required', Rule::in(['basketball', 'volleyball', 'other'])],
            'sport_label' => ['nullable', 'required_if:sport,other', 'string', 'max:100'],
            'score_a' => ['nullable', 'integer', 'min:0', 'max:4294967295'],
            'score_b' => ['nullable', 'integer', 'min:0', 'max:4294967295'],
            'period' => ['nullable', 'string', 'max:100'],
            'version' => [$updating ? 'required' : 'prohibited', 'integer', 'min:0', 'max:4294967294'],
        ]);
    }

    private function validateSportsEvent($eventId): void
    {
        $event = DB::table('competitions')->where('event_id', $eventId)->lockForUpdate()->first();
        if (!$event || strtolower(trim((string) $event->event_category)) !== 'sports') {
            throw ValidationException::withMessages(['event_id' => 'Choose an event categorized as Sports.']);
        }
        if (\Illuminate\Support\Facades\Schema::hasTable('sports_result_configs') && DB::table('sports_result_configs')->where('event_id',$eventId)->whereNotNull('confirmed_at')->exists()) throw ValidationException::withMessages(['event_id'=>'Results are confirmed; matches are locked.']);
    }

    private function validateEntries(array $data): void
    {
        // Lock entries so registration cannot change while the match is written.
        $count = DB::table('competition_entries')->where('event_id', $data['event_id'])
            ->where('status', 'Registered')->whereIn('entry_id', [$data['entry_a_id'], $data['entry_b_id']])
            ->lockForUpdate()->get(['entry_id'])->count();
        if ($count !== 2) {
            throw ValidationException::withMessages(['entry_a_id' => 'Choose two different participants or teams registered for this event.']);
        }
    }
}
