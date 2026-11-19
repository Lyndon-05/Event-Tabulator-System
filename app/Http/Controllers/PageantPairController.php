<?php

namespace App\Http\Controllers;

use App\Support\EventRoles;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class PageantPairController
{
    public function index(Request $request)
    {
        $user = $request->attributes->get('pageantManager');
        $judges = DB::table('competition_judges as j')->join('competitions as e', 'e.event_id', '=', 'j.event_id')
            ->join('users as u', 'u.user_id', '=', 'j.judge_user_id')
            ->leftJoin('competition_pageant_judge_tabulator_pairs as p', 'p.assignment_id', '=', 'j.assignment_id')
            ->leftJoin('users as a', 'a.user_id', '=', 'p.active_user_id')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->where('j.status', 'Active')
            ->select('j.assignment_id', 'e.event_name', 'u.full_name as judge_name', 'p.id as pair_id', 'p.primary_user_id', 'p.backup_user_id', 'p.active_user_id', 'p.activated_at', 'p.activation_reason', 'a.full_name as active_name')
            ->orderBy('e.event_name')->orderBy('u.full_name')->get();
        $tabulators = EventRoles::users('Tabulator')->orderBy('u.full_name')->get(['u.user_id', 'u.full_name']);
        return response()->view('staff.pageant-pairs', compact('user', 'judges', 'tabulators'))->header('Cache-Control', 'no-store, private');
    }

    public function store(Request $request, int $assignment)
    {
        abort_unless($request->attributes->get('pageantManager')?->role === 'Administrator', 403);
        $data = $request->validate(['primary_user_id'=>'required|integer|min:1', 'backup_user_id'=>'nullable|integer|min:1|different:primary_user_id']);
        DB::transaction(function () use ($assignment, $data) {
            $judge = DB::table('competition_judges as j')->join('competitions as e', 'e.event_id', '=', 'j.event_id')
                ->where('j.assignment_id', $assignment)->where('j.status', 'Active')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->lockForUpdate()->first();
            abort_unless($judge, 404);
            if (DB::table('competition_pageant_judge_tabulator_pairs')->where('assignment_id', $assignment)->exists()) {
                throw ValidationException::withMessages(['assignment' => 'This judge already has a tabulator pair.']);
            }
            foreach (array_filter([$data['primary_user_id'], $data['backup_user_id'] ?? null]) as $id) {
                if (!EventRoles::users('Tabulator')->where('u.user_id', $id)->exists()) {
                    throw ValidationException::withMessages(['primary_user_id' => 'Select active tabulators with event access.']);
                }
            }
            DB::table('competition_pageant_judge_tabulator_pairs')->insert(['assignment_id'=>$assignment, 'primary_user_id'=>$data['primary_user_id'], 'backup_user_id'=>$data['backup_user_id'] ?? null, 'active_user_id'=>$data['primary_user_id'], 'created_at'=>now(), 'updated_at'=>now()]);
        });
        return back()->with('success', 'Primary and backup assignment saved.');
    }

    public function activate(Request $request, int $pair)
    {
        abort_unless($request->attributes->get('pageantManager')?->role === 'Administrator', 403);
        $data = $request->validate(['reason'=>'required|string|max:1000']);
        DB::transaction(function () use ($pair, $data, $request) {
            $record = DB::table('competition_pageant_judge_tabulator_pairs')->where('id', $pair)->lockForUpdate()->first();
            abort_unless($record, 404);
            if (!$record->backup_user_id || $record->activated_at || !EventRoles::users('Tabulator')->where('u.user_id', $record->backup_user_id)->exists()) {
                throw ValidationException::withMessages(['reason'=>'An active backup is required and takeover can happen only once.']);
            }
            DB::table('competition_pageant_judge_tabulator_pairs')->where('id', $pair)->update(['active_user_id'=>$record->backup_user_id, 'activated_by'=>$request->attributes->get('pageantManager')->user_id, 'activation_reason'=>$data['reason'], 'activated_at'=>now(), 'updated_at'=>now()]);
        });
        return back()->with('success', 'Backup activated for the rest of this pageant.');
    }
}