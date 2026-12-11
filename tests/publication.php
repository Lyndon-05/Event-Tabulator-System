<?php
/** Run: php tests/publication.php. Never connects to the configured database. */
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
// Override and purge before any database access, including middleware and migrations.
config(['database.default'=>'publication_test', 'database.connections.publication_test'=>[
    'driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>'', 'foreign_key_constraints'=>true,
], 'session.driver'=>'array', 'app.debug'=>false]);
DB::purge('publication_test');
if (DB::connection()->getDriverName() !== 'sqlite' || DB::connection()->getDatabaseName() !== ':memory:') {
    throw new RuntimeException('Refusing to run without isolated in-memory SQLite');
}
Schema::create('competitions', function (Blueprint $t) {
    $t->increments('event_id'); $t->string('event_name'); $t->string('event_category')->nullable();
    $t->text('description')->nullable(); $t->date('event_date')->nullable(); $t->string('status');
});
Schema::create('users', function (Blueprint $t) { $t->increments('user_id'); $t->string('role'); $t->string('status'); });
(require dirname(__DIR__).'/database/migrations/2026_11_19_000011_create_competition_event_archives.php')->up();
DB::table('users')->insert(['user_id'=>1,'role'=>'Administrator','status'=>'Active']);
Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->string('first_name'); $t->string('last_name'); });
Schema::create('competition_teams', function (Blueprint $t) { $t->increments('team_id'); $t->string('team_name'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('entry_code'); });
Schema::create('competition_results', function (Blueprint $t) { $t->increments('result_id'); $t->integer('entry_id'); $t->string('result_status'); $t->decimal('total_score')->nullable(); $t->integer('rank_position')->nullable(); });
Schema::table('competitions', function (Blueprint $t) { $t->boolean('is_published')->default(false); $t->unsignedBigInteger('publication_version')->default(0); });
(require dirname(__DIR__).'/database/migrations/2026_11_18_000003_create_competition_event_schedules.php')->up();
$failures = 0; $checks = 0;
function check(bool $condition, string $label): void {
    global $failures, $checks; ++$checks;
    echo ($condition ? 'PASS ' : 'FAIL ').$label.PHP_EOL;
    if (! $condition) ++$failures;
}
function request(Kernel $kernel, string $method, string $uri, array $data = []): \Symfony\Component\HttpFoundation\Response {
    $request = Request::create($uri, $method, $data);
    $response = $kernel->handle($request);
    $kernel->terminate($request, $response);
    return $response;
}
function hasText($response, string $text): bool { return str_contains($response->getContent(), $text); }
function noStore($response): bool { return str_contains(strtolower((string) $response->headers->get('Cache-Control')), 'no-store'); }
DB::table('competitions')->insert([
    ['event_id'=>1, 'event_name'=>'Private Sentinel', 'status'=>'Upcoming'],
    ['event_id'=>2, 'event_name'=>'Public Sentinel', 'status'=>'Upcoming'],
]);
$default = DB::table('competitions')->where('event_id', 1)->first();
check((int) $default->is_published === 0 && (int) $default->publication_version === 0, 'migration defaults private and version zero');
DB::table('competitions')->where('event_id', 2)->update(['is_published'=>1]);
DB::table('competitions')->where('event_id', 2)->update(['event_date'=>'2026-12-05','event_category'=>'Pageant']);
DB::table('competition_event_schedules')->insert(['event_id'=>2,'venue'=>'School Hall','start_time'=>'08:00:00','end_time'=>'12:00:00']);
DB::table('competition_participants')->insert([
    ['participant_id'=>1, 'first_name'=>'FinalizedSentinel', 'last_name'=>'Person'],
    ['participant_id'=>2, 'first_name'=>'ProvisionalSentinel', 'last_name'=>'Person'],
    ['participant_id'=>3, 'first_name'=>'PrivateResultSentinel', 'last_name'=>'Person'],
]);
DB::table('competition_entries')->insert([
    ['entry_id'=>1, 'event_id'=>2, 'participant_id'=>1, 'entry_code'=>'FINAL-ENTRY'],
    ['entry_id'=>2, 'event_id'=>2, 'participant_id'=>2, 'entry_code'=>'DRAFT-ENTRY'],
    ['entry_id'=>3, 'event_id'=>1, 'participant_id'=>3, 'entry_code'=>'PRIVATE-ENTRY'],
]);
DB::table('competition_results')->insert([
    ['entry_id'=>1, 'result_status'=>'Finalized', 'total_score'=>95, 'rank_position'=>1],
    ['entry_id'=>2, 'result_status'=>'Provisional', 'total_score'=>99, 'rank_position'=>1],
    ['entry_id'=>3, 'result_status'=>'Finalized', 'total_score'=>98, 'rank_position'=>1],
]);

$home = request($kernel, 'GET', '/');
check($home->getStatusCode() === 200 && hasText($home, 'Public Sentinel') && !hasText($home, 'Private Sentinel'), 'home lists only published events');
check(hasText($home, 'class="event-schedule"') && hasText($home, '<span>Dec</span><strong>05</strong>') && hasText($home, 'href="http://localhost/events/2"'), 'schedule shows published event date and detail link');
check(hasText($home, 'School Hall') && hasText($home, '8:00 AM') && hasText($home, '12:00 PM'), 'schedule shows venue and time range');
$detail = request($kernel, 'GET', '/events/2');
check($detail->getStatusCode() === 200 && hasText($detail, 'FinalizedSentinel') && hasText($detail, 'FINAL-ENTRY'), 'public detail includes finalized result');
check(!hasText($detail, 'ProvisionalSentinel') && !hasText($detail, 'DRAFT-ENTRY') && !hasText($detail, 'PrivateResultSentinel'), 'public detail excludes provisional and other event results');
$private = request($kernel, 'GET', '/events/1');
check($private->getStatusCode() === 404 && !hasText($private, 'PrivateResultSentinel'), 'private detail is inaccessible');
check(request($kernel, 'GET', '/events/999')->getStatusCode() === 404, 'missing event returns 404');
foreach (['publish', 'withdraw'] as $action) {
    $before = DB::table('competitions')->where('event_id', 1)->first();
    $response = request($kernel, 'POST', '/admin/events/1/'.$action, ['publication_version'=>0]);
    $after = DB::table('competitions')->where('event_id', 1)->first();
    check(in_array($response->getStatusCode(), [302, 401, 403, 419], true) && $before == $after, "anonymous $action denied without mutation");
}
$beforeDelete = DB::table('competitions')->count();
$anonymousDelete = request($kernel,'DELETE','/admin/events/2/permanent',['confirmation'=>'Public Sentinel']);
check(in_array($anonymousDelete->getStatusCode(),[302,401,403,419],true) && DB::table('competitions')->count()===$beforeDelete, 'anonymous permanent deletion denied');
// Controller calls exercise state transitions; authorization is tested separately over HTTP.
$controller = $app->make(\App\Http\Controllers\EventPublicationController::class);
$makeRequest = function (int $version): Request {
    $r = Request::create('/admin/events/1/publish', 'POST', ['publication_version'=>$version]);
    $r->setLaravelSession(app('session.store')); return $r;
};
$controller->publish($makeRequest(0), 1);
$row = DB::table('competitions')->where('event_id', 1)->first();
check((int)$row->is_published === 1 && (int)$row->publication_version === 1, 'publish increments version');
check(request($kernel, 'GET', '/events/1')->getStatusCode() === 200, 'published event becomes public');
$controller->withdraw($makeRequest(0), 1);
$row = DB::table('competitions')->where('event_id', 1)->first();
check((int)$row->is_published === 1 && (int)$row->publication_version === 1, 'stale withdrawal cannot mutate publication');
$controller->withdraw($makeRequest(1), 1);
$row = DB::table('competitions')->where('event_id', 1)->first();
check((int)$row->is_published === 0 && (int)$row->publication_version === 2, 'withdraw increments version');
check(request($kernel, 'GET', '/events/1')->getStatusCode() === 404 && !hasText(request($kernel, 'GET', '/'), 'Private Sentinel'), 'withdrawn event disappears from public pages');
// These checks deliberately fail until the application supplies no-store headers.
check(noStore($home), 'home sends Cache-Control: no-store');
check(noStore($detail), 'public event detail sends Cache-Control: no-store');
check(noStore($private), 'private event 404 sends Cache-Control: no-store');
view()->share('adminUser',(object)['full_name'=>'Administrator']); view()->share('errors',new Illuminate\Support\ViewErrorBag());
$archiveView = view('admin.event-archive-list',['events'=>DB::table('competitions')->get(),'archivesAvailable'=>true,'archivedEventIds'=>[]])->render();
check(str_contains($archiveView,'event-archive-panel') && str_contains($archiveView,'Permanent deletion') && str_contains($archiveView,'name="confirmation"') && str_contains($archiveView,'data-confirm-message'), 'compact archive interface retains deletion safeguards');
$archive = new App\Http\Controllers\EventArchiveController();
$session = app('session.store'); $session->start(); $session->put('admin_id',1);
$archiveRequest = Request::create('/','POST'); $archiveRequest->setLaravelSession($session);
$archive->archive($archiveRequest,2);
check(!DB::table('competitions')->where('event_id',2)->value('is_published') && DB::table('competition_event_archives')->where('event_id',2)->exists(), 'archive withdraws event and retains records');
check(request($kernel, 'GET', '/events/2')->getStatusCode()===404 && !hasText(request($kernel,'GET','/'),'Public Sentinel'), 'archived event is hidden from public views');
$currentVersion = DB::table('competitions')->where('event_id',2)->value('publication_version');
$controller->publish($makeRequest($currentVersion),2);
check(!DB::table('competitions')->where('event_id',2)->value('is_published'), 'archived event cannot be published');
$archive->restore(2);
check(!DB::table('competition_event_archives')->where('event_id',2)->exists() && !DB::table('competitions')->where('event_id',2)->value('is_published'), 'restore keeps event unpublished');
try { App\Support\EventDeletion::delete(2,'wrong'); check(false,'wrong deletion confirmation rejected'); } catch (Illuminate\Validation\ValidationException $e) { check(DB::table('competitions')->where('event_id',2)->exists(),'wrong deletion confirmation rejected'); }
$controller->publish($makeRequest(DB::table('competitions')->where('event_id',2)->value('publication_version')),2);
try { App\Support\EventDeletion::delete(2,'Public Sentinel'); check(false,'published deletion denied'); } catch (Illuminate\Validation\ValidationException $e) { check(DB::table('competitions')->where('event_id',2)->exists(),'published deletion denied'); }
$controller->withdraw($makeRequest(DB::table('competitions')->where('event_id',2)->value('publication_version')),2);
foreach (['competition_pageant_sheet_themes','competition_pageant_combined_methods','competition_pageant_top_six_methods','competition_pageant_top_six_order','competition_pageant_top_six_tie_decisions'] as $table) {
    Schema::create($table, function (Blueprint $t) { $t->integer('event_id'); $t->foreign('event_id')->references('event_id')->on('competitions'); });
    DB::table($table)->insert([['event_id'=>1], ['event_id'=>2]]);
}
Schema::create('unrecognized_event_dependency', function (Blueprint $t) { $t->integer('event_id'); $t->foreign('event_id')->references('event_id')->on('competitions'); });
DB::table('unrecognized_event_dependency')->insert(['event_id'=>2]);
try { App\Support\EventDeletion::delete(2,'Public Sentinel'); check(false,'unknown dependency blocks deletion'); } catch (Illuminate\Validation\ValidationException $e) { check(DB::table('competition_entries')->where('event_id',2)->count()===2 && DB::table('competition_results')->count()===3 && DB::table('competition_pageant_sheet_themes')->where('event_id',2)->exists(), 'unknown dependency rolls back all deletion'); }
DB::table('unrecognized_event_dependency')->delete();
App\Support\EventDeletion::delete(2,'Public Sentinel');
check(!DB::table('competitions')->where('event_id',2)->exists() && DB::table('competition_entries')->where('event_id',2)->count()===0 && DB::table('competition_participants')->count()===3 && DB::table('users')->count()===1, 'permanent deletion removes event records but keeps shared people');
foreach (['competition_pageant_sheet_themes','competition_pageant_combined_methods','competition_pageant_top_six_methods','competition_pageant_top_six_order','competition_pageant_top_six_tie_decisions'] as $table) check(!DB::table($table)->where('event_id',2)->exists() && DB::table($table)->where('event_id',1)->exists(), "$table deletion is scoped to event");
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);
