<?php
/** Run: php tests/public-points.php. Uses isolated in-memory SQLite only. */
declare(strict_types=1);
use Illuminate\Contracts\Http\Kernel;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$kernel = $app->make(Kernel::class); $kernel->bootstrap();
config(['database.default'=>'points_test', 'database.connections.points_test'=>['driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>''], 'session.driver'=>'array', 'app.debug'=>false]);
DB::purge('points_test');
if (DB::connection()->getDriverName() !== 'sqlite' || DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('SQLite isolation required');
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_name'); $t->string('event_category')->nullable(); $t->text('description')->nullable(); $t->date('event_date')->nullable(); $t->string('status'); $t->boolean('is_published'); });
Schema::create('competition_teams', function (Blueprint $t) { $t->increments('team_id'); $t->string('team_name'); });
Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->string('first_name'); $t->string('last_name'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('team_id')->nullable(); $t->integer('participant_id')->nullable(); $t->string('entry_code'); });
Schema::create('competition_results', function (Blueprint $t) { $t->increments('result_id'); $t->integer('entry_id'); $t->string('result_status'); $t->integer('rank_position')->nullable(); $t->decimal('total_score')->nullable(); });
Schema::create('competition_point_awards', function (Blueprint $t) { $t->increments('point_award_id'); $t->integer('result_id'); $t->integer('team_id')->nullable(); $t->integer('participant_id')->nullable(); $t->decimal('points_awarded'); $t->string('approved_by')->nullable(); });
$checks=0; $failures=0;
function check(bool $ok, string $label): void { global $checks, $failures; ++$checks; if (!$ok) ++$failures; echo ($ok ? 'PASS ' : 'FAIL ').$label.PHP_EOL; }
function points(Kernel $kernel): string { $request=Request::create('/', 'GET'); $response=$kernel->handle($request); $html=$response->getContent(); check(str_contains($response->headers->get('Cache-Control'), 'no-store'), 'no-store response'); $kernel->terminate($request, $response); return explode('</section>', explode('id="points"', $html, 2)[1] ?? '', 2)[0]; }
$html=points($kernel); check(str_contains($html, 'No points awarded directly to teams') && !str_contains($html, 'currently unavailable'), 'empty distinct from outage');
DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'Public','status'=>'Completed','is_published'=>1],['event_id'=>2,'event_name'=>'Private','status'=>'Completed','is_published'=>0],['event_id'=>3,'event_name'=>'Public two','status'=>'Completed','is_published'=>1]]);
DB::table('competition_teams')->insert([['team_id'=>1,'team_name'=>'Alpha'],['team_id'=>2,'team_name'=>'Zero'],['team_id'=>3,'team_name'=>'Hidden']]);
$rows=[[1,1,1,null],[2,1,1,null],[3,3,1,null],[4,2,3,null],[5,1,3,null],[6,1,3,null],[7,1,null,1],[8,1,2,null]];
foreach ($rows as [$id,$event,$team,$person]) DB::table('competition_entries')->insert(['entry_id'=>$id,'event_id'=>$event,'team_id'=>$team,'participant_id'=>$person,'entry_code'=>'E'.$id]);
foreach ($rows as [$id]) DB::table('competition_results')->insert(['result_id'=>$id,'entry_id'=>$id,'result_status'=>$id===5?'Provisional':'Finalized']);
$awards=[[1,1,null,5],[2,1,null,3],[3,1,null,2],[4,3,null,90],[5,3,null,80],[6,1,null,70],[7,null,1,60],[8,2,null,0]];
foreach ($awards as [$id,$team,$person,$value]) DB::table('competition_point_awards')->insert(['result_id'=>$id,'team_id'=>$team,'participant_id'=>$person,'points_awarded'=>$value,'approved_by'=>'SecretApprover']);
$html=points($kernel);
check((bool) preg_match('/Alpha.*?Recorded points<\/dt><dd>10<\/dd>.*?included awards<\/dt><dd>2<\/dd>/s', $html), 'sum and distinct event count exclude inconsistent awards');
check((bool) preg_match('/Zero.*?Recorded points<\/dt><dd>0<\/dd>/s', $html), 'zero award retained');
check(!str_contains($html, 'Hidden') && !str_contains($html, 'SecretApprover'), 'private provisional and private fields excluded');
check(str_contains($html, 'up to 100') && str_contains($html, 'not full participation') && str_contains($html, 'not an overall ranking'), 'scope and limit disclosed');
DB::table('competitions')->whereIn('event_id',[1,3])->update(['is_published'=>0]);
$html=points($kernel); check(!str_contains($html,'Alpha') && str_contains($html,'No points awarded directly to teams'), 'withdrawal removes awards');
Schema::drop('competition_point_awards'); $html=points($kernel); check(str_contains($html,'currently unavailable') && !str_contains($html,'No points awarded directly to teams'), 'outage distinct from empty');
echo "\n$checks checks, $failures failures\n"; exit($failures ? 1 : 0);
