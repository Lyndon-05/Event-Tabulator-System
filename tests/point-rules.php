<?php
/** Isolated point rule tests. */
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
require dirname(__DIR__).'/vendor/autoload.php';
$app=require dirname(__DIR__).'/bootstrap/app.php'; $kernel=$app->make(Illuminate\Contracts\Http\Kernel::class); $kernel->bootstrap();
app()->instance('request', Request::create('http://localhost/'));
config(['database.default'=>'rule_test','database.connections.rule_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>''],'session.driver'=>'array']); DB::purge('rule_test');
Schema::create('competitions',function(Blueprint $t){$t->increments('event_id');$t->string('event_name');$t->string('event_category');});
Schema::create('competition_point_rules',function(Blueprint $t){$t->increments('point_rule_id');$t->integer('event_id');$t->integer('rank_position');$t->decimal('points_value',8,2);$t->string('record_uuid')->unique();$t->timestamp('created_at')->nullable();$t->unique(['event_id','rank_position']);});
DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'Test','event_category'=>'Sports'],['event_id'=>2,'event_name'=>'Pageant','event_category'=>'Pageant']]);
$session=app('session.store');$session->start();
function reqRule(array $v): Request {$r=Request::create('/','POST',$v);$r->setLaravelSession(app('session.store'));return $r;}
function ruleCheck($v,$label){if(!$v)throw new RuntimeException($label);echo "PASS $label\n";}
$c=new App\Http\Controllers\PointRuleController();
try{$c->store(reqRule(['event_id'=>2,'rank_position'=>1,'points_value'=>5]));throw new RuntimeException('Pageant rule accepted');}catch(ValidationException $e){ruleCheck(DB::table('competition_point_rules')->count()===0,'pageant point rule rejected');}
$c->store(reqRule(['event_id'=>1,'rank_position'=>1,'points_value'=>'12.50']));
ruleCheck(DB::table('competition_point_rules')->count()===1 && (float) DB::table('competition_point_rules')->value('points_value')===12.5,'rule saved');
foreach ([['event_id'=>1,'rank_position'=>1,'points_value'=>1],['event_id'=>999,'rank_position'=>2,'points_value'=>1],['event_id'=>1,'rank_position'=>2,'points_value'=>-1],['event_id'=>1,'rank_position'=>2,'points_value'=>'1.234']] as $values){try{$c->store(reqRule($values));throw new RuntimeException('invalid accepted');}catch(ValidationException $e){ruleCheck(DB::table('competition_point_rules')->count()===1,'invalid rule rejected');}}
$r=Request::create('/admin/point-rules','POST',['event_id'=>1,'rank_position'=>2,'points_value'=>1],[],[],['HTTP_ACCEPT'=>'application/json']);$response=$kernel->handle($r);ruleCheck($response->getStatusCode()!==200 && DB::table('competition_point_rules')->count()===1,'anonymous write denied');
