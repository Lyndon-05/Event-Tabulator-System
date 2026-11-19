<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class PageantRoundController
{
    public function index(Request $request)
    {
        $user = $request->attributes->get('pageantManager');
        $events = DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant'])->orderBy('event_name')->get();
        $rounds = DB::table('competition_pageant_rounds')->orderBy('round_order')->get();
        $criteria = DB::table('competition_pageant_round_criteria')->orderBy('id')->get();
        return response()->view('staff.pageant-rounds', compact('user', 'events', 'rounds', 'criteria'))->header('Cache-Control', 'no-store, private');
    }

    public function store(Request $request, int $event)
    {
        $criteria = $request->input('criteria');
        if (is_array($criteria)) {
            $request->merge(['criteria' => array_values(array_filter($criteria, fn ($criterion) => !is_array($criterion) || array_filter($criterion, fn ($value) => $value !== null && $value !== '') !== []))]);
        }
        $data = $request->validate([
            'name'=>'required|string|max:150', 'round_order'=>'required|integer|min:1|max:100',
            'weight'=>'required|numeric|gt:0|max:100|decimal:0,2', 'advance_count'=>'nullable|integer|min:1',
            'criteria'=>'required|array|min:1|max:30', 'criteria.*.name'=>'required|string|max:150',
            'criteria.*.weight'=>'required|numeric|gt:0|max:100|decimal:0,2',
            'criteria.*.maximum_score'=>'required|numeric|gt:0|max:99999.99|decimal:0,2',
        ]);
        if (abs(array_sum(array_column($data['criteria'], 'weight')) - 100) > 0.000001) {
            throw ValidationException::withMessages(['criteria'=>'Criterion weights must total 100%.']);
        }
        DB::transaction(function () use ($event, $data) {
            $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
            abort_unless($pageant && strtolower(trim($pageant->event_category)) === 'pageant', 404);
            if (DB::table('competition_pageant_round_scores as s')->join('competition_pageant_round_criteria as c', 'c.id', '=', 's.criterion_id')->join('competition_pageant_rounds as r', 'r.id', '=', 'c.round_id')->where('r.event_id', $event)->exists()) {
                throw ValidationException::withMessages(['name'=>'Rounds cannot be changed after scoring begins.']);
            }
            $rounds = DB::table('competition_pageant_rounds')->where('event_id', $event)->get();
            if ($rounds->contains('round_order', (int) $data['round_order'])) {
                throw ValidationException::withMessages(['round_order'=>'That round number is already used.']);
            }
            if ((float) $rounds->sum('weight') + (float) $data['weight'] > 100.000001) {
                throw ValidationException::withMessages(['weight'=>'Round weights cannot exceed 100%.']);
            }
            $id = DB::table('competition_pageant_rounds')->insertGetId(['event_id'=>$event, 'name'=>$data['name'], 'round_order'=>$data['round_order'], 'weight'=>$data['weight'], 'advance_count'=>$data['advance_count'] ?? null, 'created_at'=>now(), 'updated_at'=>now()]);
            foreach ($data['criteria'] as $criterion) {
                DB::table('competition_pageant_round_criteria')->insert(['round_id'=>$id, 'name'=>$criterion['name'], 'weight'=>$criterion['weight'], 'maximum_score'=>$criterion['maximum_score']]);
            }
        });
        return back()->with('success', 'Round and criteria saved.');
    }
}