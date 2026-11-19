<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class PageantCandidateController
{
    public function store(Request $request, int $event)
    {
        $data = $request->validate([
            'participant_id' => 'required|integer|min:1',
            'entry_code' => 'required|string|max:30',
        ]);

        try {
            DB::transaction(function () use ($event, $data) {
                $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
                abort_unless($pageant && strtolower(trim($pageant->event_category)) === 'pageant', 404);
                \App\Support\PageantRosterGuard::assertRegistrationAllowed($pageant);
                $participant = DB::table('competition_participants')->where('participant_id', $data['participant_id'])->lockForUpdate()->first();
                if (!$participant || $participant->status !== 'Active' || !$participant->student_id || !DB::table('enrollments')->where('student_id', $participant->student_id)->where('enrollment_status', 'Confirmed')->exists()) {
                    throw ValidationException::withMessages(['participant_id' => 'Choose an active participant linked to a student with a confirmed enrollment.']);
                }
                if (DB::table('competition_entries')->where('event_id', $event)->where('participant_id', $participant->participant_id)->exists()) {
                    throw ValidationException::withMessages(['participant_id' => 'This student is already entered in the pageant.']);
                }
                if (DB::table('competition_entries')->where('event_id', $event)->where('entry_code', $data['entry_code'])->exists()) {
                    throw ValidationException::withMessages(['entry_code' => 'This entry code is already used in the pageant.']);
                }
                DB::table('competition_entries')->insert(['event_id' => $event, 'participant_id' => $participant->participant_id, 'team_id' => null, 'entry_code' => $data['entry_code'], 'record_uuid' => (string) Str::uuid()]);
            });
        } catch (UniqueConstraintViolationException $exception) {
            throw ValidationException::withMessages(['entry_code' => 'The student or entry code is already registered for this pageant.']);
        }
        return back()->with('success', 'Candidate registered for the pageant.');
    }
}