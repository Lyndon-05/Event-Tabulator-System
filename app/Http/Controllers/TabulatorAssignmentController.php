<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use App\Support\EventAdministrator;

class TabulatorAssignmentController
{
    private function authorizeAdmin(): void
    {
        $admin = view()->shared('adminUser');
        abort_unless(EventAdministrator::allows($admin), 403);
    }

    public function index(Request $request)
    {
        $this->authorizeAdmin();
        $section = $request->query('section', 'pageant');
        abort_unless(is_string($section) && in_array($section, ['pageant', 'sports', 'other'], true), 404);
        if ($section === 'pageant') return app(PageantPanelController::class)->index($request);
        $events = DB::table('competitions')->where(function ($q) use ($section) {
            if ($section === 'sports') $q->whereRaw('LOWER(TRIM(event_category)) = ?', ['sports']);
            else $q->whereNull('event_category')->orWhereRaw('LOWER(TRIM(event_category)) NOT IN (?, ?)', ['sports', 'pageant']);
        })->orderBy('event_name')->get(['event_id', 'event_name', 'event_category']);
        $tabulators = \App\Support\EventRoles::users('Tabulator')->orderBy('u.full_name')->get(['u.user_id', 'u.full_name']);
        $assignments = DB::table('competition_tabulator_assignments as a')
            ->join('competitions as e', 'e.event_id', '=', 'a.event_id')
            ->join('users as u', 'u.user_id', '=', 'a.user_id')
            ->whereIn('a.event_id', $events->pluck('event_id'))
            ->select('a.record_uuid', 'e.event_name', 'u.full_name')
            ->orderBy('e.event_name')->orderBy('u.full_name')->get();

        return view('sports.assignments', compact('events', 'tabulators', 'assignments', 'section'))
            ->with('staffUser', view()->shared('adminUser'));
    }

    public function store(Request $request)
    {
        $this->authorizeAdmin();
        $data = $request->validate([
            'event_id' => ['required', 'integer', Rule::exists('competitions', 'event_id')],
            'user_id' => ['required', 'integer'],
        ]);
        if (!\App\Support\EventRoles::users('Tabulator')->where('u.user_id', $data['user_id'])->exists()) throw \Illuminate\Validation\ValidationException::withMessages(['user_id' => 'Choose an active tabulator with event access.']);

        $section = DB::transaction(function () use ($data, &$inserted) {
            $event = DB::table('competitions')->where('event_id', $data['event_id'])->lockForUpdate()->first();
            abort_unless($event, 404);
            $category = strtolower(trim((string) $event->event_category));
            if ($category === 'pageant') throw \Illuminate\Validation\ValidationException::withMessages(['event_id'=>'Assign pageant tabulators through the pageant panel.']);
            $inserted = DB::table('competition_tabulator_assignments')->insertOrIgnore([
                'event_id' => $data['event_id'], 'user_id' => $data['user_id'],
                'record_uuid' => (string) Str::uuid(), 'created_at' => now(), 'updated_at' => now(),
            ]);
            return $category === 'sports' ? 'sports' : 'other';
        });

        if (!$inserted) {
            return redirect()->route('assignments.index', ['section'=>$section])->withErrors(['user_id' => 'The assignment could not be added; it may already exist.']);
        }
        return redirect()->route('assignments.index', ['section'=>$section])->with('success', 'Tabulator assignment saved.');
    }

    public function destroy(Request $request, $assignment)
    {
        $this->authorizeAdmin();
        $deleted = DB::table('competition_tabulator_assignments')->where('record_uuid', $assignment)->delete();
        abort_unless($deleted, 404);

        return back()->with('success', 'Tabulator assignment removed.');
    }
}
