<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class PointRuleController
{
    public function store(Request $request)
    {
        $data = $request->validate([
            'event_id' => ['required', 'integer', 'min:1', Rule::exists('competitions', 'event_id')],
            'rank_position' => ['required', 'integer', 'min:1', 'max:4294967295', Rule::unique('competition_point_rules', 'rank_position')->where('event_id', $request->input('event_id'))],
            'points_value' => ['required', 'numeric', 'min:0', 'max:999999.99', 'decimal:0,2'],
        ]);
        if (!DB::table('competitions')->where('event_id', $data['event_id'])->whereRaw('LOWER(TRIM(event_category)) = ?', ['sports'])->exists()) throw ValidationException::withMessages(['event_id'=>'Choose an event categorized as Sports.']);
        try {
            DB::transaction(function () use ($data) {
                DB::table('competitions')->where('event_id',$data['event_id'])->lockForUpdate()->first();
                if (\Illuminate\Support\Facades\Schema::hasTable('sports_result_configs') && DB::table('sports_result_configs')->where('event_id',$data['event_id'])->whereNotNull('confirmed_at')->exists()) throw ValidationException::withMessages(['event_id'=>'Point rules are locked after sports results are confirmed.']);
                DB::table('competition_point_rules')->insert($data + ['record_uuid' => (string) Str::uuid(), 'created_at' => now()]);
            });
        } catch (UniqueConstraintViolationException $exception) {
            throw ValidationException::withMessages(['rank_position' => 'A rule for this event and placement already exists.']);
        }
        return redirect()->route('page', 'points')->with('success', 'Point rule added. This does not automatically award points.');
    }
}