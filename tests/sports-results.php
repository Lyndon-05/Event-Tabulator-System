<?php
/** Isolated SQLite integration checks. */
require __DIR__.'/manual-results.php';
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

Schema::create('users',fn(Blueprint $t)=>$t->increments('user_id'));
Schema::create('sports_matches',function(Blueprint $t){$t->bigIncrements('match_id');$t->integer('event_id');$t->integer('entry_a_id');$t->integer('entry_b_id');$t->string('sport');$t->string('sport_label')->nullable();$t->integer('score_a')->nullable();$t->integer('score_b')->nullable();$t->string('status');});
(require dirname(__DIR__).'/database/migrations/2026_11_22_000001_create_sports_result_configuration.php')->up();
DB::table('users')->insert(['user_id'=>99]);
DB::table('competition_point_awards')->delete();DB::table('competition_results')->delete();DB::table('competition_point_rules')->delete();DB::table('competition_entries')->delete();
foreach([1,2,3] as $id) DB::table('competition_entries')->insert(['entry_id'=>$id,'event_id'=>1,'participant_id'=>$id,'team_id'=>null,'status'=>'Registered','entry_code'=>'E'.$id]);
foreach([[1,2,10,4],[2,3,9,3],[3,1,8,2]] as $i=>$m) DB::table('sports_matches')->insert(['match_id'=>$i+1,'event_id'=>1,'entry_a_id'=>$m[0],'entry_b_id'=>$m[1],'sport'=>'basketball','score_a'=>$m[2],'score_b'=>$m[3],'status'=>'completed']);
DB::table('sports_result_configs')->insert(['event_id'=>1,'format'=>'round_robin','tiebreakers'=>'none','tie_policy'=>'shared']);
DB::table('competition_point_rules')->insert(['event_id'=>1,'rank_position'=>1,'points_value'=>10]);
$rows=App\Support\SportsResults::calculate(1)['rows'];ck(count($rows)===3 && $rows[0]['rank']===1 && $rows[2]['rank']===1,'round robin shared rank');
$controller=new App\Http\Controllers\SportsResultsController();$controller->confirm(reqResult([]),1);
ck(DB::table('competition_results')->count()===3 && (float)DB::table('competition_point_awards')->sum('points_awarded')===30.0,'confirmation awards shared placement points');
denied(fn()=>$controller->confirm(reqResult([]),1),'repeat confirmation rejected');
DB::table('competition_point_awards')->delete();DB::table('competition_results')->delete();DB::table('sports_result_configs')->update(['confirmed_at'=>null,'confirmed_by'=>null,'tie_policy'=>'manual']);
denied(fn()=>$controller->confirm(reqResult([]),1),'manual tie requires ranks');
DB::table('competition_point_rules')->insert([['event_id'=>1,'rank_position'=>2,'points_value'=>5],['event_id'=>1,'rank_position'=>3,'points_value'=>2]]);
$controller->confirm(reqResult(['ranks'=>[1=>2,2=>1,3=>3]]),1);
ck((int)DB::table('competition_results')->where('entry_id',2)->value('rank_position')===1 && (float)DB::table('competition_point_awards')->sum('points_awarded')===17.0,'manual resolution and rules applied');
DB::table('competition_point_awards')->delete();DB::table('competition_results')->delete();DB::table('sports_result_configs')->update(['confirmed_at'=>null,'confirmed_by'=>null,'format'=>'knockout']);
DB::table('sports_placement_matches')->insert(['event_id'=>1,'match_id'=>1,'winner_rank'=>1,'loser_rank'=>2]);
$controller->confirm(reqResult([]),1);
ck(DB::table('competition_results')->count()===2 && !DB::table('competition_results')->where('entry_id',3)->exists(),'knockout leaves unassigned entry unranked');
DB::table('competition_point_awards')->delete();DB::table('competition_results')->delete();DB::table('sports_placement_matches')->delete();DB::table('sports_result_configs')->update(['confirmed_at'=>null,'confirmed_by'=>null,'format'=>'round_robin','tie_policy'=>'shared','tiebreakers'=>'difference']);
DB::table('sports_matches')->where('match_id',3)->delete();
denied(fn()=>App\Support\SportsResults::calculate(1),'incomplete round robin rejected');
DB::table('sports_matches')->insert(['match_id'=>3,'event_id'=>1,'entry_a_id'=>3,'entry_b_id'=>1,'sport'=>'basketball','score_a'=>8,'score_b'=>2,'status'=>'completed']);
DB::table('sports_matches')->where('match_id',1)->update(['score_a'=>null]);denied(fn()=>App\Support\SportsResults::calculate(1),'missing completed score rejected');DB::table('sports_matches')->where('match_id',1)->update(['score_a'=>10]);
DB::table('sports_matches')->where('match_id',1)->update(['score_a'=>4]);denied(fn()=>App\Support\SportsResults::calculate(1),'tied match rejected');DB::table('sports_matches')->where('match_id',1)->update(['score_a'=>10]);
DB::table('competition_point_rules')->where('rank_position',3)->delete();DB::table('sports_result_configs')->update(['tie_policy'=>'manual','tiebreakers'=>'none']);
denied(fn()=>$controller->confirm(reqResult(['ranks'=>[1=>2,2=>1,3=>3]]),1),'missing point rule blocks confirmation');ck(DB::table('competition_results')->count()===0 && DB::table('competition_point_awards')->count()===0,'missing rule leaves no partial results');
(require dirname(__DIR__).'/database/migrations/2026_11_18_000004_create_competition_volleyball_sets.php')->up();
DB::table('sports_result_configs')->update(['format'=>'knockout']);DB::table('sports_placement_matches')->insert(['event_id'=>1,'match_id'=>1,'winner_rank'=>1,'loser_rank'=>2]);DB::table('sports_matches')->where('match_id',1)->update(['sport'=>'volleyball','score_a'=>10,'score_b'=>25]);DB::table('sports_matches')->whereIn('match_id',[2,3])->delete();
foreach([[25,20],[25,19],[10,25]] as $i=>$set) DB::table('competition_volleyball_sets')->insert(['match_id'=>1,'set_number'=>$i+1,'score_a'=>$set[0],'score_b'=>$set[1]]);
$volley=App\Support\SportsResults::calculate(1)['rows'];ck((int)$volley[0]['entry']->entry_id===1 && $volley[0]['rank']===1,'volleyball winner uses sets won not last set');
// Verify the actual administrator pages with team results in separate events.
DB::table('sports_placement_matches')->delete();DB::table('sports_matches')->delete();DB::table('competition_point_awards')->delete();DB::table('competition_results')->delete();DB::table('competition_entries')->delete();DB::table('sports_result_configs')->delete();DB::table('competition_point_rules')->delete();
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Basketball']);
DB::table('competitions')->insert(['event_id'=>3,'event_name'=>'Volleyball','event_category'=>'Sports']);
DB::table('competition_teams')->insert([['team_id'=>10,'team_name'=>'Phoenix'],['team_id'=>11,'team_name'=>'Eagles'],['team_id'=>12,'team_name'=>'Tigers']]);
foreach ([[10,1],[11,1],[12,3]] as [$id,$event]) DB::table('competition_entries')->insert(['entry_id'=>$id,'event_id'=>$event,'team_id'=>$id,'participant_id'=>null,'status'=>'Registered','entry_code'=>'T'.$id]);
foreach ([10,11,12] as $id) { DB::table('competition_results')->insert(['result_id'=>$id,'entry_id'=>$id,'total_score'=>2,'rank_position'=>1,'result_status'=>'Finalized','record_uuid'=>'result-'.$id]); DB::table('competition_point_awards')->insert(['result_id'=>$id,'team_id'=>$id,'participant_id'=>null,'points_awarded'=>$id===10?50:40,'approved_by'=>99,'record_uuid'=>'award-'.$id]); }
DB::table('competition_point_rules')->insert([['event_id'=>1,'rank_position'=>1,'points_value'=>40],['event_id'=>3,'rank_position'=>1,'points_value'=>40]]);
$admin=new App\Http\Controllers\AdminController();
view()->share('adminUser',(object)['full_name'=>'Test administrator']);view()->share('errors',new Illuminate\Support\ViewErrorBag());
$html=$admin->index('rankings')->render();
ck(str_contains($html,'Basketball rankings') && str_contains($html,'Volleyball rankings') && str_contains($html,'Phoenix') && str_contains($html,'Eagles') && str_contains($html,'Tigers'),'rankings render teams grouped by event');
$data=$admin->index('rankings')->getData();ck($data['results']->where('event_id',1)->where('rank_position',1)->count()===2,'same-event tied teams retain shared place');
$html=$admin->index('points')->render();ck(str_contains($html,'Check points: the rule for this place is 40') && str_contains($html,'FINISHING PLACE'),'points page identifies a different saved award and labels rules');
$standings=$admin->index('teams')->getData()['standings'];ck((float)$standings->firstWhere('team_name','Phoenix')->points===50.0 && (float)$standings->firstWhere('team_name','Eagles')->points===40.0,'team standings use saved team awards');
echo "PASS automatic sports result workflow\n";