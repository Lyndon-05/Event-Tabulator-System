<?php
/** Run: php tests/public-detail-availability.php. Uses isolated in-memory SQLite only. */
declare(strict_types=1);
use Illuminate\Contracts\Http\Kernel;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$kernel = $app->make(Kernel::class);
$kernel->bootstrap();
config(['database.default'=>'detail_test', 'database.connections.detail_test'=>[
    'driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>'', 'foreign_key_constraints'=>true,
], 'session.driver'=>'array', 'app.debug'=>true]);
DB::purge('detail_test');
if (DB::connection()->getDriverName() !== 'sqlite' || DB::connection()->getDatabaseName() !== ':memory:') {
    throw new RuntimeException('Refusing to run without isolated in-memory SQLite');
}
Schema::create('competitions', function (Blueprint $t) {
    $t->increments('event_id'); $t->string('event_name'); $t->string('event_category')->nullable();
    $t->text('description')->nullable(); $t->date('event_date')->nullable(); $t->string('status'); $t->boolean('is_published');
});
Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->string('first_name'); $t->string('last_name'); });
Schema::create('competition_teams', function (Blueprint $t) { $t->increments('team_id'); $t->string('team_name'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('entry_code'); });
Schema::create('competition_results', function (Blueprint $t) { $t->increments('result_id'); $t->integer('entry_id'); $t->string('result_status'); $t->decimal('total_score')->nullable(); $t->integer('rank_position')->nullable(); });
DB::table('competitions')->insert([
    ['event_id'=>1, 'event_name'=>'Public event', 'status'=>'Completed', 'is_published'=>1],
    ['event_id'=>2, 'event_name'=>'PrivateSecret', 'status'=>'Completed', 'is_published'=>0],
]);
$checks = 0; $failures = 0;
function check(bool $ok, string $label): void { global $checks, $failures; ++$checks; if (!$ok) ++$failures; echo ($ok ? 'PASS ' : 'FAIL ').$label.PHP_EOL; }
function detail(Kernel $kernel, int $id) { $request = Request::create('/events/'.$id, 'GET'); $response = $kernel->handle($request); $kernel->terminate($request, $response); return $response; }
function safe($response): bool { $body = $response->getContent(); return !str_contains($body, 'SQLSTATE') && !str_contains($body, 'select ') && !str_contains($body, 'PrivateSecret'); }
$r = detail($kernel, 1);
check($r->getStatusCode() === 200 && str_contains($r->getContent(), 'No final results are available') && !str_contains($r->getContent(), 'Final results are currently unavailable'), 'empty results distinguished from outage');
$r = detail($kernel, 2);
check($r->getStatusCode() === 404 && safe($r) && str_contains($r->headers->get('Cache-Control'), 'no-store'), 'unpublished event stays private');
Schema::drop('competition_results');
$r = detail($kernel, 1);
check($r->getStatusCode() === 200 && str_contains($r->getContent(), 'Public event') && str_contains($r->getContent(), 'Final results are currently unavailable') && !str_contains($r->getContent(), 'No final results are available'), 'results failure preserves event and reports unavailable');
check(safe($r) && str_contains($r->headers->get('Cache-Control'), 'no-store'), 'results failure is safe and not cached');
$r = detail($kernel, 2);
check($r->getStatusCode() === 404 && safe($r), 'results outage does not reveal unpublished event');
Schema::drop('competitions');
$r = detail($kernel, 1);
check($r->getStatusCode() === 503 && str_contains($r->getContent(), 'currently unavailable') && safe($r) && str_contains($r->headers->get('Cache-Control'), 'no-store'), 'event query failure returns safe no-store 503 even in debug mode');
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);
