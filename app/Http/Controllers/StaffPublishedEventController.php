<?php

namespace App\Http\Controllers;

use App\Support\EventRoles;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class StaffPublishedEventController
{
    private function user(Request $request)
    {
        $role = $request->session()->get('staff_role');
        $id = $request->session()->get('staff_id');
        if ($request->session()->has('tabulator_id') && !$request->session()->has('admin_id') && !$id) {
            $role = 'Tabulator';
            $id = $request->session()->get('tabulator_id');
        }
        if (!in_array($role, ['Event Organizer', 'Judge', 'Tabulator'], true) || !$id || $request->session()->has('admin_id')) {
            return null;
        }
        $user = DB::table('users')->where('user_id', $id)->where('status', 'Active')->first();
        if (!EventRoles::has($user, $role) || !empty($user->must_change_password)) return null;
        $user->role = $role;
        return $user;
    }

    public function index(Request $request)
    {
        if (!$user = $this->user($request)) return redirect()->route('login');
        try {
            $events = DB::table('competitions')->where('is_published', true)
                ->select('event_id', 'event_name', 'event_category', 'event_date', 'status')
                ->orderBy('event_date')->orderBy('event_id')->get();
            $eventsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $events = collect();
            $eventsAvailable = false;
        }
        return response()->view('staff.published-events', compact('user', 'events', 'eventsAvailable'))->header('Cache-Control', 'no-store, private');
    }

    public function show(Request $request, int $id, PublicEventController $publicEvents)
    {
        if (!$user = $this->user($request)) return redirect()->route('login');
        $response = $publicEvents->show($id);
        if ($response->getStatusCode() !== 200) return $response;
        return response()->view('staff.published-event-detail', array_merge($response->original->getData(), ['user' => $user]))->header('Cache-Control', 'no-store, private');
    }
}