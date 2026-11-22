<?php

namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

final class SportsResults
{
    private static function fail(string $message): never { throw ValidationException::withMessages(['event'=>$message]); }

    public static function calculate(int $event, array $manualRanks = [], bool $confirm = false): array
    {
        foreach (['sports_result_configs','sports_placement_matches'] as $table) if (!Schema::hasTable($table)) self::fail('Sports results storage is unavailable. Apply the migration first.');
        $config = DB::table('sports_result_configs')->where('event_id',$event)->first();
        if (!$config) self::fail('Configure this sports event before reviewing results.');
        $entries = DB::table('competition_entries')->where('event_id',$event)->where('status','Registered')->get()->keyBy('entry_id');
        if ($entries->count()<2) self::fail('At least two registered entries are required.');
        foreach ($entries as $entry) if (($entry->participant_id === null) === ($entry->team_id === null)) self::fail('Each entry must identify exactly one team or participant.');
        $matches = DB::table('sports_matches')->where('event_id',$event)->get();
        if ($matches->isEmpty() || $matches->contains(fn ($m) => $m->status !== 'completed')) self::fail('All scheduled matches must be completed before review.');
        $rows=[]; foreach ($entries as $id=>$entry) $rows[$id]=['entry'=>$entry,'wins'=>0,'for'=>0,'against'=>0,'rank'=>null];
        $pairs=[]; $outcomes=[]; $sports=[];
        foreach ($matches as $m) {
            $a=(int)$m->entry_a_id; $b=(int)$m->entry_b_id;
            if ($a===$b || !isset($rows[$a],$rows[$b])) self::fail('A match references an invalid or unregistered entry.');
            $sports[$m->sport.'|'.($m->sport_label ?? '')]=true;
            if ($m->sport === 'volleyball') {
                if (!Schema::hasTable('competition_volleyball_sets')) self::fail('Volleyball set storage is unavailable.');
                $sets=DB::table('competition_volleyball_sets')->where('match_id',$m->match_id)->orderBy('set_number')->get();
                if ($sets->isEmpty()) self::fail('A volleyball match has no saved sets.');
                $aw=0;$bw=0;$af=0;$bf=0;$expected=1;
                foreach ($sets as $set) { if ((int)$set->set_number!==$expected++ || (int)$set->score_a===(int)$set->score_b) self::fail('Volleyball sets are incomplete or tied.'); $aw+=(int)((int)$set->score_a>(int)$set->score_b);$bw+=(int)((int)$set->score_b>(int)$set->score_a);$af+=(int)$set->score_a;$bf+=(int)$set->score_b; }
                if ($aw===$bw) self::fail('A volleyball match has tied set wins.');
                $winner=$aw>$bw?$a:$b;
            } else {
                if ($m->score_a===null || $m->score_b===null || (int)$m->score_a===(int)$m->score_b) self::fail('Each completed match needs two different final scores.');
                $af=(int)$m->score_a;$bf=(int)$m->score_b;$winner=$af>$bf?$a:$b;
            }
            $rows[$winner]['wins']++; $rows[$a]['for']+=$af; $rows[$a]['against']+=$bf; $rows[$b]['for']+=$bf; $rows[$b]['against']+=$af;
            $pairs[min($a,$b).':'.max($a,$b)]=true;
            $outcomes[$m->match_id]=['winner'=>$winner,'loser'=>$winner===$a?$b:$a];
        }
        if (count($sports)!==1) self::fail('An event must contain only one sport for automatic ranking.');
        if ($config->format==='round_robin') {
            $ids=array_keys($rows); for ($i=0;$i<count($ids);$i++) for ($j=$i+1;$j<count($ids);$j++) if (!isset($pairs[min($ids[$i],$ids[$j]).':'.max($ids[$i],$ids[$j])])) self::fail('Every registered entry must play every other entry at least once.');
            $breakers = match ($config->tiebreakers) { 'difference'=>['difference'], 'scored'=>['scored'], 'difference_scored'=>['difference','scored'], 'scored_difference'=>['scored','difference'], 'none'=>[], default=>self::fail('Invalid tiebreaker configuration.') };
            $compare=static function($a,$b) use($breakers) { $v=$b['wins']<=>$a['wins']; if ($v) return $v; foreach($breakers as $key) { $x=$key==='difference'?$a['for']-$a['against']:$a['for'];$y=$key==='difference'?$b['for']-$b['against']:$b['for'];if ($x!==$y) return $y<=>$x; } return 0; };
            $rows=array_values($rows); usort($rows,fn($a,$b)=>$compare($a,$b) ?: $a['entry']->entry_id <=> $b['entry']->entry_id);
            foreach ($rows as $i=>&$row) $row['rank']=$i>0 && $compare($rows[$i-1],$row)===0 ? $rows[$i-1]['rank'] : $i+1; unset($row);
            if ($config->tie_policy==='manual') {
                $groups=[]; foreach($rows as $i=>$row) $groups[$row['rank']][]=$i;
                foreach($groups as $rank=>$indexes) if(count($indexes)>1 && $confirm) {
                    $assigned=[]; foreach($indexes as $i) { $id=$rows[$i]['entry']->entry_id; $value=filter_var($manualRanks[$id] ?? null,FILTER_VALIDATE_INT); if ($value===false || $value<$rank || $value>=$rank+count($indexes) || in_array($value,$assigned,true)) self::fail('Enter distinct manual ranks for each tied group within its occupied places.'); $assigned[]=$value;$rows[$i]['rank']=$value; }
                }
                usort($rows,fn($a,$b)=>$a['rank']<=>$b['rank']);
            }
        } elseif ($config->format==='knockout') {
            $placements=DB::table('sports_placement_matches')->where('event_id',$event)->get();
            if ($placements->isEmpty()) self::fail('Assign at least one completed placement match.');
            $ranks=[]; foreach ($placements as $place) {
                if (!isset($outcomes[$place->match_id]) || $place->winner_rank >= $place->loser_rank) self::fail('A placement match or its ranks are invalid.');
                foreach (['winner'=>'winner_rank','loser'=>'loser_rank'] as $side=>$field) { $id=$outcomes[$place->match_id][$side];$rank=(int)$place->$field;if ($rank<1 || isset($ranks[$rank]) || $rows[$id]['rank']!==null) self::fail('Placement ranks or entries conflict.');$ranks[$rank]=true;$rows[$id]['rank']=$rank; }
            }
            $rows=array_values($rows); usort($rows,fn($a,$b)=>($a['rank'] ?? PHP_INT_MAX)<=>($b['rank'] ?? PHP_INT_MAX));
        } else self::fail('Invalid event format.');
        return ['config'=>$config,'rows'=>$rows];
    }
}