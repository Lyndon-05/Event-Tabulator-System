<?php
/** Run: php tests/public-rankings.php. Uses isolated in-memory SQLite only. */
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
config(['database.default'=>'rankings_test', 'database.connections.rankings_test'=>[
    'driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>'', 'foreign_key_constraints'=>true,
], 'session.driver'=>'array', 'app.debug'=>false]);
DB::purge('rankings_test');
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
$checks = 0; $failures = 0;
function check(bool $ok, string $label): void { global $checks, $failures; ++$checks; if (!$ok) ++$failures; echo ($ok ? 'PASS ' : 'FAIL ').$label.PHP_EOL; }
function home(Kernel $kernel): string { $request = Request::create('/', 'GET'); $response = $kernel->handle($request); $kernel->terminate($request, $response); return $response->getContent(); }
function section(string $html): string { return explode('</section>', explode('id="rankings"', $html, 2)[1] ?? '', 2)[0]; }
DB::table('competitions')->insert([
    ['event_id'=>1, 'event_name'=>'Public event', 'status'=>'Completed', 'is_published'=>1],
    ['event_id'=>2, 'event_name'=>'Private event', 'status'=>'Completed', 'is_published'=>0],
]);
$html = section(home($kernel));
check(str_contains($html, 'No final results') && !str_contains($html, 'currently unavailable'), 'empty is distinct from unavailable');
DB::table('competition_participants')->insert([
    ['participant_id'=>1, 'first_name'=>'Visible', 'last_name'=>'Person'],
    ['participant_id'=>2, 'first_name'=>'ProvisionalSecret', 'last_name'=>'Person'],
    ['participant_id'=>3, 'first_name'=>'PrivateSecret', 'last_name'=>'Person'],
]);
DB::table('competition_teams')->insert(['team_id'=>1, 'team_name'=>'Visible Team']);
DB::table('competition_entries')->insert([
    ['entry_id'=>1, 'event_id'=>1, 'participant_id'=>1, 'team_id'=>null, 'entry_code'=>'VISIBLE'],
    ['entry_id'=>2, 'event_id'=>1, 'participant_id'=>2, 'team_id'=>null, 'entry_code'=>'PROVISIONAL'],
    ['entry_id'=>3, 'event_id'=>2, 'participant_id'=>3, 'team_id'=>null, 'entry_code'=>'PRIVATE'],
    ['entry_id'=>4, 'event_id'=>1, 'participant_id'=>null, 'team_id'=>1, 'entry_code'=>'TEAM'],
]);
DB::table('competition_results')->insert([
    ['entry_id'=>1, 'result_status'=>'Finalized', 'total_score'=>95, 'rank_position'=>1],
    ['entry_id'=>2, 'result_status'=>'Provisional', 'total_score'=>99, 'rank_position'=>1],
    ['entry_id'=>3, 'result_status'=>'Finalized', 'total_score'=>98, 'rank_position'=>1],
    ['entry_id'=>4, 'result_status'=>'Finalized', 'total_score'=>null, 'rank_position'=>null],
]);
$html = section(home($kernel));
check(str_contains($html, 'Visible Person') && str_contains($html, 'VISIBLE') && str_contains($html, '95'), 'published finalized individual shown');
check(str_contains($html, 'Visible Team') && str_contains($html, 'Not available'), 'team and missing values shown');
check(!str_contains($html, 'ProvisionalSecret') && !str_contains($html, 'PROVISIONAL') && !str_contains($html, 'PrivateSecret') && !str_contains($html, 'PRIVATE'), 'provisional and unpublished results hidden');
check(str_contains($html, '/events/1') && str_contains($html, 'up to 100') && str_contains($html, 'not overall standings'), 'event link and scope disclosed');
DB::table('competitions')->where('event_id', 1)->update(['is_published'=>0]);
$html = section(home($kernel));
check(!str_contains($html, 'Visible Person') && !str_contains($html, 'Visible Team') && str_contains($html, 'No final results'), 'withdrawal removes results');
DB::table('competitions')->where('event_id', 1)->update(['is_published'=>1]);
for ($i = 10; $i < 111; ++$i) {
    DB::table('competition_entries')->insert(['entry_id'=>$i, 'event_id'=>1, 'entry_code'=>sprintf('CAP-%03d', $i)]);
    DB::table('competition_results')->insert(['entry_id'=>$i, 'result_status'=>'Finalized', 'rank_position'=>$i]);
}
$html = section(home($kernel));
check(substr_count($html, '<article class="scoreboard-card">') === 100 && !str_contains($html, 'CAP-110'), 'results capped at 100');
Schema::drop('competition_results');
$html = section(home($kernel));
check(str_contains($html, 'Public rankings are currently unavailable') && !str_contains($html, 'No final results'), 'query failure is distinct from empty');
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);
