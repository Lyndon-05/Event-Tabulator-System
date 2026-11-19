<?php
/** Run: php tests/staff-published-events.php. Uses isolated in-memory SQLite. */
declare(strict_types=1);
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Http\Kernel::class)->bootstrap();
config(['database.default'=>'staff_events_test', 'database.connections.staff_events_test'=>['driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>''], 'session.driver'=>'array']);
DB::purge('staff_events_test');
if (DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Isolated database required');
Schema::create('users', function (Blueprint $t) { $t->increments('user_id'); $t->string('full_name'); $t->string('status'); $t->boolean('must_change_password')->default(false); });
Schema::create('access_roles', function (Blueprint $t) { $t->increments('role_id'); $t->string('role_name'); $t->boolean('is_active'); });
Schema::create('user_access_roles', function (Blueprint $t) { $t->integer('user_id'); $t->integer('role_id'); $t->string('module_code'); });
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_name'); $t->string('event_category')->nullable(); $t->date('event_date')->nullable(); $t->string('status'); $t->text('description')->nullable(); $t->boolean('is_published'); });
DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'Public event','status'=>'Upcoming','is_published'=>1], ['event_id'=>2,'event_name'=>'Private event','status'=>'Upcoming','is_published'=>0]]);
$controller = new App\Http\Controllers\StaffPublishedEventController();
$session = app('session')->driver();
$failures = 0;
foreach (App\Support\EventRoles::STAFF as $role => $roleName) {
    $id = DB::table('users')->insertGetId(['full_name'=>$role.' User','status'=>'Active']);
    $roleId = DB::table('access_roles')->insertGetId(['role_name'=>$roleName,'is_active'=>1]);
    DB::table('user_access_roles')->insert(['user_id'=>$id,'role_id'=>$roleId,'module_code'=>'event']);
    $session->flush();
    if ($role === 'Tabulator') $session->put('tabulator_id', $id);
    else { $session->put('staff_id', $id); $session->put('staff_role', $role); }
    $request = Request::create('/staff/published-events'); $request->setLaravelSession($session); app()->instance('request', $request);
    $response = $controller->index($request); $body = $response->getContent();
    $ok = $response->getStatusCode() === 200 && str_contains($body, 'Public event') && !str_contains($body, 'Private event') && str_contains($body, 'Workspace navigation') && $session->get($role === 'Tabulator' ? 'tabulator_id' : 'staff_id') === $id;
    echo ($ok ? 'PASS ' : 'FAIL ').$role." published events retain workspace and session\n"; if (!$ok) ++$failures;
    $detail = $controller->show($request, 1, new App\Http\Controllers\PublicEventController());
    $ok = $detail->getStatusCode() === 200 && str_contains($detail->getContent(), 'Workspace navigation') && str_contains($detail->getContent(), 'Public event');
    echo ($ok ? 'PASS ' : 'FAIL ').$role." event detail retains workspace\n"; if (!$ok) ++$failures;
    $detailBody = $detail->getContent();
    $ok = str_contains($detailBody, 'Participant information is currently unavailable.') && str_contains($detailBody, 'Final results are currently unavailable.') && str_contains($detailBody, 'Sports match information is currently unavailable.');
    echo ($ok ? 'PASS ' : 'FAIL ').$role." event detail reports unavailable data\n"; if (!$ok) ++$failures;
    $private = $controller->show($request, 2, new App\Http\Controllers\PublicEventController());
    $ok = $private->getStatusCode() === 404;
    echo ($ok ? 'PASS ' : 'FAIL ').$role." cannot view unpublished event\n"; if (!$ok) ++$failures;
}
$session->flush(); $request = Request::create('/staff/published-events'); $request->setLaravelSession($session);
$ok = $controller->index($request)->getStatusCode() === 302;
echo ($ok ? 'PASS ' : 'FAIL ')."guest redirected\n"; if (!$ok) ++$failures;
exit($failures ? 1 : 0);