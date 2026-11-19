<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class PageantScoreController
{
    public function store(Request $request, int $round)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        $data = $request->validate(['assignment_id'=>'required|integer|min:1', 'entry_id'=>'required|integer|min:1', 'scores'=>'required|array', 'scores.*'=>'required|numeric|min:0|decimal:0,2']);
        try {
            DB::transaction(function () use ($round, $data, $user) {
                $roundRecord = DB::table('competition_pageant_rounds')->where('id', $round)->first();
                abort_unless($roundRecord, 404);
                $event = DB::table('competitions')->where('event_id', $roundRecord->event_id)->lockForUpdate()->first();
                abort_unless($event && strtolower(trim($event->event_category)) === 'pageant', 404);
                $pair = DB::table('competition_pageant_judge_tabulator_pairs')->where('assignment_id', $data['assignment_id'])->lockForUpdate()->first();
                abort_unless($pair && (int) $pair->active_user_id === (int) $user->user_id, 403);
                $judge = DB::table('competition_judges')->where('assignment_id', $data['assignment_id'])->where('event_id', $event->event_id)->where('status', 'Active')->exists();
                $entry = DB::table('competition_entries as en')->join('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')->where('en.entry_id', $data['entry_id'])->where('en.event_id', $event->event_id)->where('en.status', 'Registered')->whereNotNull('p.student_id')->whereNull('en.team_id')->exists();
                abort_unless($judge && $entry, 404);
                $first = DB::table('competition_pageant_rounds')->where('event_id', $event->event_id)->orderBy('round_order')->value('id');
                if ((int) $first !== $round) throw ValidationException::withMessages(['scores'=>'Later-round scoring is unavailable until advancement is implemented.']);
                $weights = DB::table('competition_pageant_rounds')->where('event_id', $event->event_id)->sum('weight');
                if (abs((float) $weights - 100) > 0.000001) throw ValidationException::withMessages(['scores'=>'Round weights must total 100% before scoring.']);
                $criteria = DB::table('competition_pageant_round_criteria')->where('round_id', $round)->get();
                if ($criteria->isEmpty() || abs((float) $criteria->sum('weight') - 100) > 0.000001 || count($data['scores']) !== $criteria->count()) throw ValidationException::withMessages(['scores'=>'Enter one score for every criterion.']);
                foreach ($criteria as $criterion) {
                    $value = $data['scores'][$criterion->id] ?? null;
                    if ($value === null || (float) $value > (float) $criterion->maximum_score) throw ValidationException::withMessages(['scores'=>'Each criterion score must be within its allowed range.']);
                    DB::table('competition_pageant_round_scores')->insert(['criterion_id'=>$criterion->id, 'assignment_id'=>$data['assignment_id'], 'entry_id'=>$data['entry_id'], 'recorded_by'=>$user->user_id, 'score'=>$value, 'created_at'=>now(), 'updated_at'=>now()]);
                }
            });
        } catch (UniqueConstraintViolationException $exception) {
            throw ValidationException::withMessages(['scores'=>'This judge has already submitted scores for that candidate and round.']);
        }
        return back()->with('success', 'Scores recorded. Rankings and advancement are not yet available.');
    }
}