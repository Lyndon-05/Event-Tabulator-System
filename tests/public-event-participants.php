<?php
/** Public event participant checks using isolated SQLite. */
declare(strict_types=1);
use Illuminate\Contracts\Http\Kernel;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
require dirname(__DIR__).'/vendor/autoload.php';
$app=require dirname(__DIR__).'/bootstrap/app.php'; $kernel=$app->make(Kernel::class); $kernel->bootstrap();
config(['database.default'=>'competition_participants_test','database.connections.competition_participants_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>''],'session.driver'=>'array','app.debug'=>false]);
DB::purge('competition_participants_test');
if (DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Isolated database required');
Schema::create('competitions',function(Blueprint $t){$t->increments('event_id');$t->string('event_name');$t->string('event_category')->nullable();$t->string('description')->nullable();$t->date('event_date')->nullable();$t->string('status');$t->boolean('is_published');});
Schema::create('competition_participants',function(Blueprint $t){$t->increments('participant_id');$t->string('first_name');$t->string('last_name');});
Schema::create('competition_entries',function(Blueprint $t){$t->increments('entry_id');$t->integer('event_id');$t->integer('participant_id')->nullable();$t->integer('team_id')->nullable();$t->string('entry_code');$t->string('status');});
Schema::create('competition_team_members',function(Blueprint $t){$t->integer('team_id');$t->integer('participant_id');});
Schema::create('competition_participant_photos',function(Blueprint $t){$t->integer('participant_id');$t->string('filename');$t->boolean('is_public')->default(false);});
DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'Mr & Ms ADFC','event_category'=>'pageant','status'=>'Upcoming','is_published'=>1],['event_id'=>2,'event_name'=>'Hidden event','event_category'=>'pageant','status'=>'Upcoming','is_published'=>0],['event_id'=>3,'event_name'=>'Empty event','event_category'=>'sports','status'=>'Upcoming','is_published'=>1]]);
DB::table('competition_participants')->insert([['participant_id'=>1,'first_name'=>'Public','last_name'=>'Candidate'],['participant_id'=>2,'first_name'=>'Private','last_name'=>'Photo'],['participant_id'=>3,'first_name'=>'Hidden','last_name'=>'Candidate'],['participant_id'=>4,'first_name'=>'Team','last_name'=>'Member'],['participant_id'=>5,'first_name'=>'Withdrawn','last_name'=>'Candidate']]);
DB::table('competition_entries')->insert([['event_id'=>1,'participant_id'=>1,'team_id'=>null,'entry_code'=>'01','status'=>'Registered'],['event_id'=>1,'participant_id'=>2,'team_id'=>null,'entry_code'=>'02','status'=>'Registered'],['event_id'=>2,'participant_id'=>3,'team_id'=>null,'entry_code'=>'03','status'=>'Registered'],['event_id'=>1,'participant_id'=>null,'team_id'=>7,'entry_code'=>'04','status'=>'Registered'],['event_id'=>1,'participant_id'=>5,'team_id'=>null,'entry_code'=>'05','status'=>'Withdrawn']]);
DB::table('competition_team_members')->insert(['team_id'=>7,'participant_id'=>4]);
DB::table('competition_participant_photos')->insert([['participant_id'=>1,'filename'=>str_repeat('a',32).'.png','is_public'=>1],['participant_id'=>2,'filename'=>str_repeat('b',32).'.png','is_public'=>0]]);
$failures=0;
function checkParticipants(bool $ok,string $name): void {global $failures; if(!$ok) $failures++; echo ($ok?'PASS ':'FAIL ').$name.PHP_EOL;}
function getPage(string $uri) {global $kernel; $request=Request::create($uri,'GET'); $response=$kernel->handle($request); $kernel->terminate($request,$response); return $response;}
$response=getPage('/events/1'); $html=$response->getContent();
checkParticipants($response->getStatusCode()===200 && str_contains($html,'Public Candidate') && str_contains($html,'Private Photo') && str_contains($html,'Team Member'),'registered individual and team participants shown');
checkParticipants(!str_contains($html,'Hidden Candidate') && !str_contains($html,'Withdrawn Candidate'),'private and withdrawn participants excluded');
checkParticipants(str_contains($html,'/events/1/participants/1/photo') && !str_contains($html,'/events/1/participants/2/photo'),'only approved photos linked');
checkParticipants(str_contains($html,'No photo') && str_contains($html,'Candidates'),'pageant label and photo placeholder shown');
checkParticipants(str_contains(getPage('/events/3')->getContent(),'No participants are registered'),'empty event shown');
checkParticipants(getPage('/events/2')->getStatusCode()===404,'unpublished event unavailable');
$selection=getPage('/participants/event?event=1');
checkParticipants($selection->isRedirect() && str_contains($selection->headers->get('Location'),'/events/1#participants-heading'),'event selector opens event participant list');
Schema::drop('competition_participant_photos');
checkParticipants(str_contains(getPage('/events/1')->getContent(),'Participant information is currently unavailable'),'participant outage distinguished from empty');
echo "\n$failures failures\n"; exit($failures ? 1 : 0);