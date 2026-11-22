<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class PageantDivisionController
{
    public function store(Request $request, int $event)
    {
        $data = $request->validate(['divisions'=>'required|array|min:1', 'divisions.*'=>'required|in:Mr,Ms']);
        DB::transaction(function () use ($request, $event, $data) {
            $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
            abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant' && \App\Support\PageantNames::is($pageant->event_name, 'mr-ms-adfc'), 404);
            if (\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && DB::table('competition_pageant_advancements')->where('event_id',$event)->exists()) throw ValidationException::withMessages(['divisions'=>'Divisions cannot be changed after Top 6 is confirmed.']);
            $entries = DB::table('competition_entries as e')->join('competition_participants as p','p.participant_id','=','e.participant_id')->where('e.event_id',$event)->where('e.status','Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->lockForUpdate()->pluck('e.entry_id')->map(fn ($id)=>(string)$id)->sort()->values()->all();
            $results = DB::table('competition_results as r')->join('competition_entries as e','e.entry_id','=','r.entry_id')->where('e.event_id',$event)->lockForUpdate()->exists();
            if ($results) throw ValidationException::withMessages(['divisions'=>'Divisions cannot be changed while results exist for this pageant.']);
            $submitted = array_map('strval', array_keys($data['divisions'])); sort($submitted);
            if (!$entries || $entries !== $submitted) throw ValidationException::withMessages(['divisions'=>'Assign a division to every registered student candidate. Reload if the roster changed.']);
            $scoringStarted = DB::table('competition_pageant_categories as c')->join('competition_pageant_category_scores as s','s.category_id','=','c.id')->where('c.event_id',$event)->exists();
            if ($scoringStarted) {
                $existing = DB::table('competition_pageant_divisions')->whereIn('entry_id',$entries)->get()->keyBy('entry_id');
                foreach ($data['divisions'] as $id => $division) if ($existing->has($id) && $existing->get($id)->division !== $division) throw ValidationException::withMessages(['divisions'=>'Previously assigned divisions cannot be changed after scoring begins.']);
            }
            foreach ($data['divisions'] as $id => $division) {
                if (\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles') && DB::table('competition_pageant_candidate_profiles')->where('entry_id',$id)->where('division','!=',$division)->exists()) throw ValidationException::withMessages(['divisions'=>'Remove or resolve the candidate profile before changing its division.']);
                DB::table('competition_pageant_divisions')->updateOrInsert(['entry_id'=>$id], ['division'=>$division,'assigned_by'=>$request->session()->get('admin_id'),'assigned_at'=>now()]);
            }
        });
        return back()->with('success','Candidate divisions saved.');
    }
}