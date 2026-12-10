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
        $candidates = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->where('e.event_id', $event)->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')
            ->select('e.entry_id', 'e.entry_code', 'p.first_name', 'p.last_name')->orderBy('e.entry_code')->get();
        $divisions = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_divisions')
            ? DB::table('competition_pageant_divisions')->whereIn('entry_id', $candidates->pluck('entry_id'))->get()->keyBy('entry_id') : collect();
        $profiles = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles')
            ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event)->whereIn('entry_id', $candidates->pluck('entry_id'))->get()->keyBy('entry_id') : collect();
        $groups = ['Mr'=>[], 'Ms'=>[], 'Unassigned'=>[]];
        foreach ($candidates as $candidate) {
            $division = $divisions->get($candidate->entry_id)->division ?? 'Unassigned';
            if (!isset($groups[$division])) $division = 'Unassigned';
            $profile = $profiles->get($candidate->entry_id);
            $groups[$division][] = ['name'=>trim((string) ($profile->display_name ?? '')) ?: (trim(($candidate->first_name ?? '').' '.($candidate->last_name ?? '')) ?: 'Participant unavailable'), 'number'=>$profile->production_number ?? null, 'entry_code'=>$candidate->entry_code];
        }
        if (!$groups['Unassigned']) unset($groups['Unassigned']);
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
        if ($entries->count() !== count($ids)) throw ValidationException::withMessages(['event'=>'Top 6 candidate records are incomplete. Contact the administrator.']);
        $profiles = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles')
            ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event)->whereIn('entry_id', $ids)->get()->keyBy('entry_id') : collect();
        $groups = ['Mr'=>[], 'Ms'=>[]];
        foreach ($entries as $entry) {
            $profile = $profiles->get($entry->entry_id);
            $name = trim((string) ($profile->display_name ?? '')) ?: trim(($entry->first_name ?? '').' '.($entry->last_name ?? ''));
            if ($name === '') throw ValidationException::withMessages(['event'=>'A finalist name is missing. Review candidate records before printing.']);
            $groups[$entry->division][] = ['id'=>(int)$entry->entry_id, 'name'=>$name, 'number'=>$profile->production_number ?? null, 'entry_code'=>$entry->entry_code, 'selection_type'=>$entry->selection_type, 'score'=>(float)$entry->preliminary_score];
        }
        $savedOrder = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_top_six_order') ? DB::table('competition_pageant_top_six_order')->where('event_id', $event)->pluck('position', 'entry_id')->all() : [];
        foreach ($groups as &$group) {
            $scored = array_values(array_filter($group, fn ($row) => $row['selection_type'] === 'score'));
            $choice = array_values(array_filter($group, fn ($row) => $row['selection_type'] === 'peoples_choice'));
            if ($savedOrder) {
                foreach ($scored as $row) if (!isset($savedOrder[$row['id']])) throw ValidationException::withMessages(['event'=>'Saved Top 6 ordering is incomplete.']);
                usort($scored, fn ($a, $b) => $savedOrder[$a['id']] <=> $savedOrder[$b['id']]);
                $group = array_map(function ($row) use ($savedOrder) { $row['rank'] = $savedOrder[$row['id']]; return $row; }, $scored);
            } else {
                $ranking = \App\Support\PageantRanking::rank(array_map(fn ($row) => ['id'=>$row['id'], 'score'=>$row['score'], 'tie_breaks'=>[]], $scored), 4);
                $byId = collect($scored)->keyBy('id');
                $group = array_map(function ($ranked) use ($byId) { $row = $byId->get($ranked['id']); $row['rank'] = $ranked['rank']; return $row; }, $ranking['rows']);
            }
            if ($choice) { $choice[0]['rank'] = null; $group[] = $choice[0]; }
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
        $divisions = DB::table('competition_pageant_divisions')->whereIn('entry_id', array_map(fn ($r)=>$r['entry']->entry_id,$rows))->get()->keyBy('entry_id');
        $groups = ['Mr'=>[], 'Ms'=>[]];
        foreach ($rows as $row) {
            $division = $divisions->get($row['entry']->entry_id)->division ?? null;
            if (!isset($groups[$division])) throw ValidationException::withMessages(['event'=>'Assign every candidate to Mr. or Ms. before advancement.']);
            $groups[$division][] = $row;
        }
        foreach ($groups as $division=>$group) if (!$group) throw ValidationException::withMessages(['event'=>"At least one candidate is required in the $division division."]);
        $profiles = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles')
            ? DB::table('competition_pageant_candidate_profiles')->where('event_id', $event)->whereIn('entry_id', $snapshotIds)->get()->keyBy('entry_id') : collect();
        foreach ($groups as &$group) {
            $labels = [];
            foreach ($group as &$row) {
                $profile = $profiles->get($row['entry']->entry_id);
                $number = trim((string) ($profile->production_number ?? ''));
                $entryCode = trim((string) $row['entry']->entry_code);
                $label = $number !== '' ? 'Production '.$number : 'Entry '.$entryCode;
                $key = mb_strtolower($label);
                if (($number === '' && $entryCode === '') || str_contains($label, ',') || isset($labels[$key])) throw ValidationException::withMessages(['event'=>'Candidate production numbers or fallback entry numbers are missing, duplicated, or contain commas. Review candidate records before advancement.']);
                $labels[$key] = true;
                $row['number_label'] = $label;
            }
            unset($row);
        }
        unset($group);
        $method = \App\Support\PageantAdvancementSettings::method($event);
        $portions = [];
        if ($method === 'ranking') foreach ($categories->where('category_order', '<', $final->category_order) as $category) {
            $summary = \App\Support\PageantCategorySummary::calculate($category->id);
            if (!$summary['snapshotAvailable']) throw ValidationException::withMessages(['event'=>'Every portion must have a saved roster snapshot.']);
            $portions[$category->id] = ['category'=>$category, 'groups'=>['Mr'=>[], 'Ms'=>[]]];
            foreach ($summary['rows'] as $row) {
                $division = $divisions->get($row['entry']->entry_id)->division ?? null;
                if (!isset($portions[$category->id]['groups'][$division])) throw ValidationException::withMessages(['event'=>'Portion roster divisions need review.']);
                $portions[$category->id]['groups'][$division][] = ['id'=>(int)$row['entry']->entry_id, 'score'=>(float)$row['average']];
            }
        }
        foreach ($groups as $division => &$group) {
            if ($method === 'ranking' && $portions) {
                $orders = [];
                foreach ($portions as $portion) {
                    $scores = $portion['groups'][$division];
                    usort($scores, fn ($a, $b) => (round($b['score'], 4) <=> round($a['score'], 4)) ?: ($a['id'] <=> $b['id']));
                    $orders[] = array_column($scores, 'id');
                }
                try {
                    $ranking = \App\Support\PageantPortionRanking::calculate($orders);
                } catch (InvalidArgumentException $exception) {
                    throw ValidationException::withMessages(['event'=>$exception->getMessage()]);
                }
                $positions = array_flip(array_column($ranking['rows'], 'id'));
                foreach ($group as $row) if (!isset($positions[(int) $row['entry']->entry_id])) throw ValidationException::withMessages(['event'=>'Portion rosters differ from the preliminary roster.']);
                if (count($positions) !== count($group)) throw ValidationException::withMessages(['event'=>'Portion rosters differ from the preliminary roster.']);
                usort($group, fn ($a, $b) => $positions[(int) $a['entry']->entry_id] <=> $positions[(int) $b['entry']->entry_id]);
            } else {
                usort($group, fn ($a, $b) => (round($b['total'], 4) <=> round($a['total'], 4)) ?: ($a['entry']->entry_id <=> $b['entry']->entry_id));
            }
        }
        unset($group);
        return compact('pageant','final','groups','method','portions');
    }

    public function show(int $event)
    {
        foreach (['competition_pageant_advancements','competition_pageant_advancement_entries'] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['event'=>'Top 6 storage is unavailable. Contact the administrator.']);
        if (DB::table('competition_pageant_advancements')->where('event_id',$event)->exists()) {
            $report = $this->report($event)->getOriginalContent()->getData();
            return response()->view('admin.pageant-advancement', ['pageant'=>$report['pageant'], 'groups'=>$report['groups'], 'advancement'=>$report['advancement'], 'alreadyConfirmed'=>true])->header('Cache-Control','no-store, private');
        }
        $data = $this->preview($event);
        $data['alreadyConfirmed'] = false;
        return response()->view('admin.pageant-advancement', $data)->header('Cache-Control','no-store, private');
    }

    public function store(Request $request, int $event)
    {
        foreach (['competition_pageant_advancements','competition_pageant_advancement_entries'] as $table) if (!\Illuminate\Support\Facades\Schema::hasTable($table)) throw ValidationException::withMessages(['event'=>'Top 6 storage is unavailable. Contact the administrator.']);
        $data = $request->validate(['choice_mr'=>'nullable|integer|min:1','choice_ms'=>'nullable|integer|min:1', 'orders'=>'nullable|array', 'display_orders'=>'nullable|array', 'display_orders.*'=>'array', 'display_orders.*.*'=>'nullable|string|max:10000', 'reasons'=>'nullable|array', 'orders.*'=>'array', 'reasons.*'=>'array', 'orders.*.*'=>'nullable|string|max:10000', 'reasons.*.*'=>'nullable|string|max:1000']);
        DB::transaction(function () use ($request,$event,$data) {
            DB::table('competitions')->where('event_id',$event)->lockForUpdate()->first();
            if (DB::table('competition_pageant_advancements')->where('event_id',$event)->exists()) throw ValidationException::withMessages(['event'=>'Top 6 has already been confirmed.']);
            $preview = $this->preview($event);
            $selections = []; $decisions = [];
            foreach (['Mr'=>'choice_mr','Ms'=>'choice_ms'] as $division=>$field) {
                $candidates = array_map(fn ($row)=>['id'=>(int)$row['entry']->entry_id,'score'=>(float)$row['total'],'tie_breaks'=>[]],$preview['groups'][$division]);
                try {
                    $choice = isset($data[$field]) ? (int)$data[$field] : null;
                    if (!\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_top_six_order')) {
                        if ($preview['method'] !== 'percentage') throw new InvalidArgumentException('Top 6 ranking storage is unavailable.');
                        $selections[$division] = PageantTopSix::select($candidates, $choice);
                        continue;
                    }
                    if (!\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_top_six_tie_decisions')) throw new InvalidArgumentException('Top 6 tie decision storage is unavailable.');
                    $parse = static function ($value) {
                        if (!is_string($value) || !preg_match('/^\s*\d+(\s*,\s*\d+)*\s*$/', $value)) throw new InvalidArgumentException('Enter all candidate IDs in order, separated by commas.');
                        return array_map('intval', explode(',', $value));
                    };
                    $orders = $data['orders'][$division] ?? []; $reasons = $data['reasons'][$division] ?? [];
                    if (isset($data['display_orders'][$division])) {
                        $labels = [];
                        foreach ($preview['groups'][$division] as $row) $labels[mb_strtolower($row['number_label'])] = (int) $row['entry']->entry_id;
                        foreach ($data['display_orders'][$division] as $key => $value) {
                            $ids = [];
                            foreach (explode(',', (string) $value) as $label) {
                                $label = mb_strtolower(trim($label));
                                if (!isset($labels[$label])) throw new InvalidArgumentException('Enter the displayed production or entry labels, separated by commas.');
                                $ids[] = $labels[$label];
                            }
                            $orders[$key] = implode(',', $ids);
                        }
                    }
                    $overall = $parse($orders['overall'] ?? '');
                    if ($preview['method'] === 'ranking') {
                        $portionOrders = [];
                        foreach ($preview['portions'] as $categoryId=>$portion) {
                            $scores = $portion['groups'][$division];
                            $order = $parse($orders[$categoryId] ?? '');
                            $reason = $reasons[$categoryId] ?? '';
                            $portionOrders[] = \App\Support\PageantPortionRanking::resolvePortion($scores, $order, $reason);
                            if (trim($reason) !== '') $decisions[] = ['division'=>$division,'category_id'=>$categoryId,'ordered_entry_ids'=>json_encode($order),'reason'=>$reason];
                        }
                        $ranking = \App\Support\PageantPortionRanking::calculate($portionOrders);
                        \App\Support\PageantPortionRanking::resolveOverall($ranking, $overall, $reasons['overall'] ?? '');
                    } else {
                        \App\Support\PageantPortionRanking::resolvePortion(array_map(fn ($c)=>['id'=>$c['id'],'score'=>$c['score']], $candidates), $overall, $reasons['overall'] ?? '');
                    }
                    if (trim($reasons['overall'] ?? '') !== '') $decisions[] = ['division'=>$division,'category_id'=>null,'ordered_entry_ids'=>json_encode($overall),'reason'=>$reasons['overall']];
                    $selections[$division] = PageantTopSix::selectOrdered($overall, $choice);
                }
                catch (InvalidArgumentException $exception) { throw ValidationException::withMessages([$field=>$exception->getMessage()]); }
            }
            $actor = $request->attributes->get('pageantManager')->user_id ?? $request->session()->get('admin_id');
            abort_unless($actor, 403);
            DB::table('competition_pageant_advancements')->insert(['event_id'=>$event,'final_category_id'=>$preview['final']->id,'confirmed_by'=>$actor,'confirmed_at'=>now()]);
            foreach ($selections as $division=>$selection) foreach ($preview['groups'][$division] as $row) {
                $id=(int)$row['entry']->entry_id;
                if (in_array($id,$selection['score_based'],true) || $id===$selection['peoples_choice']) {
                    DB::table('competition_pageant_advancement_entries')->insert(['event_id'=>$event,'entry_id'=>$id,'division'=>$division,'selection_type'=>$id===$selection['peoples_choice']?'peoples_choice':'score','preliminary_score'=>round($row['total'],4)]);
                    if (\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_top_six_order') && $id !== $selection['peoples_choice']) DB::table('competition_pageant_top_six_order')->insert(['event_id'=>$event,'entry_id'=>$id,'position'=>array_search($id,$selection['score_based'],true)+1]);
                }
            }
            foreach ($decisions as $decision) {
                if (!\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_top_six_tie_decisions')) throw ValidationException::withMessages(['event'=>'Tie decision storage is unavailable.']);
                DB::table('competition_pageant_top_six_tie_decisions')->insert($decision + ['event_id'=>$event,'decided_by'=>$actor,'decided_at'=>now()]);
            }
        });
        if (($request->attributes->get('pageantManager')->role ?? null) === 'Event Organizer') return redirect()->route('pageant.manager.top-six', $event)->with('success','Top 6 confirmed for both divisions. Final Q&A starts from zero.');
        return redirect()->route('admin.pageant-panel.index', ['pageant'=>'mr-ms-adfc','event'=>$event])->with('success','Top 6 confirmed for both divisions. Final Q&A starts from zero.');
    }
}