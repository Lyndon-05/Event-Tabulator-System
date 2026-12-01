<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class PublicParticipantController
{
    public function index()
    {
        try {
            $participants = DB::query()->fromSub(self::entries(), 'eligible')
                ->leftJoin('competition_participant_photos as photo', 'photo.participant_id', '=', 'eligible.participant_id')
                ->select('eligible.*', 'photo.is_public')
                ->orderBy('eligible.event_name')->orderBy('eligible.event_id')->orderBy('eligible.entry_code')
                ->orderBy('eligible.last_name')->orderBy('eligible.first_name')->orderBy('eligible.participant_id')
                ->paginate(24);
        } catch (QueryException $exception) {
            report($exception);
            return response('Participant information is currently unavailable. Please check back later.', 503)->header('Cache-Control', 'no-store, private');
        }

        return response()->view('public.participants', compact('participants'))->header('Cache-Control', 'no-store, private');
    }

    public static function entries()
    {
        $base = DB::table('competition_entries as en')
            ->join('competitions as e', 'e.event_id', '=', 'en.event_id')
            ->where('e.is_published', true)->where('en.status', 'Registered');

        $individuals = (clone $base)->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
            ->select('e.event_id', 'e.event_name', 'en.entry_code', 'p.participant_id', 'p.first_name', 'p.last_name');
        $teamMembers = (clone $base)->join('competition_team_members as tm', 'tm.team_id', '=', 'en.team_id')
            ->join('competition_participants as p', 'p.participant_id', '=', 'tm.participant_id')
            ->select('e.event_id', 'e.event_name', 'en.entry_code', 'p.participant_id', 'p.first_name', 'p.last_name');

        return $individuals->union($teamMembers);
    }

    public function photo(int $event, int $participant)
    {
        try {
            $eligible = DB::query()->fromSub(self::entries(), 'eligible')
                ->where('eligible.event_id', $event)->where('eligible.participant_id', $participant)->exists();
            $filename = $eligible ? DB::table('competition_participant_photos')->where('participant_id', $participant)->where('is_public', true)->value('filename') : null;
        } catch (QueryException $exception) {
            report($exception);
            abort(404);
        }
        abort_unless($filename && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $filename), 404);
        $disk = Storage::build(['driver' => 'local', 'root' => storage_path('app/private/participant-photos'), 'throw' => true]);
        abort_unless($disk->exists($filename), 404);
        return $disk->response($filename, null, ['Cache-Control' => 'private, no-store', 'X-Content-Type-Options' => 'nosniff']);
    }
}