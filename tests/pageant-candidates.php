<?php

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Http\Kernel::class)->bootstrap();
app()->instance('request', Request::create('http://localhost/'));
config(['database.default'=>'pageant_test', 'database.connections.pageant_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>''], 'session.driver'=>'array']);
DB::purge('pageant_test');
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_category'); });
Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->integer('student_id')->nullable(); $t->string('status'); });
Schema::create('enrollments', function (Blueprint $t) { $t->integer('student_id'); $t->string('enrollment_status'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('entry_code'); $t->string('record_uuid')->unique(); $t->unique(['event_id','participant_id']); $t->unique(['event_id','entry_code']); });
Schema::create('competition_pageant_categories', function (Blueprint $t) { $t->increments('id'); $t->integer('event_id'); $t->timestamp('closed_at')->nullable(); });
Schema::create('competition_pageant_category_scores', function (Blueprint $t) { $t->increments('id'); $t->integer('category_id'); });
DB::table('competitions')->insert([['event_id'=>1,'event_category'=>'Pageant'],['event_id'=>2,'event_category'=>'Sports']]);
DB::table('competition_participants')->insert([['participant_id'=>1,'student_id'=>10,'status'=>'Active'],['participant_id'=>2,'student_id'=>11,'status'=>'Active'],['participant_id'=>3,'student_id'=>null,'status'=>'Active']]);
DB::table('enrollments')->insert(['student_id'=>10,'enrollment_status'=>'Confirmed']);
$controller = new App\Http\Controllers\PageantCandidateController();
$request = fn ($id, $code) => Request::create('/', 'POST', ['participant_id'=>$id,'entry_code'=>$code]);
$controller->store($request(1, 'A1'), 1);
if (DB::table('competition_entries')->count() !== 1) throw new RuntimeException('Candidate not saved');
foreach ([[1,'A2'], [2,'A2'], [3,'A3'], [1,'A1']] as [$id, $code]) {
    try { $controller->store($request($id, $code), 1); throw new RuntimeException('Invalid candidate accepted'); }
    catch (ValidationException $exception) {}
}
try { $controller->store($request(1, 'A2'), 2); throw new RuntimeException('Non-pageant accepted'); }
catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $exception) {}
DB::table('competition_participants')->insert(['participant_id'=>4,'student_id'=>12,'status'=>'Active']);
DB::table('enrollments')->insert(['student_id'=>12,'enrollment_status'=>'Confirmed']);
DB::table('competition_pageant_categories')->insert(['id'=>1,'event_id'=>1]);
DB::table('competition_pageant_category_scores')->insert(['category_id'=>1]);
try { $controller->store($request(4, 'A4'), 1); throw new RuntimeException('Candidate added after scoring'); } catch (ValidationException $exception) {}
if (DB::table('competition_entries')->count() !== 1) throw new RuntimeException('Roster changed after scoring');
echo "PASS student candidate registration and invalid entries\n";