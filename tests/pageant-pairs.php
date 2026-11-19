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
config(['database.default'=>'pair_test', 'database.connections.pair_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>''], 'session.driver'=>'array']);
DB::purge('pair_test');
Schema::create('users', function (Blueprint $t) { $t->increments('user_id'); $t->string('status'); $t->string('full_name')->nullable(); });
Schema::create('access_roles', function (Blueprint $t) { $t->increments('role_id'); $t->string('role_name'); $t->boolean('is_active'); });
Schema::create('user_access_roles', function (Blueprint $t) { $t->integer('user_id'); $t->integer('role_id'); $t->string('module_code'); });
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_category'); $t->string('event_name')->default('Test pageant'); });
Schema::create('competition_judges', function (Blueprint $t) { $t->increments('assignment_id'); $t->integer('event_id'); $t->string('status'); });
$migration = require dirname(__DIR__).'/database/migrations/2026_11_17_000001_create_pageant_judge_tabulator_pairs.php';
$migration->up();
DB::table('users')->insert([['user_id'=>1,'status'=>'Active'],['user_id'=>2,'status'=>'Active'],['user_id'=>3,'status'=>'Active']]);
DB::table('access_roles')->insert(['role_id'=>1,'role_name'=>'Event Tabulation Tabulator','is_active'=>1]);
DB::table('user_access_roles')->insert([['user_id'=>1,'role_id'=>1,'module_code'=>'event'],['user_id'=>2,'role_id'=>1,'module_code'=>'event']]);
DB::table('competitions')->insert(['event_id'=>1,'event_category'=>'Pageant','event_name'=>'Miss Sports']);
DB::table('competition_judges')->insert(['assignment_id'=>1,'event_id'=>1,'status'=>'Active']);
$controller = new App\Http\Controllers\PageantPairController();
$pairRequest = function (array $data) { $r = Request::create('/', 'POST', $data); $r->attributes->set('pageantManager', (object)['user_id'=>3,'role'=>'Administrator']); return $r; };
$controller->store($pairRequest(['primary_user_id'=>1,'backup_user_id'=>2]), 1);
$pair = DB::table('competition_pageant_judge_tabulator_pairs')->first();
if ($pair->active_user_id != 1) throw new RuntimeException('Primary not active');
try { $controller->store($pairRequest(['primary_user_id'=>1]), 1); throw new RuntimeException('Duplicate accepted'); } catch (ValidationException $e) {}
$request = Request::create('/', 'POST', ['reason'=>'Emergency']);
$request->attributes->set('pageantManager', (object)['user_id'=>3,'role'=>'Administrator']);
$controller->activate($request, $pair->id);
$pair = DB::table('competition_pageant_judge_tabulator_pairs')->first();
if ($pair->active_user_id != 2 || $pair->activated_by != 3 || $pair->activation_reason !== 'Emergency') throw new RuntimeException('Takeover not recorded');
try { $controller->activate($request, $pair->id); throw new RuntimeException('Repeated takeover accepted'); } catch (ValidationException $e) {}
echo "PASS pairing, duplicate rejection, and audited backup takeover\n";