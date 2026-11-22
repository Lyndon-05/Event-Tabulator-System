<?php

namespace App\Http\Controllers;

use App\Support\SportsResults;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class SportsResultsController
{
    private function event(int $id)
    {
        $event=DB::table('competitions')->where('event_id',$id)->whereRaw('LOWER(TRIM(event_category)) = ?', ['sports'])->lockForUpdate()->first();
        abort_unless($event,404);
        if (!Schema::hasTable('sports_result_configs') || !Schema::hasTable('sports_placement_matches')) throw ValidationException::withMessages(['event'=>'Sports result storage is unavailable. Apply the migration first.']);
        return $event;
    }
    private function editable(int $id): void
    {
        if (DB::table('sports_result_configs')->where('event_id',$id)->whereNotNull('confirmed_at')->exists()) throw ValidationException::withMessages(['event'=>'Results are already confirmed and locked.']);
    }
    public function show(int $event)
    {
        $pageant=$this->event($event); $config=DB::table('sports_result_configs')->where('event_id',$event)->first();
        $matches=DB::table('sports_matches as m')->join('competition_entries as a','a.entry_id','=','m.entry_a_id')->join('competition_entries as b','b.entry_id','=','m.entry_b_id')->where('m.event_id',$event)->select('m.*','a.entry_code as code_a','b.entry_code as code_b')->get();
        $placements=DB::table('sports_placement_matches')->where('event_id',$event)->get()->keyBy('match_id');
        $names=DB::table('competition_entries as e')->leftJoin('competition_participants as p','p.participant_id','=','e.participant_id')->leftJoin('competition_teams as t','t.team_id','=','e.team_id')->where('e.event_id',$event)->select('e.entry_id','p.first_name','p.last_name','t.team_name')->get()->keyBy('entry_id');
        $review=null;$reviewError=null;
        if ($config && !$config->confirmed_at) { try { $review=SportsResults::calculate($event); } catch (ValidationException $e) { $reviewError=collect($e->errors())->flatten()->first(); } }
        return response()->view('admin.sports-results-setup',compact('pageant','config','matches','placements','review','reviewError','names'))->header('Cache-Control','no-store, private');
    }
    public function configure(Request $request,int $event)
    {
        $data=$request->validate(['format'=>'required|in:round_robin,knockout','tiebreakers'=>'required|in:none,difference,scored,difference_scored,scored_difference','tie_policy'=>'required|in:shared,manual']);
        DB::transaction(function() use($event,$data) { $this->event($event);$this->editable($event);DB::table('sports_result_configs')->updateOrInsert(['event_id'=>$event],$data); if ($data['format']!=='knockout') DB::table('sports_placement_matches')->where('event_id',$event)->delete(); });
        return back()->with('success','Sports result settings saved.');
    }
    public function placement(Request $request,int $event)
    {
        $data=$request->validate(['match_id'=>'required|integer|min:1','winner_rank'=>'required|integer|min:1|max:100000','loser_rank'=>'required|integer|min:1|max:100000|gt:winner_rank']);
        DB::transaction(function() use($event,$data) { $this->event($event);$this->editable($event);$config=DB::table('sports_result_configs')->where('event_id',$event)->first();if (!$config || $config->format!=='knockout') throw ValidationException::withMessages(['event'=>'Configure knockout format first.']);if (!DB::table('sports_matches')->where('event_id',$event)->where('match_id',$data['match_id'])->where('status','completed')->exists()) throw ValidationException::withMessages(['match_id'=>'Choose a completed match from this event.']); DB::table('sports_placement_matches')->updateOrInsert(['match_id'=>$data['match_id']],['event_id'=>$event,'winner_rank'=>$data['winner_rank'],'loser_rank'=>$data['loser_rank']]); });
        return back()->with('success','Placement match saved.');
    }
    public function removePlacement(int $event,int $match)
    {
        DB::transaction(function() use($event,$match) {$this->event($event);$this->editable($event);DB::table('sports_placement_matches')->where('event_id',$event)->where('match_id',$match)->delete();});
        return back()->with('success','Placement assignment removed.');
    }
    public function confirm(Request $request,int $event)
    {
        $input=$request->validate(['ranks'=>'nullable|array','ranks.*'=>'nullable|integer|min:1']);
        DB::transaction(function() use($request,$event,$input) {
            $this->event($event);$this->editable($event);
            $rows=SportsResults::calculate($event,$input['ranks'] ?? [],true)['rows'];
            $ids=array_map(fn($r)=>$r['entry']->entry_id,$rows);
            if (DB::table('competition_results')->whereIn('entry_id',DB::table('competition_entries')->where('event_id',$event)->select('entry_id'))->exists()) throw ValidationException::withMessages(['event'=>'Existing results require review; automatic confirmation will not overwrite them.']);
            $rules=DB::table('competition_point_rules')->where('event_id',$event)->get()->keyBy('rank_position');
            foreach($rows as $row) if ($row['rank']!==null && !$rules->has($row['rank'])) throw ValidationException::withMessages(['event'=>'Add a point rule for every awarded rank before confirming.']);
            foreach($rows as $row) {
                if ($row['rank']===null) continue;
                $entry=$row['entry']; $id=DB::table('competition_results')->insertGetId(['entry_id'=>$entry->entry_id,'total_score'=>$row['wins'],'rank_position'=>$row['rank'],'result_status'=>'Finalized','record_uuid'=>(string)Str::uuid(),'calculated_at'=>now(),'finalized_at'=>now()]);
                DB::table('competition_point_awards')->insert(['result_id'=>$id,'participant_id'=>$entry->participant_id,'team_id'=>$entry->team_id,'points_awarded'=>$rules->get($row['rank'])->points_value,'approved_by'=>$request->session()->get('admin_id'),'record_uuid'=>(string)Str::uuid(),'awarded_at'=>now()]);
            }
            DB::table('sports_result_configs')->where('event_id',$event)->update(['confirmed_by'=>$request->session()->get('admin_id'),'confirmed_at'=>now()]);
        });
        return back()->with('success','Sports results confirmed and placement points awarded.');
    }
}