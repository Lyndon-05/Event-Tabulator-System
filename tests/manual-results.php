<?php
/** In-memory tests: no shared database writes. */
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
require dirname(__DIR__).'/vendor/autoload.php';$app=require dirname(__DIR__).'/bootstrap/app.php';$kernel=$app->make(Illuminate\Contracts\Http\Kernel::class);$kernel->bootstrap();app()->instance('request',Request::create('http://localhost/'));
config(['database.default'=>'results_test','database.connections.results_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>''],'session.driver'=>'array']);DB::purge('results_test');
Schema::create('competition_entries',function(Blueprint $t){$t->increments('entry_id');$t->integer('event_id');$t->integer('participant_id')->nullable();$t->integer('team_id')->nullable();$t->string('status');});
Schema::create('competition_results',function(Blueprint $t){$t->increments('result_id');$t->integer('entry_id')->unique();$t->decimal('total_score',10,4);$t->integer('rank_position')->nullable();$t->string('result_status');$t->string('record_uuid')->unique();$t->timestamp('calculated_at')->nullable();$t->timestamp('finalized_at')->nullable();});
Schema::create('competition_point_awards',function(Blueprint $t){$t->increments('point_award_id');$t->integer('result_id')->unique();$t->integer('participant_id')->nullable();$t->integer('team_id')->nullable();$t->decimal('points_awarded',8,2);$t->integer('approved_by');$t->string('record_uuid')->unique();$t->timestamp('awarded_at')->nullable();});
DB::table('competition_entries')->insert([['entry_id'=>1,'event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered'],['entry_id'=>2,'event_id'=>1,'participant_id'=>null,'team_id'=>2,'status'=>'Registered'],['entry_id'=>3,'event_id'=>1,'participant_id'=>3,'team_id'=>null,'status'=>'Withdrawn']]);
$session=app('session.store');$session->start();$session->put('admin_id',99);
function reqResult(array $data): Request {$r=Request::create('/','POST',$data);$r->setLaravelSession(app('session.store'));return $r;}
function ck($ok,$label){if(!$ok)throw new RuntimeException($label);echo "PASS $label\n";}
function denied($call,$label){try{$call();throw new RuntimeException('accepted: '.$label);}catch(ValidationException $e){ck(true,$label);}}
$c=new App\Http\Controllers\ManualResultController();$c->store(reqResult(['entry_id'=>1,'total_score'=>'94.25','rank_position'=>1]));ck(DB::table('competition_results')->value('result_status')==='Provisional','manual provisional result');
denied(fn()=>$c->store(reqResult(['entry_id'=>1,'total_score'=>95,'rank_position'=>2])),'duplicate result denied');denied(fn()=>$c->store(reqResult(['entry_id'=>3,'total_score'=>95,'rank_position'=>2])),'withdrawn entry denied');denied(fn()=>$c->award(reqResult(['points_awarded'=>5]),1),'provisional award denied');
$c->finalize(1);ck(DB::table('competition_results')->value('result_status')==='Finalized','finalized');denied(fn()=>$c->finalize(1),'repeat finalization denied');$c->award(reqResult(['points_awarded'=>'12.50']),1);$award=DB::table('competition_point_awards')->first();ck($award->participant_id===1 && $award->team_id===null && $award->approved_by===99 && (float)$award->points_awarded===12.5,'individual award saved');denied(fn()=>$c->award(reqResult(['points_awarded'=>5]),1),'duplicate award denied');
$c->store(reqResult(['entry_id'=>2,'total_score'=>94,'rank_position'=>1]));$c->finalize(2);$c->award(reqResult(['points_awarded'=>8]),2);$award=DB::table('competition_point_awards')->where('result_id',2)->first();ck($award->team_id===2 && $award->participant_id===null,'team award and manual tied placement');
$r=Request::create('/admin/results','POST',[],[],[],['HTTP_ACCEPT'=>'application/json']);$response=$kernel->handle($r);ck($response->getStatusCode()!==200,'anonymous write denied');
