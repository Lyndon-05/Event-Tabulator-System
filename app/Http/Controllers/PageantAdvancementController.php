<?php

namespace App\Http\Controllers;

use App\Support\PageantNames;
use App\Support\PageantTopSix;
use App\Support\PageantWeightedTotals;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
use InvalidArgumentException;

class PageantAdvancementController
{
    public function reportPreview(int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant' && PageantNames::is($pageant->event_name, 'mr-ms-adfc'), 404);
        $groups = ['Mr'=>[], 'Ms'=>[]];
        foreach ($groups as &$group) {
            for ($i = 1; $i <= 6; $i++) $group[] = ['name'=>"Sample candidate $i", 'number'=>7-$i, 'entry_code'=>'', 'selection_type'=>$i === 6 ? 'peoples_choice' : 'score', 'rank'=>$i === 6 ? null : $i];
        }
        unset($group);
        $isPreview = true;
        return response()->view('admin.pageant-top-six-report', compact('pageant', 'groups', 'isPreview'))->header('Cache-Control', 'no-store, private');
    }

    public function report(int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant' && PageantNames::is($pageant->event_name, 'mr-ms-adfc'), 404);
        foreach (['competition_pageant_advancements', 'competition_pageant_advancement_entries', 'competition_pageant_divisions'] as $table) {
            if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['event'=>'Top 6 storage is unavailable. Contact the administrator.']);
        }
        $advancement = DB::table('competition_pageant_advancements')->where('event_id', $event)->first();
        if (!$advancement) throw ValidationException::withMessages(['event'=>'Confirm the Top 6 before printing the announcement sheets.']);
        $final = DB::table('competition_pageant_categories')->where('event_id', $event)->where('id', $advancement->final_category_id)->first();
        if (!$final || !\App\Support\PageantAdvancement::finalCategory($final)) throw ValidationException::withMessages(['event'=>'Top 6 records need administrator review.']);
        $ids = \App\Support\PageantAdvancement::entries($final);
        $entries = DB::table('competition_pageant_advancement_entries as a')
            ->join('competition_entries as e', 'e.entry_id', '=', 'a.entry_id')
            ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->where('a.event_id', $event)->where('e.event_id', $event)->whereIn('a.entry_id', $ids)
            ->select('a.division', 'a.selection_type', 'a.preliminary_score', 'e.entry_id', 'e.entry_code', 'p.first_name', 'p.last_name')->get();
        if ($entries->count() !== 12) throw ValidationException::withMessages(['event'=>'Top 6 candidate records are incomplete. Contact the administrator.']);
        $profiles = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles')
            ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event)->whereIn('entry_id', $ids)->get()->keyBy('entry_id') : collect();
        $groups = ['Mr'=>[], 'Ms'=>[]];
        foreach ($entries as $entry) {
            $profile = $profiles->get($entry->entry_id);
            $name = trim((string) ($profile->display_name ?? '')) ?: trim(($entry->first_name ?? '').' '.($entry->last_name ?? ''));
            if ($name === '') throw ValidationException::withMessages(['event'=>'A finalist name is missing. Review candidate records before printing.']);
            $groups[$entry->division][] = ['id'=>(int)$entry->entry_id, 'name'=>$name, 'number'=>$profile->production_number ?? null, 'entry_code'=>$entry->entry_code, 'selection_type'=>$entry->selection_type, 'score'=>(float)$entry->preliminary_score];
        }
        foreach ($groups as &$group) {
            $scored = array_values(array_filter($group, fn ($row) => $row['selection_type'] === 'score'));
            $choice = array_values(array_filter($group, fn ($row) => $row['selection_type'] === 'peoples_choice'));
            if (count($scored) !== 5 || count($choice) !== 1) throw ValidationException::withMessages(['event'=>'Top 6 selection records need administrator review.']);
            $ranking = \App\Support\PageantRanking::rank(array_map(fn ($row) => ['id'=>$row['id'], 'score'=>$row['score'], 'tie_breaks'=>[]], $scored), 4);
            $byId = collect($scored)->keyBy('id');
            $group = array_map(function ($ranked) use ($byId) { $row = $byId->get($ranked['id']); $row['rank'] = $ranked['rank']; return $row; }, $ranking['rows']);
            $choice[0]['rank'] = null;
            $group[] = $choice[0];
        }
        unset($group);
        return response()->view('admin.pageant-top-six-report', compact('pageant', 'advancement', 'groups'))->header('Cache-Control', 'no-store, private');
    }

    private function preview(int $event): array
    {
        $pageant = DB::table('competitions')->where('event_id',$event)->first();
        abort_unless($pageant && strtolower(trim((string)$pageant->event_category)) === 'pageant' && PageantNames::is($pageant->event_name,'mr-ms-adfc'),404);
        $categories = DB::table('competition_pageant_categories')->where('event_id',$event)->orderBy('category_order')->get();
        $finals = $categories->filter(fn ($category) => \App\Support\PageantAdvancement::finalCategory($category));
        if ($finals->count() !== 1 || (int)$categories->last()->id !== (int)$finals->first()->id || $finals->first()->closed_at) throw ValidationException::withMessages(['event'=>'Exactly one open Final Q&A must be the last category.']);
        $final = $finals->first();
        if (DB::table('competition_results as r')->join('competition_entries as e','e.entry_id','=','r.entry_id')->where('e.event_id',$event)->exists()) throw ValidationException::withMessages(['event'=>'Existing result records require review before advancement.']);
        if (DB::table('competition_pageant_category_scores')->where('category_id',$final->id)->exists()) throw ValidationException::withMessages(['event'=>'Final Q&A already has scores. Review existing data before selecting Top 6.']);
        $rows = PageantWeightedTotals::calculate($event, (int)$final->category_order);
        $registered = DB::table('competition_entries as e')->join('competition_participants as p','p.participant_id','=','e.participant_id')->where('e.event_id',$event)->where('e.status','Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->pluck('e.entry_id')->map(fn ($id)=>(int)$id)->sort()->values()->all();
        $snapshotIds = array_map(fn ($row)=>(int)$row['entry']->entry_id,$rows); sort($snapshotIds);
        if ($registered !== $snapshotIds) throw ValidationException::withMessages(['event'=>'The current candidate roster differs from the preliminary scoring roster. Review it before advancement.']);
        $rosterJudges = null;
        foreach ($categories->where('category_order','<',$final->category_order) as $category) {
            $ids = DB::table('competition_pageant_category_roster_judges')->where('category_id',$category->id)->pluck('judge_id')->map(fn ($id)=>(int)$id)->sort()->values()->all();
            if ($rosterJudges !== null && $rosterJudges !== $ids) throw ValidationException::withMessages(['event'=>'Judge rosters differ between preliminary categories. Review before advancement.']);
            $rosterJudges = $ids;
        }
        $currentJudges = DB::table('competition_pageant_panel_judges')->where('event_id',$event)->whereNull('deleted_at')->pluck('id')->map(fn ($id)=>(int)$id)->sort()->values()->all();
        if ($currentJudges !== $rosterJudges) throw ValidationException::withMessages(['event'=>'The current judge panel differs from the preliminary panel. Review before advancement.']);
        $divisions = DB::table('competition_pageant_divisions')->whereIn('entry_id', array_map(fn ($r)=>$r['entry']->entry_id,$rows))->get()->keyBy('entry_id');
        $groups = ['Mr'=>[], 'Ms'=>[]];
        foreach ($rows as $row) {
            $division = $divisions->get($row['entry']->entry_id)->division ?? null;
            if (!isset($groups[$division])) throw ValidationException::withMessages(['event'=>'Assign every candidate to Mr. or Ms. before advancement.']);
            $groups[$division][] = $row;
        }
        foreach ($groups as $division=>$group) if (count($group)<6) throw ValidationException::withMessages(['event'=>"At least six candidates are required in the $division division."]);
        return compact('pageant','final','groups');
    }

    public function show(int $event)
    {
        foreach (['competition_pageant_advancements','competition_pageant_advancement_entries'] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['event'=>'Top 6 storage is unavailable. Contact the administrator.']);
        if (DB::table('competition_pageant_advancements')->where('event_id',$event)->exists()) return redirect()->route('admin.pageant-panel.index',['pageant'=>'mr-ms-adfc','event'=>$event])->with('success','Top 6 has already been confirmed.');
        $data = $this->preview($event);
        $data['alreadyConfirmed'] = false;
        return response()->view('admin.pageant-advancement', $data)->header('Cache-Control','no-store, private');
    }

    public function store(Request $request, int $event)
    {
        foreach (['competition_pageant_advancements','competition_pageant_advancement_entries'] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['event'=>'Top 6 storage is unavailable. Contact the administrator.']);
        $data = $request->validate(['choice_mr'=>'required|integer|min:1','choice_ms'=>'required|integer|min:1']);
        DB::transaction(function () use ($request,$event,$data) {
            DB::table('competitions')->where('event_id',$event)->lockForUpdate()->first();
            if (DB::table('competition_pageant_advancements')->where('event_id',$event)->exists()) throw ValidationException::withMessages(['event'=>'Top 6 has already been confirmed.']);
            $preview = $this->preview($event);
            $selections = [];
            foreach (['Mr'=>'choice_mr','Ms'=>'choice_ms'] as $division=>$field) {
                $candidates = array_map(fn ($row)=>['id'=>(int)$row['entry']->entry_id,'score'=>(float)$row['total'],'tie_breaks'=>[]],$preview['groups'][$division]);
                try { $selections[$division] = PageantTopSix::select($candidates,(int)$data[$field]); }
                catch (InvalidArgumentException $exception) { throw ValidationException::withMessages([$field=>$exception->getMessage()]); }
            }
            DB::table('competition_pageant_advancements')->insert(['event_id'=>$event,'final_category_id'=>$preview['final']->id,'confirmed_by'=>$request->session()->get('admin_id'),'confirmed_at'=>now()]);
            foreach ($selections as $division=>$selection) foreach ($preview['groups'][$division] as $row) {
                $id=(int)$row['entry']->entry_id;
                if (in_array($id,$selection['score_based'],true) || $id===$selection['peoples_choice']) DB::table('competition_pageant_advancement_entries')->insert(['event_id'=>$event,'entry_id'=>$id,'division'=>$division,'selection_type'=>$id===$selection['peoples_choice']?'peoples_choice':'score','preliminary_score'=>round($row['total'],4)]);
            }
        });
        return redirect()->route('admin.pageant-panel.index', ['pageant'=>'mr-ms-adfc','event'=>$event])->with('success','Top 6 confirmed for both divisions. Final Q&A starts from zero.');
    }
}