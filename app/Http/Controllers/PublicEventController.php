<?php
namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PublicEventController
{
    public function chooseParticipants(Request $request)
    {
        $data = $request->validate(['event' => ['required', 'integer', 'min:1']]);
        return redirect()->route('public.events.show', $data['event'])->withFragment('participants-heading');
    }
    public function index()
    {
        // The landing page remains available before migration or during a database outage.
        try {
            $events = DB::table('competitions')->where('is_published', true)
                ->select('event_id', 'event_name', 'event_category', 'description', 'event_date', 'status')
                ->orderBy('event_date')->orderBy('event_id')->get();
            $eventsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $events = collect();
            $eventsAvailable = false;
        }
        if ($eventsAvailable) $this->attachSchedules($events);

        try {
            $rankings = DB::table('competition_results as r')
                ->join('competition_entries as en', 'en.entry_id', '=', 'r.entry_id')
                ->join('competitions as e', 'e.event_id', '=', 'en.event_id')
                ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
                ->leftJoin('competition_teams as t', 't.team_id', '=', 'en.team_id')
                ->where('e.is_published', true)->where('r.result_status', 'Finalized')
                ->select('e.event_id', 'e.event_name', 'en.entry_code', 'p.first_name', 'p.last_name', 't.team_name', 'r.rank_position', 'r.total_score')
                ->orderBy('e.event_id')->orderByRaw('r.rank_position IS NULL')
                ->orderBy('r.rank_position')->orderBy('en.entry_code')->orderBy('r.result_id')
                ->limit(100)->get();
            $rankingsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $rankings = collect();
            $rankingsAvailable = false;
        }

        try {
            $points = DB::table('competition_point_awards as a')
                ->join('competition_results as r', 'r.result_id', '=', 'a.result_id')
                ->join('competition_entries as en', 'en.entry_id', '=', 'r.entry_id')
                ->join('competitions as e', 'e.event_id', '=', 'en.event_id')
                ->join('competition_teams as t', function ($join) {
                    $join->on('t.team_id', '=', 'a.team_id')->on('t.team_id', '=', 'en.team_id');
                })
                ->whereNull('a.participant_id')->whereNull('en.participant_id')
                ->where('e.is_published', true)->where('r.result_status', 'Finalized')
                ->select('t.team_id', 't.team_name')
                ->selectRaw('SUM(a.points_awarded) as total_points, COUNT(DISTINCT e.event_id) as award_events')
                ->groupBy('t.team_id', 't.team_name')
                ->orderBy('t.team_name')->orderBy('t.team_id')->limit(100)->get();
            $pointsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $points = collect();
            $pointsAvailable = false;
        }

        [$matches, $matchesAvailable] = $this->sportsMatches();

        try {
            $participants = DB::query()->fromSub(PublicParticipantController::entries(), 'eligible')
                ->leftJoin('competition_participant_photos as photo', 'photo.participant_id', '=', 'eligible.participant_id')
                ->select('eligible.*', 'photo.is_public')->orderBy('eligible.event_name')->orderBy('eligible.event_id')->orderBy('eligible.entry_code')->orderBy('eligible.last_name')->orderBy('eligible.first_name')->orderBy('eligible.participant_id')->limit(15)->get();
            $participantsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $participants = collect();
            $participantsAvailable = false;
        }

        return response()->view('landing-handoff', compact('events', 'eventsAvailable', 'matches', 'matchesAvailable', 'rankings', 'rankingsAvailable', 'points', 'pointsAvailable', 'participants', 'participantsAvailable'))->header('Cache-Control', 'no-store, private');
    }

    public function show(int $id)
    {
        try {
            $event = DB::table('competitions')->where('event_id', $id)->where('is_published', true)
                ->select('event_id', 'event_name', 'event_category', 'description', 'event_date', 'status')
                ->first();
        } catch (QueryException $exception) {
            report($exception);
            return response('Event information is currently unavailable.', 503)->header('Cache-Control', 'no-store, private');
        }
        if (!$event) {
            return response('Event not found.', 404)->header('Cache-Control', 'no-store, private');
        }
        $this->attachSchedules(collect([$event]));

        try {
            $results = DB::table('competition_results as r')
                ->join('competition_entries as en', 'en.entry_id', '=', 'r.entry_id')
                ->join('competitions as e', 'e.event_id', '=', 'en.event_id')
                ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
                ->leftJoin('competition_teams as t', 't.team_id', '=', 'en.team_id')
                ->where('e.event_id', $id)->where('e.is_published', true)
                ->where('r.result_status', 'Finalized')
                ->select('en.entry_code', 'p.first_name', 'p.last_name', 't.team_name', 'r.total_score', 'r.rank_position')
                ->orderByRaw('r.rank_position IS NULL')->orderBy('r.rank_position')->orderBy('en.entry_code')->get();
            $resultsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $results = collect();
            $resultsAvailable = false;
        }

        [$matches, $matchesAvailable] = $this->sportsMatches($id);

        try {
            $participants = DB::query()->fromSub(PublicParticipantController::entries(), 'eligible')
                ->leftJoin('competition_participant_photos as photo', 'photo.participant_id', '=', 'eligible.participant_id')
                ->where('eligible.event_id', $id)->select('eligible.*', 'photo.is_public')
                ->orderBy('eligible.entry_code')->orderBy('eligible.last_name')->orderBy('eligible.first_name')->get();
            $participantsAvailable = true;
        } catch (QueryException $exception) {
            report($exception);
            $participants = collect();
            $participantsAvailable = false;
        }
        return response()->view('public.events.show', compact('event', 'results', 'resultsAvailable', 'matches', 'matchesAvailable', 'participants', 'participantsAvailable'))->header('Cache-Control', 'no-store, private');
    }

    private function attachSchedules($events): void
    {
        if ($events->isEmpty()) return;
        try {
            $schedules = DB::table('competition_event_schedules')->whereIn('event_id', $events->pluck('event_id'))->get()->keyBy('event_id');
            foreach ($events as $event) {
                $schedule = $schedules->get($event->event_id);
                $event->venue = $schedule->venue ?? null;
                $event->start_time = $schedule->start_time ?? null;
                $event->end_time = $schedule->end_time ?? null;
            }
        } catch (QueryException $exception) {
            report($exception);
        }
    }

    private function sportsMatches(?int $eventId = null): array
    {
        try {
            $query = DB::table('sports_matches as m')
                ->join('competitions as e', 'e.event_id', '=', 'm.event_id')
                ->join('competition_entries as a', function ($join) {
                    $join->on('a.entry_id', '=', 'm.entry_a_id')->on('a.event_id', '=', 'm.event_id');
                })
                ->join('competition_entries as b', function ($join) {
                    $join->on('b.entry_id', '=', 'm.entry_b_id')->on('b.event_id', '=', 'm.event_id');
                })
                ->leftJoin('competition_teams as ta', 'ta.team_id', '=', 'a.team_id')
                ->leftJoin('competition_teams as tb', 'tb.team_id', '=', 'b.team_id')
                ->leftJoin('competition_participants as pa', 'pa.participant_id', '=', 'a.participant_id')
                ->leftJoin('competition_participants as pb', 'pb.participant_id', '=', 'b.participant_id')
                ->where('e.is_published', true)
                ->select('m.match_id', 'm.event_id', 'e.event_name', 'm.sport', 'm.sport_label', 'm.status', 'm.score_a', 'm.score_b', 'm.period',
                    'a.entry_code as code_a', 'b.entry_code as code_b', 'ta.team_name as team_a', 'tb.team_name as team_b',
                    'pa.first_name as first_a', 'pa.last_name as last_a', 'pb.first_name as first_b', 'pb.last_name as last_b')
                ->orderByDesc('m.match_id');
            if ($eventId !== null) {
                $query->where('e.event_id', $eventId);
            }

            return [$query->limit(100)->get(), true];
        } catch (QueryException $exception) {
            report($exception);
            return [collect(), false];
        }
    }
}
