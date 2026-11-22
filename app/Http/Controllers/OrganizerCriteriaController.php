<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class OrganizerCriteriaController
{
    public function index(Request $request)
    {
        $user = DB::table('users')->where('user_id', $request->session()->get('staff_id'))->where('status', 'Active')->first();
        $user->role = 'Event Organizer';
        $names = \App\Support\PageantNames::LABELS;
        $selected = $request->query('pageant', 'mr-ms-adfc');
        abort_unless(is_string($selected) && isset($names[$selected]), 404);
        $editions = \App\Support\PageantNames::query(DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant']), $selected)->orderByDesc('event_date')->orderByDesc('event_id')->get(['event_id','event_name','event_date']);
        $edition = \App\Support\PageantSelection::choose($editions, $request->query('event'));
        $events = $edition ? collect([$edition]) : collect();
        $criteria = DB::table('competition_criteria as c')->join('competitions as e', 'e.event_id', '=', 'c.event_id')->whereIn('c.event_id', $events->pluck('event_id'))->select('c.*', 'e.event_name')->orderBy('e.event_name')->orderBy('c.display_order')->get();
        return response()->view('staff.organizer-criteria', compact('user', 'events', 'criteria', 'names', 'selected', 'editions', 'edition'))->header('Cache-Control', 'no-store, private');
    }

    public function store(Request $request, AdminController $controller)
    {
        return DB::transaction(function () use ($request, $controller) {
            $key = (string) $request->input('_pageant');
            \App\Support\PageantSelection::lock($key, $request->input('event_id'));
            $controller->store($request, 'criteria');
            return redirect()->route('organizer.criteria.index', ['pageant'=>$key, 'event'=>$request->input('event_id')])->with('success', 'Criterion saved.');
        });
    }

    public function update(Request $request, int $id, AdminController $controller)
    {
        return DB::transaction(function () use ($request, $id, $controller) {
            $original = DB::table('competition_criteria')->where('criterion_id', $id)->first();
            abort_unless($original, 404);
            $event = \App\Support\PageantSelection::lock((string) $request->input('_pageant'), $request->input('event_id'));
            abort_unless((int) $original->event_id === (int) $event->event_id, 404);
            $controller->update($request, 'criteria', $id);
            return redirect()->route('organizer.criteria.index', ['pageant'=>$request->input('_pageant'), 'event'=>$request->input('event_id')])->with('success', 'Criterion updated.');
        });
    }

}