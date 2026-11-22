<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class ManualResultController
{
    public function store(Request $request)
    {
        $data = $request->validate(['entry_id'=>'required|integer|min:1', 'total_score'=>'required|numeric|min:0|max:999999.9999|decimal:0,4', 'rank_position'=>'required|integer|min:1|max:4294967295']);
        try {
            DB::transaction(function () use ($data) {
                $entry = DB::table('competition_entries')->where('entry_id', $data['entry_id'])->lockForUpdate()->first();
                if (!$entry || $entry->status !== 'Registered' || (($entry->participant_id === null) === ($entry->team_id === null))) {
                    throw ValidationException::withMessages(['entry_id'=>'Choose a registered individual or team entry.']);
                }
                $this->assertSports($entry->event_id);
                if (DB::table('competition_results')->where('entry_id', $entry->entry_id)->exists()) {
                    throw ValidationException::withMessages(['entry_id'=>'A result already exists for this entry.']);
                }
                DB::table('competition_results')->insert($data + ['result_status'=>'Provisional', 'record_uuid'=>(string) Str::uuid(), 'calculated_at'=>now()]);
            });
        } catch (UniqueConstraintViolationException $exception) {
            throw ValidationException::withMessages(['entry_id'=>'A result already exists for this entry.']);
        }
        return redirect()->route('page', 'rankings')->with('success','Provisional result recorded.');
    }

    public function finalize(int $id)
    {
        DB::transaction(function () use ($id) {
            $result = DB::table('competition_results')->where('result_id', $id)->lockForUpdate()->first();
            abort_unless($result, 404);
            $entry = DB::table('competition_entries')->where('entry_id', $result->entry_id)->lockForUpdate()->first();
            if ($entry) $this->assertSports($entry->event_id);
            if ($result->result_status !== 'Provisional' || !$entry || $entry->status !== 'Registered' || !$result->rank_position || (($entry->participant_id === null) === ($entry->team_id === null))) {
                throw ValidationException::withMessages(['result'=>'Only a ranked provisional result for a registered entry can be finalized.']);
            }
            DB::table('competition_results')->where('result_id', $id)->where('result_status', 'Provisional')->update(['result_status'=>'Finalized', 'finalized_at'=>now()]);
        });
        return redirect()->route('page','rankings')->with('success','Result finalized. It may be public if its event is published.');
    }

    public function award(Request $request, int $id)
    {
        $data = $request->validate(['points_awarded'=>'required|numeric|min:0|max:999999.99|decimal:0,2']);
        try {
            DB::transaction(function () use ($request, $id, $data) {
                $result = DB::table('competition_results')->where('result_id', $id)->lockForUpdate()->first();
                abort_unless($result, 404);
                $entry = DB::table('competition_entries')->where('entry_id', $result->entry_id)->lockForUpdate()->first();
                if ($entry) $this->assertSports($entry->event_id);
                if ($result->result_status !== 'Finalized' || !$entry || $entry->status !== 'Registered' || (($entry->participant_id === null) === ($entry->team_id === null))) {
                    throw ValidationException::withMessages(['points_awarded'=>'Points require a finalized result for a registered individual or team.']);
                }
                if (DB::table('competition_point_awards')->where('result_id', $id)->exists()) {
                    throw ValidationException::withMessages(['points_awarded'=>'Points have already been awarded for this result.']);
                }
                DB::table('competition_point_awards')->insert(['result_id'=>$id, 'participant_id'=>$entry->participant_id, 'team_id'=>$entry->team_id, 'points_awarded'=>$data['points_awarded'], 'approved_by'=>$request->session()->get('admin_id'), 'record_uuid'=>(string) Str::uuid(), 'awarded_at'=>now()]);
            });
        } catch (UniqueConstraintViolationException $exception) {
            throw ValidationException::withMessages(['points_awarded'=>'Points have already been awarded for this result.']);
        }
        return redirect()->route('page','rankings')->with('success','Points awarded. They may be public if the event is published.');
    }

    private function assertSports(int $event): void
    {
        if (!DB::table('competitions')->where('event_id', $event)->whereRaw('LOWER(TRIM(event_category)) = ?', ['sports'])->exists()) {
            throw ValidationException::withMessages(['event'=>'Only Sports events can be managed in sports results.']);
        }
        if (\Illuminate\Support\Facades\Schema::hasTable('sports_result_configs') && DB::table('sports_result_configs')->where('event_id',$event)->exists()) throw ValidationException::withMessages(['event'=>'Use the configured automatic sports results workflow.']);
    }
}