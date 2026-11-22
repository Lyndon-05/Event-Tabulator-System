<?php
/** In-memory tests: no shared database writes. */
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
require dirname(__DIR__).'/vendor/autoload.php';$app=require dirname(__DIR__).'/bootstrap/app.php';$kernel=$app->make(Illuminate\Contracts\Http\Kernel::class);$kernel->bootstrap();app()->instance('request',Request::create('http://localhost/'));
config(['database.default'=>'results_test','database.connections.results_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>''],'session.driver'=>'array']);DB::purge('results_test');
Schema::create('competitions',function(Blueprint $t){$t->increments('event_id');$t->string('event_category');$t->string('event_name');});
DB::table('competitions')->insert([['event_id'=>1,'event_category'=>'Sports','event_name'=>'Sports'],['event_id'=>2,'event_category'=>'Pageant','event_name'=>'Pageant']]);
Schema::create('competition_entries',function(Blueprint $t){$t->increments('entry_id');$t->integer('event_id');$t->integer('participant_id')->nullable();$t->integer('team_id')->nullable();$t->string('status');$t->string('entry_code')->default('test');});
Schema::create('competition_participants',function(Blueprint $t){$t->increments('participant_id');$t->string('first_name');$t->string('last_name');});
Schema::create('competition_teams',function(Blueprint $t){$t->increments('team_id');$t->string('team_name');$t->string('department')->nullable();});
Schema::create('competition_point_rules',function(Blueprint $t){$t->increments('point_rule_id');$t->integer('event_id');$t->integer('rank_position');$t->decimal('points_value');});
Schema::create('competition_results',function(Blueprint $t){$t->increments('result_id');$t->integer('entry_id')->unique();$t->decimal('total_score',10,4);$t->integer('rank_position')->nullable();$t->string('result_status');$t->string('record_uuid')->unique();$t->timestamp('calculated_at')->nullable();$t->timestamp('finalized_at')->nullable();});
Schema::create('competition_point_awards',function(Blueprint $t){$t->increments('point_award_id');$t->integer('result_id')->unique();$t->integer('participant_id')->nullable();$t->integer('team_id')->nullable();$t->decimal('points_awarded',8,2);$t->integer('approved_by');$t->string('record_uuid')->unique();$t->timestamp('awarded_at')->nullable();});
DB::table('competition_entries')->insert([['entry_id'=>1,'event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered'],['entry_id'=>2,'event_id'=>1,'participant_id'=>null,'team_id'=>2,'status'=>'Registered'],['entry_id'=>3,'event_id'=>1,'participant_id'=>3,'team_id'=>null,'status'=>'Withdrawn']]);
DB::table('competition_entries')->insert(['entry_id'=>4,'event_id'=>2,'participant_id'=>4,'team_id'=>null,'status'=>'Registered']);
$session=app('session.store');$session->start();$session->put('admin_id',99);
function reqResult(array $data): Request {$r=Request::create('/','POST',$data);$r->setLaravelSession(app('session.store'));return $r;}
function ck($ok,$label){if(!$ok)throw new RuntimeException($label);echo "PASS $label\n";}
function denied($call,$label){try{$call();throw new RuntimeException('accepted: '.$label);}catch(ValidationException $e){ck(true,$label);}}
$c=new App\Http\Controllers\ManualResultController();$c->store(reqResult(['entry_id'=>1,'total_score'=>'94.25','rank_position'=>1]));ck(DB::table('competition_results')->value('result_status')==='Provisional','manual provisional result');
denied(fn()=>$c->store(reqResult(['entry_id'=>4,'total_score'=>90,'rank_position'=>1])),'pageant result creation denied');
DB::table('competition_results')->insert(['result_id'=>9,'entry_id'=>4,'total_score'=>90,'rank_position'=>1,'result_status'=>'Provisional','record_uuid'=>'pageant-result']);
denied(fn()=>$c->finalize(9),'pageant finalization denied');
DB::table('competition_results')->where('result_id',9)->update(['result_status'=>'Finalized']);
denied(fn()=>$c->award(reqResult(['points_awarded'=>5]),9),'pageant award denied');
DB::table('competition_results')->where('result_id',9)->delete();
denied(fn()=>$c->store(reqResult(['entry_id'=>1,'total_score'=>95,'rank_position'=>2])),'duplicate result denied');denied(fn()=>$c->store(reqResult(['entry_id'=>3,'total_score'=>95,'rank_position'=>2])),'withdrawn entry denied');denied(fn()=>$c->award(reqResult(['points_awarded'=>5]),1),'provisional award denied');
$c->finalize(1);ck(DB::table('competition_results')->value('result_status')==='Finalized','finalized');denied(fn()=>$c->finalize(1),'repeat finalization denied');$c->award(reqResult(['points_awarded'=>'12.50']),1);$award=DB::table('competition_point_awards')->first();ck($award->participant_id===1 && $award->team_id===null && $award->approved_by===99 && (float)$award->points_awarded===12.5,'individual award saved');denied(fn()=>$c->award(reqResult(['points_awarded'=>5]),1),'duplicate award denied');
$c->store(reqResult(['entry_id'=>2,'total_score'=>94,'rank_position'=>1]));$teamResult=DB::table('competition_results')->where('entry_id',2)->value('result_id');$c->finalize($teamResult);$c->award(reqResult(['points_awarded'=>8]),$teamResult);$award=DB::table('competition_point_awards')->where('result_id',$teamResult)->first();ck($award->team_id===2 && $award->participant_id===null,'team award and manual tied placement');
DB::table('competition_teams')->insert(['team_id'=>2,'team_name'=>'Team']);
DB::table('competition_entries')->where('entry_id',4)->update(['participant_id'=>null,'team_id'=>2]);
DB::table('competition_results')->insert(['result_id'=>20,'entry_id'=>4,'total_score'=>90,'rank_position'=>1,'result_status'=>'Finalized','record_uuid'=>'pageant-20']);
DB::table('competition_point_awards')->insert(['result_id'=>20,'team_id'=>2,'points_awarded'=>100,'approved_by'=>99,'record_uuid'=>'pageant-award']);
DB::table('competition_point_rules')->insert([['event_id'=>1,'rank_position'=>1,'points_value'=>8],['event_id'=>2,'rank_position'=>1,'points_value'=>100]]);
$admin=new App\Http\Controllers\AdminController();
$rankings=$admin->index('rankings')->getData();$points=$admin->index('points')->getData();$teams=$admin->index('teams')->getData();
ck($rankings['results']->count()===2 && !$rankings['results']->contains('event_name','Pageant') && !$rankings['entries']->contains('event_name','Pageant'),'rankings excludes pageants');
ck($points['rules']->count()===1 && $points['awards']->count()===2 && $points['events']->count()===1 && !$points['awards']->contains('event_name','Pageant'),'points exclude pageants');
ck((float)$teams['standings']->first()->points===8.0 && $teams['standings']->first()->award_count===1,'team standings exclude pageant awards');
$r=Request::create('/admin/results','POST',[],[],[],['HTTP_ACCEPT'=>'application/json']);$response=$kernel->handle($r);ck($response->getStatusCode()!==200,'anonymous write denied');
