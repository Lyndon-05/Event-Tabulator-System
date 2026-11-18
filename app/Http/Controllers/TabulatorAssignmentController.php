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

    public function index()
    {
        $this->authorizeAdmin();
        $events = DB::table('competitions')->orderBy('event_name')->get(['event_id', 'event_name']);
        $tabulators = \App\Support\EventRoles::users('Tabulator')->orderBy('u.full_name')->get(['u.user_id', 'u.full_name']);
        $assignments = DB::table('competition_tabulator_assignments as a')
            ->join('competitions as e', 'e.event_id', '=', 'a.event_id')
            ->join('users as u', 'u.user_id', '=', 'a.user_id')
            ->select('a.record_uuid', 'e.event_name', 'u.full_name')
            ->orderBy('e.event_name')->orderBy('u.full_name')->get();

        return view('sports.assignments', compact('events', 'tabulators', 'assignments'))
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

        $inserted = DB::table('competition_tabulator_assignments')->insertOrIgnore([
            'event_id' => $data['event_id'], 'user_id' => $data['user_id'],
            'record_uuid' => (string) Str::uuid(), 'created_at' => now(), 'updated_at' => now(),
        ]);

        if (!$inserted) {
            return redirect()->route('assignments.index')->withErrors(['user_id' => 'The assignment could not be added; it may already exist.']);
        }
        return redirect()->route('assignments.index')->with('success', 'Tabulator assignment saved.');
    }

    public function destroy(Request $request, $assignment)
    {
        $this->authorizeAdmin();
        $deleted = DB::table('competition_tabulator_assignments')->where('record_uuid', $assignment)->delete();
        abort_unless($deleted, 404);

        return redirect()->route('assignments.index')->with('success', 'Tabulator assignment removed.');
    }
}
