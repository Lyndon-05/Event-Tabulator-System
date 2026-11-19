<?php
/** Run: php tests/team-entries.php. Uses only in-memory SQLite. */
declare(strict_types=1);
use Illuminate\Contracts\Http\Kernel;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;
if (!extension_loaded('pdo_sqlite')) { fwrite(STDERR, "SKIP: pdo_sqlite required.\n"); exit(0); }
require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$kernel = $app->make(Kernel::class); $kernel->bootstrap();
config(['database.default'=>'team_entry_test', 'database.connections.team_entry_test'=>[
 'driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>'', 'foreign_key_constraints'=>true,
], 'session.driver'=>'array', 'cache.default'=>'array', 'app.debug'=>false]);
DB::purge('team_entry_test');
if (DB::connection()->getDriverName() !== 'sqlite' || DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Isolated SQLite required');
Schema::create('users', function (Blueprint $t) { $t->increments('user_id'); $t->string('username'); $t->string('full_name'); $t->string('password_hash'); $t->string('status'); });
Schema::create('access_roles', function (Blueprint $t) { $t->increments('role_id'); $t->string('role_name'); $t->boolean('is_active'); });
Schema::create('user_access_roles', function (Blueprint $t) { $t->integer('user_id'); $t->integer('role_id'); $t->string('module_code'); });
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_name'); $t->string('event_category')->default('Sports'); });
Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->string('first_name'); $t->string('last_name'); });
Schema::create('competition_teams', function (Blueprint $t) { $t->increments('team_id'); $t->string('team_name'); });
Schema::create('competition_pageant_categories', function (Blueprint $t) { $t->increments('id'); $t->integer('event_id'); $t->timestamp('closed_at')->nullable(); });
Schema::create('competition_pageant_category_scores', function (Blueprint $t) { $t->increments('id'); $t->integer('category_id'); });
Schema::create('competition_entries', function (Blueprint $t) {
 $t->increments('entry_id'); $t->unsignedInteger('event_id'); $t->unsignedInteger('participant_id')->nullable();
 $t->unsignedInteger('team_id')->nullable(); $t->string('entry_code',30); $t->string('status')->default('Registered');
 $t->string('record_uuid')->unique(); $t->timestamp('registered_at')->useCurrent();
 $t->unique(['event_id','team_id']); $t->unique(['event_id','participant_id']); $t->unique(['event_id','entry_code']);
 $t->foreign('event_id')->references('event_id')->on('competitions');
 $t->foreign('team_id')->references('team_id')->on('competition_teams');
 $t->foreign('participant_id')->references('participant_id')->on('competition_participants');
});
DB::table('users')->insert([
 ['user_id'=>1,'username'=>'admin','full_name'=>'Admin','password_hash'=>Hash::make('test-password'),'status'=>'Active'],
 ['user_id'=>2,'username'=>'tab','full_name'=>'Tabulator','password_hash'=>Hash::make('test-password'),'status'=>'Active'],
]);
DB::table('access_roles')->insert([['role_id'=>1,'role_name'=>'Event Tabulation Administrator','is_active'=>1],['role_id'=>2,'role_name'=>'Event Tabulation Tabulator','is_active'=>1]]);
DB::table('user_access_roles')->insert([['user_id'=>1,'role_id'=>1,'module_code'=>'event'],['user_id'=>2,'role_id'=>2,'module_code'=>'event']]);
DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'First'],['event_id'=>2,'event_name'=>'Second']]);
DB::table('competition_teams')->insert([['team_id'=>1,'team_name'=>'Alpha'],['team_id'=>2,'team_name'=>'Beta']]);
DB::table('competition_participants')->insert([['participant_id'=>1,'first_name'=>'Test','last_name'=>'Person'],['participant_id'=>2,'first_name'=>'Other','last_name'=>'Person']]);
$checks=0; $failures=0;
function check(bool $ok, string $label): void { global $checks,$failures; ++$checks; if (!$ok) ++$failures; echo ($ok?'PASS ':'FAIL ').$label.PHP_EOL; }
function http(string $method, string $uri, array $data, array &$cookies): \Symfony\Component\HttpFoundation\Response {
 global $kernel; app('session')->driver()->flush();
 $request=Request::create($uri,$method,$data,$cookies,[],['HTTP_ACCEPT'=>'application/json']);
 $response=$kernel->handle($request); $kernel->terminate($request,$response);
 foreach ($response->headers->getCookies() as $cookie) $cookies[$cookie->getName()]=$cookie->getValue();
 return $response;
}
function csrf(array &$cookies): string {
 $page=http('GET','/login',[],$cookies);
 if (!preg_match('/name="_token" value="([^"]+)"/', $page->getContent(), $m)) throw new RuntimeException('CSRF token not found');
 return $m[1];
}
function login(string $username): array {
 $cookies=[]; $token=csrf($cookies);
 $response=http('POST','/login',['_token'=>$token,'username'=>$username,'password'=>'test-password'],$cookies);
 check($response->getStatusCode()===302, "$username login redirects"); return $cookies;
}
$payload=['event_id'=>1,'team_id'=>1,'entry_code'=>'ALPHA'];
$anon=[]; $before=snapshot(); $anonToken=csrf($anon);
$r=http('POST','/admin/team-entries',$payload+['_token'=>$anonToken],$anon);
check(in_array($r->getStatusCode(),[302,401,403],true) && snapshot()===$before, 'anonymous registration denied without mutation');
$tab=login('tab'); $tabToken=csrf($tab);
$r=http('POST','/admin/team-entries',$payload+['_token'=>$tabToken],$tab);
check(in_array($r->getStatusCode(),[302,401,403],true) && snapshot()===$before, 'tabulator registration denied without mutation');
$admin=login('admin'); $token=csrf($admin);
$r=http('POST','/admin/team-entries',$payload,$admin);
check($r->getStatusCode()===419 && snapshot()===$before, 'registration requires CSRF');
$r=http('POST','/admin/team-entries',$payload+['_token'=>$token],$admin);
$row=DB::table('competition_entries')->first();
check($r->getStatusCode()===302 && DB::table('competition_entries')->count()===1 && $row && (int)$row->event_id===1 && (int)$row->team_id===1 && $row->participant_id===null && $row->entry_code==='ALPHA' && $row->status==='Registered' && (bool)$row->record_uuid, 'team registration stores a team-only entry');
$before=snapshot();
foreach ([
 'missing event'=>['event_id'=>''], 'unknown event'=>['event_id'=>999],
 'missing team'=>['team_id'=>''], 'unknown team'=>['team_id'=>999],
 'missing code'=>['entry_code'=>''], 'long code'=>['entry_code'=>str_repeat('x',31)],
 'participant prohibited'=>['participant_id'=>1],
 'duplicate team in event'=>['entry_code'=>'OTHER'],
 'duplicate code in event'=>['team_id'=>2],
] as $label=>$changes) {
 $r=http('POST','/admin/team-entries',array_replace($payload,$changes,['_token'=>$token]),$admin);
 check($r->getStatusCode()===422 && snapshot()===$before, "$label rejected without mutation");
}
$r=http('POST','/admin/team-entries',['event_id'=>2,'team_id'=>1,'entry_code'=>'ALPHA','_token'=>$token],$admin);
check($r->getStatusCode()===302 && DB::table('competition_entries')->count()===2, 'team and code may be reused in a different event');
$r=http('POST','/admin/entries',['event_id'=>1,'participant_id'=>1,'entry_code'=>'PERSON','_token'=>$token],$admin);
$row=DB::table('competition_entries')->where('entry_code','PERSON')->first();
check($r->getStatusCode()===302 && $row && (int)$row->participant_id===1 && $row->team_id===null, 'individual registration remains functional');
$before=snapshot();
$r=http('POST','/admin/team-entries',['event_id'=>1,'team_id'=>2,'entry_code'=>'PERSON','_token'=>$token],$admin);
check($r->getStatusCode()===422 && snapshot()===$before, 'individual code conflicts with team code in same event');
$r=http('POST','/admin/entries',['event_id'=>1,'participant_id'=>2,'entry_code'=>'ALPHA','_token'=>$token],$admin);
check($r->getStatusCode()===422 && snapshot()===$before, 'team code conflicts with individual code in same event');
DB::table('competitions')->insert(['event_id'=>3,'event_name'=>'Pageant','event_category'=>'Pageant']);
DB::table('competition_pageant_categories')->insert(['id'=>1,'event_id'=>3]);
DB::table('competition_pageant_category_scores')->insert(['category_id'=>1]);
$before=snapshot();
$r=http('POST','/admin/entries',['event_id'=>3,'participant_id'=>1,'entry_code'=>'P1','_token'=>$token],$admin);
check($r->getStatusCode()===422 && snapshot()===$before, 'admin cannot add pageant candidate after scoring begins');
$r=http('POST','/admin/team-entries',['event_id'=>3,'team_id'=>1,'entry_code'=>'T1','_token'=>$token],$admin);
check($r->getStatusCode()===422 && snapshot()===$before, 'admin cannot add pageant team after scoring begins');
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);

function snapshot(): string { return json_encode(DB::table('competition_entries')->orderBy('entry_id')->get()->all(), JSON_THROW_ON_ERROR); }
