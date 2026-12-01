<?php
/** Run: php tests/sports.php. Uses only in-memory SQLite. */
declare(strict_types=1);
use Illuminate\Contracts\Http\Kernel;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Hash;
require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$kernel = $app->make(Kernel::class); $kernel->bootstrap();
config(['database.default'=>'sports_test', 'database.connections.sports_test'=>[
 'driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>'', 'foreign_key_constraints'=>true,
], 'session.driver'=>'array', 'app.debug'=>false]);
DB::purge('sports_test');
if (DB::connection()->getDriverName() !== 'sqlite' || DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Isolated SQLite required');
Schema::create('users', function (Blueprint $t) { $t->increments('user_id'); $t->string('username'); $t->string('full_name')->default('Test Staff'); $t->string('password_hash'); $t->string('status'); });
Schema::create('competition_staff_requests', function (Blueprint $t) { $t->increments('id'); $t->string('username')->unique(); $t->string('full_name'); $t->string('password_hash'); $t->string('requested_role'); $t->string('status'); $t->integer('reviewed_by')->nullable(); $t->timestamp('reviewed_at')->nullable(); $t->integer('user_id')->nullable(); $t->timestamps(); });
Schema::create('access_roles', function (Blueprint $t) { $t->increments('role_id'); $t->string('role_name'); $t->boolean('is_active'); });
Schema::create('user_access_roles', function (Blueprint $t) { $t->integer('user_id'); $t->integer('role_id'); $t->string('module_code'); });
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_name'); $t->string('event_category')->nullable(); $t->text('description')->nullable(); $t->date('event_date')->nullable(); $t->string('status'); $t->boolean('is_published')->default(false); });
Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->integer('student_id')->nullable(); $t->string('first_name'); $t->string('last_name'); });
Schema::create('competition_teams', function (Blueprint $t) { $t->increments('team_id'); $t->string('team_name'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('entry_code'); $t->string('status'); });
Schema::create('competition_tabulator_assignments', function (Blueprint $t) { $t->increments('id'); $t->integer('event_id'); $t->integer('user_id'); $t->string('record_uuid')->nullable(); });
Schema::create('competition_results', function (Blueprint $t) { $t->increments('result_id'); $t->integer('entry_id'); $t->string('result_status'); $t->decimal('total_score')->nullable(); $t->integer('rank_position')->nullable(); });
Schema::create('sports_matches', function (Blueprint $t) { $t->bigIncrements('match_id'); $t->integer('event_id'); $t->integer('entry_a_id'); $t->integer('entry_b_id'); $t->string('sport'); $t->string('sport_label')->nullable(); $t->integer('score_a')->nullable(); $t->integer('score_b')->nullable(); $t->string('period')->nullable(); $t->string('status')->default('scheduled'); $t->integer('version')->default(0); $t->timestamps(); });
(require dirname(__DIR__).'/database/migrations/2026_11_18_000004_create_competition_volleyball_sets.php')->up();
Schema::create('competition_judges', function (Blueprint $t) { $t->increments('assignment_id'); $t->integer('event_id'); $t->integer('judge_user_id'); $t->string('status'); });
Schema::create('competition_pageant_judge_tabulator_pairs', function (Blueprint $t) { $t->increments('id'); $t->integer('assignment_id'); $t->integer('active_user_id'); });
Schema::create('competition_pageant_rounds', function (Blueprint $t) { $t->increments('id'); $t->integer('event_id'); $t->integer('round_order'); });
Schema::create('competition_pageant_round_criteria', function (Blueprint $t) { $t->increments('id'); $t->integer('round_id'); });
Schema::create('competition_pageant_round_scores', function (Blueprint $t) { $t->increments('id'); $t->integer('criterion_id'); $t->integer('assignment_id'); $t->integer('entry_id'); });
Schema::create('competition_pageant_panel_judges', function (Blueprint $t) { $t->increments('id'); $t->integer('event_id'); $t->integer('primary_user_id'); $t->integer('backup_user_id'); $t->integer('active_user_id'); $t->string('label'); $t->timestamp('deleted_at')->nullable(); $t->timestamps(); });
Schema::create('competition_pageant_categories', function (Blueprint $t) { $t->increments('id'); $t->integer('event_id'); $t->integer('category_order'); $t->timestamp('closed_at')->nullable(); });
Schema::create('competition_pageant_category_scores', function (Blueprint $t) { $t->increments('id'); $t->integer('judge_id'); $t->integer('entry_id'); $t->integer('category_id'); $t->decimal('score',7,2); });
Schema::create('competition_pageant_divisions', function (Blueprint $t) { $t->integer('entry_id')->primary(); $t->string('division'); });
Schema::create('competition_pageant_division_sheet_locks', function (Blueprint $t) { $t->integer('category_id'); $t->integer('judge_id'); $t->string('division'); });
Schema::create('competition_criteria', function (Blueprint $t) { $t->increments('criterion_id'); $t->integer('event_id'); $t->string('criterion_name'); $t->integer('display_order'); });
DB::table('users')->insert([
 ['user_id'=>1,'username'=>'admin','password_hash'=>Hash::make('test-password'),'status'=>'Active'],
 ['user_id'=>2,'username'=>'tab','password_hash'=>Hash::make('test-password'),'status'=>'Active'],
 ['user_id'=>3,'username'=>'inactive','password_hash'=>Hash::make('test-password'),'status'=>'Inactive'],
 ['user_id'=>4,'username'=>'eventadmin','password_hash'=>Hash::make('test-password'),'status'=>'Active'],
 ['user_id'=>5,'username'=>'othermodule','password_hash'=>Hash::make('test-password'),'status'=>'Active'],
]);
DB::table('access_roles')->insert([['role_id'=>1, 'role_name'=>'Event Tabulation Administrator', 'is_active'=>1], ['role_id'=>2, 'role_name'=>'Event Tabulation Tabulator', 'is_active'=>1]]);
DB::table('user_access_roles')->insert([['user_id'=>1, 'role_id'=>1, 'module_code'=>'event'], ['user_id'=>2, 'role_id'=>2, 'module_code'=>'event'], ['user_id'=>4, 'role_id'=>1, 'module_code'=>'event'], ['user_id'=>5, 'role_id'=>1, 'module_code'=>'other']]);
DB::table('competitions')->insert([
 ['event_id'=>1,'event_name'=>'PublicSportsSentinel','event_category'=>'Sports','status'=>'Upcoming','is_published'=>1],
 ['event_id'=>2,'event_name'=>'PrivateSportsSentinel','event_category'=>'Sports','status'=>'Upcoming','is_published'=>0],
]);
DB::table('competition_entries')->insert([
 ['entry_id'=>1,'event_id'=>1,'entry_code'=>'PUBLIC-A','status'=>'Registered'],
 ['entry_id'=>2,'event_id'=>1,'entry_code'=>'PUBLIC-B','status'=>'Registered'],
 ['entry_id'=>3,'event_id'=>2,'entry_code'=>'PRIVATE-A','status'=>'Registered'],
 ['entry_id'=>4,'event_id'=>2,'entry_code'=>'PRIVATE-B','status'=>'Registered'],
 ['entry_id'=>5,'event_id'=>1,'entry_code'=>'WITHDRAWN','status'=>'Withdrawn'],
]);
DB::table('competition_tabulator_assignments')->insert(['event_id'=>1,'user_id'=>2,'record_uuid'=>'test-assignment']);
$checks=0; $failures=0;
function check(bool $ok, string $label): void { global $checks,$failures; ++$checks; if (!$ok) ++$failures; echo ($ok?'PASS ':'FAIL ').$label.PHP_EOL; }
// Browser cookie jars traverse the real web middleware, including CSRF.
function http(string $method, string $uri, array $data, array &$cookies): \Symfony\Component\HttpFoundation\Response {
 global $kernel;
 // Laravel normally constructs a fresh store per request; the in-process kernel is reused.
 app('session')->driver()->flush();
 $r=Request::create($uri,$method,$data,$cookies,[],['HTTP_ACCEPT'=>'application/json']);
 $response=$kernel->handle($r); $kernel->terminate($r,$response);
 foreach ($response->headers->getCookies() as $cookie) $cookies[$cookie->getName()]=$cookie->getValue();
 return $response;
}
function login(string $user): array {
 $cookies=[]; $page=http('GET','/login',[],$cookies);
 if (!preg_match('/name="_token" value="([^"]+)"/', $page->getContent(), $m)) throw new RuntimeException('Login CSRF token not found');
 $response=http('POST','/login',['_token'=>$m[1], 'username'=>$user,'password'=>'test-password'],$cookies);
 check($response->getStatusCode()===302, "$user login redirects");
 return $cookies;
}
function token(array &$cookies): string {
 $page=http('GET','/staff/sports',[],$cookies);
 if (!preg_match('/name="_token" value="([^"]+)"/', $page->getContent(), $m)) throw new RuntimeException('Sports CSRF token not found: '.$page->getStatusCode());
 return $m[1];
}
function snapshot(): string { return json_encode(DB::table('sports_matches')->orderBy('match_id')->get()->all(), JSON_THROW_ON_ERROR); }
$payload=['event_id'=>1,'entry_a_id'=>1,'entry_b_id'=>2,'sport'=>'basketball','score_a'=>12,'score_b'=>8,'period'=>'Q1','status'=>'ongoing'];
$anon=[]; $before=snapshot();
$r=http('POST','/staff/sports',$payload,$anon);
check(in_array($r->getStatusCode(),[302,401,403,419],true) && snapshot()===$before, 'anonymous create denied without mutation');
$admin=login('admin'); $adminToken=token($admin);
$tab=login('tab'); $tabToken=token($tab);
$adminPage = http('GET','/staff/sports',[],$admin);
check($adminPage->getStatusCode()===200 && str_contains($adminPage->getContent(), 'id="workspace-sidebar"') && (bool)preg_match('~class="nav-link active" href="[^"]*/staff/sports"\s+aria-current="page"~', $adminPage->getContent()), 'administrator sports page keeps sidebar and active link');
$tabPage = http('GET','/staff/sports',[],$tab);
check(str_contains($tabPage->getContent(), 'tabulator-app') && str_contains($tabPage->getContent(), 'tabulator-workspace.css') && str_contains($tabPage->getContent(), 'MATCH SETUP'), 'tabulator workspace loads updated layout and match setup styling');
check($tabPage->getStatusCode()===200 && !str_contains($tabPage->getContent(), 'id="workspace-sidebar"') && !str_contains($tabPage->getContent(), 'Tabulator assignments'), 'tabulator does not receive administrator navigation');
$eventAdmin = login('eventadmin');
$eventSports = http('GET','/staff/sports',[],$eventAdmin);
check($eventSports->getStatusCode()===200 && str_contains($eventSports->getContent(), 'id="workspace-sidebar"'), 'event-scoped administrator accesses sports workspace');
check(http('GET','/staff/assignments',[],$eventAdmin)->getStatusCode()===200, 'event-scoped administrator accesses assignments');
$eventToken = token($eventAdmin);
$elevate = http('POST','/staff/accounts',['_token'=>$eventToken,'full_name'=>'Unauthorized','username'=>'no-global-admin','password'=>'test-password','password_confirmation'=>'test-password'],$eventAdmin);
check($elevate->getStatusCode()===422 && !DB::table('users')->where('username','no-global-admin')->exists(), 'event administrator cannot create global administrator');
$otherAccount = http('POST','/staff/accounts',['_token'=>$eventToken,'full_name'=>'Unauthorized','username'=>'no-staff','password'=>'test-password','password_confirmation'=>'test-password'],$eventAdmin);
check(in_array($otherAccount->getStatusCode(),[302,422],true), 'staff creation is handled without exposing administrator role');
$review = http('POST','/staff/accounts/1/review',['_token'=>$eventToken,'decision'=>'approve'],$eventAdmin);
check(in_array($review->getStatusCode(),[404,422],true), 'missing application cannot be approved');
$judge = http('POST','/admin/judges',['_token'=>$eventToken,'full_name'=>'Unauthorized','username'=>'no-judge','password'=>'test-password','password_confirmation'=>'test-password'],$eventAdmin);
check($judge->getStatusCode()===302 && !DB::table('users')->where('username','no-judge')->exists(), 'legacy judge creation redirects to staff accounts');
DB::table('access_roles')->where('role_id',1)->update(['is_active'=>0]);
check(http('GET','/staff/sports',[],$eventAdmin)->getStatusCode()!==200, 'revoked event role blocks existing session');
DB::table('access_roles')->where('role_id',1)->update(['is_active'=>1]);
$other = login('othermodule');
check(http('GET','/staff/sports',[],$other)->getStatusCode()!==200, 'role in another module does not grant event access');
$assignmentsPage = http('GET','/staff/assignments',[],$admin);
check($assignmentsPage->getStatusCode()===200 && str_contains($assignmentsPage->getContent(), 'id="workspace-sidebar"') && (bool)preg_match('~class="nav-link active" href="[^"]*/admin/pageant-panel"\s+aria-current="page"~', $assignmentsPage->getContent()), 'administrator assignments page keeps sidebar and active link');
check(http('GET','/staff/assignments',[],$tab)->getStatusCode()!==200, 'tabulator cannot access administrator assignments');
$inactive=login('inactive');
check(http('GET','/staff/sports',[],$inactive)->getStatusCode()!==200, 'inactive user cannot access sports');
$r=http('POST','/staff/sports',$payload,$admin);
check($r->getStatusCode()===419 && snapshot()===$before, 'authenticated create requires CSRF token');
$r=http('POST','/staff/sports',$payload+['_token'=>$tabToken],$tab);
check($r->getStatusCode()===302 && DB::table('sports_matches')->count()===1, 'assigned tabulator creates match');
$match=DB::table('sports_matches')->first();
check($match && (int)$match->version===0 && $match->status==='ongoing', 'created match starts ongoing at version zero');
$basketballPage=http('GET','/staff/sports?sport=basketball',[],$tab)->getContent();
preg_match('~<form[^>]*data-sports-create.*?</form>~s', $basketballPage, $basketballForm);
check(isset($basketballForm[0]) && str_contains($basketballForm[0], 'value="basketball"') && !str_contains($basketballForm[0], 'name="sport_label"') && !str_contains($basketballForm[0], '<select name="sport"'), 'basketball creation fixes sport and hides sport name');
check(isset($basketballForm[0]) && !str_contains($basketballForm[0], 'name="status"') && !str_contains($basketballPage, 'name="status"'), 'match creation and scoreboard omit status selectors');
$volleyballPage=http('GET','/staff/sports?sport=volleyball',[],$tab)->getContent();
preg_match('~<form[^>]*data-sports-create.*?</form>~s', $volleyballPage, $volleyballForm);
check(isset($volleyballForm[0]) && str_contains($volleyballForm[0], 'value="volleyball"') && !str_contains($volleyballForm[0], 'name="sport_label"'), 'volleyball creation fixes sport and hides sport name');
$r=http('POST','/staff/sports?sport=basketball',array_replace($payload,['sport'=>'volleyball','sport_label'=>'Injected','_token'=>$tabToken]),$tab);
$fixed=DB::table('sports_matches')->orderByDesc('match_id')->first();
check($r->getStatusCode()===302 && $fixed->sport==='basketball' && $fixed->sport_label===null && str_contains($r->headers->get('Location'), 'sport=basketball'), 'server fixes sport to basketball and preserves selected page');
DB::table('sports_matches')->where('match_id',$fixed->match_id)->delete();
DB::table('sqlite_sequence')->where('name','sports_matches')->update(['seq'=>1]);
$before=snapshot();
$private=array_replace($payload,['event_id'=>2,'entry_a_id'=>3,'entry_b_id'=>4]);
$r=http('POST','/staff/sports',$private+['_token'=>$tabToken],$tab);
check($r->getStatusCode()===403 && snapshot()===$before, 'unassigned event create forbidden without mutation');
foreach ([
 'duplicate entries'=>['entry_b_id'=>1], 'cross-event entry'=>['entry_b_id'=>3],
 'unregistered entry'=>['entry_b_id'=>5], 'negative score'=>['score_a'=>-1],
 'oversized score'=>['score_a'=>'4294967296'],
 'invalid sport'=>['sport'=>'football'], 'other requires label'=>['sport'=>'other'],
 'client create version'=>['version'=>1],
] as $label=>$changes) {
 $r=http('POST','/staff/sports',array_replace($payload,$changes,['_token'=>$tabToken]),$tab);
 check($r->getStatusCode()===422 && snapshot()===$before, "$label rejected without mutation");
}
$r=http('PUT','/staff/sports/1',array_replace($payload,['score_a'=>20,'version'=>0,'_token'=>$tabToken]),$tab);
check($r->getStatusCode()===302 && (int)DB::table('sports_matches')->first()->version===1 && (int)DB::table('sports_matches')->first()->score_a===20 && DB::table('sports_matches')->first()->status==='completed', 'saving completes match and increments version');
// Reset only the isolated fixture to exercise the remaining ongoing-match checks.
DB::table('sports_matches')->where('match_id',1)->update(['status'=>'ongoing']);
$before=snapshot();
$r=http('PUT','/staff/sports/1',array_replace($payload,['score_a'=>99,'version'=>0,'_token'=>$tabToken]),$tab);
check($r->getStatusCode()===422 && snapshot()===$before, 'stale update rejected without mutation');
$r=http('PUT','/staff/sports/1',array_replace($private,['version'=>1,'_token'=>$adminToken]),$admin);
check($r->getStatusCode()===422 && snapshot()===$before, 'match cannot be moved to another event');
$r=http('POST','/staff/sports',$private+['_token'=>$adminToken],$admin);
check($r->getStatusCode()===302 && DB::table('sports_matches')->count()===2, 'administrator can create private event match');
$before=snapshot();
$r=http('PUT','/staff/sports/2',array_replace($private,['version'=>0,'score_a'=>99,'_token'=>$tabToken]),$tab);
check($r->getStatusCode()===403 && snapshot()===$before, 'unassigned match update forbidden without mutation');
$listing=http('GET','/staff/sports',[],$tab)->getContent();
check(str_contains($listing,'PublicSportsSentinel') && !str_contains($listing,'PrivateSportsSentinel') && !str_contains($listing,'PRIVATE-A'), 'tabulator listing excludes unassigned event and entries');
check(str_contains($listing, '>PAGEANT</span>') && str_contains($listing, '>Miss Sports</a>') && str_contains($listing, '>Mr. &amp; Ms. ADFC</a>') && str_contains($listing, '>Queen of Asian</a>') && str_contains($listing, '>Volleyball</a>'), 'tabulator sidebar groups pageant links under non-clickable heading');
check(str_contains($adminPage->getContent(), '>PAGEANTS</div>') && str_contains($adminPage->getContent(), '<span class="sidebar-label">Pageant scoring &amp; judges</span>') && !str_contains($adminPage->getContent(), '<span class="sidebar-label">Judges</span>'), 'administrator sidebar has dedicated pageant section');
check(strpos($adminPage->getContent(), '>EVENT SETUP</div>') < strpos($adminPage->getContent(), '>PAGEANTS</div>') && strpos($adminPage->getContent(), '>PAGEANTS</div>') < strpos($adminPage->getContent(), '>SPORTS RESULTS</div>') && !str_contains($adminPage->getContent(), '<span class="sidebar-label">Scores</span>'), 'administrator sidebar separates pageants and sports results without scores link');
check(!str_contains($listing, '>All sports</a>') && str_contains($listing, '>Basketball</a>') && str_contains($listing, '>Volleyball</a>') && str_contains($listing, '>Other sports</a>'), 'tabulator sidebar shows individual sports without All sports');
$volleyball = http('GET','/staff/sports?sport=volleyball',[],$tab)->getContent();
check(!str_contains($volleyball, 'data-game-display') && str_contains($volleyball, 'shows and creates matches for Volleyball only'), 'volleyball navigation filters basketball matches');
DB::table('sports_matches')->insert(['match_id'=>50,'event_id'=>1,'entry_a_id'=>1,'entry_b_id'=>2,'sport'=>'volleyball','status'=>'ongoing','period'=>'Set 2','score_a'=>12,'score_b'=>9,'version'=>0]);
DB::table('sports_matches')->insert(['match_id'=>51,'event_id'=>1,'entry_a_id'=>1,'entry_b_id'=>2,'sport'=>'other','sport_label'=>'Badminton','status'=>'ongoing','version'=>0]);
$volleyball = http('GET','/staff/sports?sport=volleyball',[],$tab)->getContent();
check(str_contains($volleyball,'Volleyball scoreboard for match 50') && str_contains($volleyball,'Set 1') && str_contains($volleyball,'Serving, timeouts and match time are not tracked.') && !str_contains($volleyball,'data-shot-display'), 'volleyball starts at set 1 without basketball clocks');
check(str_contains($volleyball, 'data-current-score="a"') && str_contains($volleyball, 'data-finish-set') && str_contains($volleyball, 'data-set-display="1"') && !str_contains($volleyball, 'type="number" name="sets['), 'volleyball uses current scores and read-only set history');
$adminVolleyball = http('GET','/staff/sports',[],$admin)->getContent();
check(str_contains($adminVolleyball, 'data-current-score="a"') && str_contains($adminVolleyball, 'data-finish-set'), 'admin uses same current-set volleyball controls');
check(str_contains($volleyball, 'scroll horizontally to view all sets') && str_contains(file_get_contents(dirname(__DIR__).'/public/sports-scoreboard.css'), '.staff-sports .volleyball-board .volleyball-sets fieldset.volleyball-set{grid-column:auto;grid-row:auto;'), 'tabulator set history uses horizontal scrollable layout');
check(str_contains($volleyball, 'sports-scoreboard.css') && str_contains($adminVolleyball, 'sports-scoreboard.css') && str_contains($volleyball, 'class="volleyball-set-result"') && str_contains($adminVolleyball, 'class="volleyball-set-result"'), 'admin and tabulator load shared volleyball board and styles');
check(str_contains($volleyball,'ADFC · VOLLEYBALL') && str_contains($volleyball,'HOME · ENTRY A') && str_contains($volleyball,'AWAY · ENTRY B') && !str_contains($volleyball,'<span class="status">ongoing</span>') && !str_contains($volleyball,'name="status"'), 'volleyball scoreboard shows teams without status controls or status badge');
$other = http('GET','/staff/sports?sport=other',[],$tab)->getContent();
check(str_contains($other,'Badminton scoreboard for match 51') && !str_contains($other,'data-game-display'), 'other sport uses generic scoreboard without basketball controls');
$volleyPayload = array_replace($payload,['sport'=>'volleyball','period'=>'Set 3','score_a'=>15,'score_b'=>11,'sets'=>[1=>['a'=>25,'b'=>20],2=>['a'=>19,'b'=>25],3=>['a'=>15,'b'=>11]],'version'=>0,'_token'=>$tabToken]);
$invalidSets = http('PUT','/staff/sports/50',array_replace($volleyPayload,['sets'=>[1=>['a'=>25,'b'=>25]]]),$tab);
check($invalidSets->getStatusCode()===422 && DB::table('competition_volleyball_sets')->where('match_id',50)->count()===0 && DB::table('sports_matches')->where('match_id',50)->value('status')==='ongoing', 'tied set rejected without completing match');
$volleyUpdate = http('PUT','/staff/sports/50',$volleyPayload,$tab);
check($volleyUpdate->getStatusCode()===302 && str_contains($volleyUpdate->headers->get('Location'),'sport=volleyball') && DB::table('sports_matches')->where('match_id',50)->value('period')==='Set 3', 'volleyball current set and score saved and selected view retained');
check(DB::table('competition_volleyball_sets')->where('match_id',50)->count()===3 && str_contains(http('GET','/staff/sports?sport=volleyball',[],$tab)->getContent(),'25 : 20'), 'volleyball sets saved and shown after completion');
DB::table('sports_matches')->whereIn('match_id',[50,51])->delete();
DB::table('competitions')->insert([
 ['event_id'=>3,'event_name'=>'AssignedPageantSentinel','event_category'=>' Pageant ','status'=>'Upcoming','is_published'=>0],
 ['event_id'=>4,'event_name'=>'UnassignedPageantSentinel','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0],
]);
$adminSports = http('GET','/staff/sports',[],$admin)->getContent();
preg_match('~<select name="event_id"[^>]*>.*?</select>~s', $adminSports, $eventSelect);
check(isset($eventSelect[0]) && str_contains($eventSelect[0], 'PublicSportsSentinel') && !str_contains($eventSelect[0], 'AssignedPageantSentinel'), 'sports event selector excludes pageants');
DB::table('competition_entries')->insert([['entry_id'=>20,'event_id'=>3,'entry_code'=>'PAGEANT-A','status'=>'Registered'],['entry_id'=>21,'event_id'=>3,'entry_code'=>'PAGEANT-B','status'=>'Registered']]);
$beforePageantMatch = DB::table('sports_matches')->count();
$pageantMatch = http('POST','/staff/sports',array_replace($payload,['event_id'=>3,'entry_a_id'=>20,'entry_b_id'=>21,'_token'=>$adminToken]),$admin);
check($pageantMatch->getStatusCode()===422 && DB::table('sports_matches')->count()===$beforePageantMatch, 'server rejects pageant match creation');
DB::table('competition_tabulator_assignments')->insert(['event_id'=>3,'user_id'=>2,'record_uuid'=>'temporary-pageant-sport-test']);
$tabPageantMatch = http('POST','/staff/sports',array_replace($payload,['event_id'=>3,'entry_a_id'=>20,'entry_b_id'=>21,'_token'=>$tabToken]),$tab);
check($tabPageantMatch->getStatusCode()===422 && DB::table('sports_matches')->count()===$beforePageantMatch, 'server rejects pageant match for assigned tabulator');
DB::table('competition_tabulator_assignments')->where('record_uuid','temporary-pageant-sport-test')->delete();
$sportsAssignments = http('GET','/staff/assignments?section=sports',[],$admin);
$otherAssignments = http('GET','/staff/assignments?section=other',[],$admin);
check($sportsAssignments->getStatusCode()===200 && !str_contains($sportsAssignments->getContent(), 'AssignedPageantSentinel') && str_contains($sportsAssignments->getContent(), 'Sports: assign a tabulator'), 'sports assignments exclude pageants');
check(!str_contains($sportsAssignments->getContent(), '>Pageant</a>') && str_contains($sportsAssignments->getContent(), '>Sports</a>') && str_contains($sportsAssignments->getContent(), '>Other events</a>'), 'other event assignments omit pageant tab');
check($otherAssignments->getStatusCode()===200 && !str_contains($otherAssignments->getContent(), 'AssignedPageantSentinel') && str_contains($otherAssignments->getContent(), 'Other events: assign a tabulator'), 'other event assignments exclude pageants');
$priorAssignments = DB::table('competition_tabulator_assignments')->count();
$pageantAssignmentResponse = http('POST','/staff/assignments',['event_id'=>3,'user_id'=>2,'_token'=>$adminToken],$admin);
check($pageantAssignmentResponse->getStatusCode()===422 && DB::table('competition_tabulator_assignments')->count()===$priorAssignments, 'general assignment rejects pageant server-side');
DB::table('competition_tabulator_assignments')->insert(['event_id'=>3,'user_id'=>2,'record_uuid'=>'pageant-assignment']);
DB::table('competition_entries')->insert(['entry_id'=>10,'event_id'=>3,'participant_id'=>null,'team_id'=>null,'entry_code'=>'PAGEANT-1','status'=>'Registered']);
DB::table('competition_results')->insert(['entry_id'=>10,'result_status'=>'Provisional','total_score'=>91,'rank_position'=>1]);
$pageants = http('GET','/staff/pageants',[],$tab);
check($pageants->getStatusCode()===200 && str_contains($pageants->getContent(),'AssignedPageantSentinel') && !str_contains($pageants->getContent(),'UnassignedPageantSentinel') && str_contains($pageants->getContent(),'Provisional result'), 'pageant workspace limits data to assigned events and labels provisional results');
DB::table('competitions')->insert([['event_id'=>5,'event_name'=>'Miss Sports','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0], ['event_id'=>6,'event_name'=>'Queen of Asian','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0]]);
DB::table('competitions')->insert(['event_id'=>7,'event_name'=>'Mr. and Ms. Asian','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0]);
DB::table('competition_tabulator_assignments')->insert(['event_id'=>7,'user_id'=>2,'record_uuid'=>'legacy-asian']);
DB::table('competition_participants')->insert([['participant_id'=>21,'student_id'=>21,'first_name'=>'MrCandidate','last_name'=>'One'],['participant_id'=>22,'student_id'=>22,'first_name'=>'MsCandidate','last_name'=>'Two']]);
DB::table('competition_entries')->insert([['entry_id'=>31,'event_id'=>7,'participant_id'=>21,'team_id'=>null,'entry_code'=>'M1','status'=>'Registered'],['entry_id'=>32,'event_id'=>7,'participant_id'=>22,'team_id'=>null,'entry_code'=>'F1','status'=>'Registered']]);
DB::table('competition_pageant_divisions')->insert([['entry_id'=>31,'division'=>'Mr'],['entry_id'=>32,'division'=>'Ms']]);
DB::table('competition_pageant_panel_judges')->insert(['id'=>30,'event_id'=>7,'primary_user_id'=>1,'backup_user_id'=>2,'active_user_id'=>2,'label'=>'Judge Division']);
$adminAlias = http('GET','/admin/pageant-panel?pageant=mr-ms-adfc',[],$admin)->getContent();
$adminCriteria = http('GET','/criteria?pageant=mr-ms-adfc',[],$admin)->getContent();
check(str_contains($adminCriteria,'value="Mr. and Ms. Asian" readonly aria-readonly="true"') && !str_contains($adminCriteria,'<select name="event_id"'), 'admin criteria uses read-only selected event');
$tabAlias = http('GET','/staff/pageants?pageant=mr-ms-adfc',[],$tab)->getContent();
check(str_contains($adminAlias,'Mr. and Ms. Asian') && str_contains($tabAlias,'Mr. and Ms. Asian') && str_contains($tabAlias,'<h1>Mr. &amp; Ms. ADFC</h1>'), 'legacy Asian-named pageant remains available under ADFC label');
DB::table('competition_pageant_panel_judges')->insert(['id'=>1,'event_id'=>5,'primary_user_id'=>1,'backup_user_id'=>2,'active_user_id'=>1,'label'=>'Judge One']);
for ($i=2; $i<=15; $i++) DB::table('competition_pageant_panel_judges')->insert(['id'=>$i,'event_id'=>5,'primary_user_id'=>1,'backup_user_id'=>2,'active_user_id'=>1,'label'=>'Judge '.$i]);
DB::table('competition_pageant_categories')->insert([['id'=>1,'event_id'=>5,'category_order'=>1,'closed_at'=>null],['id'=>2,'event_id'=>5,'category_order'=>2,'closed_at'=>null]]);
Schema::table('competition_pageant_categories', function (Blueprint $t) { $t->string('name')->nullable(); $t->decimal('maximum_score')->nullable(); });
DB::table('competition_pageant_categories')->insert(['id'=>30,'event_id'=>7,'category_order'=>1,'name'=>'Talent','maximum_score'=>100,'closed_at'=>null]);
DB::table('competition_pageant_categories')->where('id',1)->update(['name'=>'Best in Swimsuit','maximum_score'=>100]);
DB::table('competition_pageant_categories')->where('id',2)->update(['name'=>'Best in School Uniform','maximum_score'=>100]);
DB::table('competition_pageant_categories')->where('id',30)->update(['name'=>'Talent','maximum_score'=>100]);
$divisionTab = http('GET','/staff/pageants?pageant=mr-ms-adfc',[],$tab)->getContent();
check(str_contains($divisionTab,'Mr. candidates</h4>') && str_contains($divisionTab,'Ms. candidates</h4>') && str_contains($divisionTab,'pageant-division-grid-split') && str_contains($divisionTab,'MrCandidate') && str_contains($divisionTab,'MsCandidate') && str_contains($divisionTab,'Save Mr. scores') && str_contains($divisionTab,'Save Ms. scores'), 'tabulator has independently submitted side-by-side division sheets');
DB::table('competition_pageant_categories')->where('id',30)->update(['closed_at'=>now()]);
$finishedPage = http('GET','/staff/pageants?pageant=mr-ms-adfc',[],$tab)->getContent();
check(!str_contains($finishedPage,'Judge Division') && !str_contains($finishedPage,'MrCandidate') && str_contains($finishedPage,'No Mr. &amp; Ms. ADFC events or judge assignments are assigned to you.'), 'fully scored event disappears from tabulator workspace');
DB::table('competition_pageant_categories')->where('id',30)->update(['closed_at'=>null]);
$photoTableWasMissing = !Schema::hasTable('competition_participant_photos');
if ($photoTableWasMissing) Schema::create('competition_participant_photos', function (Blueprint $t) { $t->integer('participant_id')->primary(); $t->string('filename'); $t->boolean('is_public')->default(false); });
DB::table('competition_participant_photos')->insert(['participant_id'=>21, 'filename'=>str_repeat('a',32).'.jpg', 'is_public'=>false]);
$divisionAdmin = http('GET','/admin/pageant-panel?pageant=mr-ms-adfc',[],$admin)->getContent();
check(str_contains($divisionAdmin,'Talent — Mr.</caption>') && str_contains($divisionAdmin,'Talent — Ms.</caption>') && str_contains($divisionAdmin,'MrCandidate') && str_contains($divisionAdmin,'MsCandidate'), 'admin has separate Mr and Ms score tables');
check(str_contains($divisionAdmin, '/admin/participants/21/photo') && !str_contains($divisionAdmin, '/admin/participants/22/photo') && str_contains($divisionAdmin, 'No photo'), 'admin score table shows private candidate photo and missing-photo placeholder');
check(str_contains($divisionAdmin, 'data-candidate-photo') && str_contains($divisionAdmin, 'data-photo-dialog') && str_contains($divisionAdmin, 'View photo of MrCandidate One'), 'candidate photo has accessible modal trigger and dialog');
DB::table('competition_participant_photos')->where('participant_id',21)->delete();
if ($photoTableWasMissing) Schema::drop('competition_participant_photos');
check(str_contains($divisionAdmin,'class="pageant-live-container"') && !str_contains($divisionAdmin,'pageant-live-container-split'), 'admin division tables stack vertically');
DB::table('competition_pageant_panel_judges')->where('id',1)->update(['active_user_id'=>2]);
$categoryStatus = http('GET','/staff/pageant-judges/1/current-category',[],$tab);
check($categoryStatus->getStatusCode()===200 && json_decode($categoryStatus->getContent(),true)['category_id']===1 && str_contains($categoryStatus->headers->get('Cache-Control'),'no-store'), 'assigned tabulator can check current category');
check(http('GET','/staff/pageant-judges/2/current-category',[],$tab)->getStatusCode()===403 && http('GET','/staff/pageant-judges/1/current-category',[],$admin)->getStatusCode()===403, 'category watch restricted to active assigned tabulator');
DB::table('competition_pageant_panel_judges')->where('id',1)->update(['active_user_id'=>1]);
$panelPage=http('GET','/admin/pageant-panel?pageant=miss-sports',[],$admin)->getContent();
check(str_contains($panelPage, '<h1>Pageants</h1>') && str_contains($panelPage, 'Mr. &amp; Ms. ADFC'), 'pageant title and named navigation displayed');
check((bool)preg_match('~<input type="text" value="Miss Sports" readonly aria-readonly="true">~', $panelPage) && !str_contains($panelPage,'<select name="event_id"'), 'judge form shows selected pageant read-only');
$tamperedJudge = http('POST','/admin/pageant-panel?pageant=miss-sports',['event_id'=>6,'label'=>'Mismatch','primary_user_id'=>1,'backup_user_id'=>2,'_token'=>$adminToken],$admin);
check($tamperedJudge->getStatusCode()===422 && !DB::table('competition_pageant_panel_judges')->where('label','Mismatch')->exists(), 'judge submission cannot select another pageant');
DB::table('competitions')->insert(['event_id'=>8,'event_name'=>'Miss Sports','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0]);
$ambiguousPanel = http('GET','/admin/pageant-panel?pageant=miss-sports',[],$admin)->getContent();
check(str_contains($ambiguousPanel,'Choose an edition') && str_contains($ambiguousPanel,'Select an edition') && !str_contains($ambiguousPanel,'name="event_id" value="5"'), 'multiple editions require explicit selection');
DB::table('competitions')->where('event_id',8)->delete();
DB::table('competitions')->insert(['event_id'=>9,'event_name'=>'Mr. & Ms. ADFC 2026','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0]);
DB::table('competitions')->insert(['event_id'=>10,'event_name'=>'Mr. & Ms. ADFC 2027','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>0]);
$editionChooser = http('GET','/admin/pageant-panel?pageant=mr-ms-adfc',[],$admin)->getContent();
check(str_contains($editionChooser,'Mr. &amp; Ms. ADFC 2026') && str_contains($editionChooser,'Mr. &amp; Ms. ADFC 2027') && str_contains($editionChooser,'Mr. and Ms. Asian') && str_contains($editionChooser,'Select an edition'), 'yearly pageants appear as separate editions');
$editionPage = http('GET','/admin/pageant-panel?pageant=mr-ms-adfc&event=9',[],$admin)->getContent();
check(str_contains($editionPage,'value="Mr. &amp; Ms. ADFC 2026" readonly') && !str_contains($editionPage,'Judge Division'), 'selected edition isolates judge panel');
check(http('GET','/admin/pageant-panel?pageant=miss-sports&event=9',[],$admin)->getStatusCode()===404, 'cross-pageant edition selection rejected');
$editionCriteria = http('GET','/criteria?pageant=mr-ms-adfc&event=9',[],$admin)->getContent();
check(str_contains($editionCriteria,'value="Mr. &amp; Ms. ADFC 2026" readonly'), 'criteria selects yearly edition');
DB::table('user_access_roles')->insert(['user_id'=>4,'role_id'=>2,'module_code'=>'event']);
$yearJudge = http('POST','/admin/pageant-panel?pageant=mr-ms-adfc',['event_id'=>9,'label'=>'2026 Judge admin','primary_user_id'=>4,'backup_user_id'=>2,'_token'=>$adminToken],$admin);
check($yearJudge->getStatusCode()===302 && DB::table('competition_pageant_panel_judges')->where('event_id',9)->where('label','2026 Judge admin')->exists(), 'judge can be assigned to selected yearly edition');
DB::table('competition_pageant_panel_judges')->insert(['id'=>40,'event_id'=>9,'primary_user_id'=>1,'backup_user_id'=>2,'active_user_id'=>2,'label'=>'2026 Judge']);
$yearTab = http('GET','/staff/pageants?pageant=mr-ms-adfc',[],$tab)->getContent();
check(str_contains($yearTab,'Mr. &amp; Ms. ADFC 2026') && str_contains($yearTab,'2026 Judge'), 'assigned tabulator sees yearly pageant');
check(App\Support\PageantNames::is('Mr. & Ms. ADFC 2026','mr-ms-adfc') && !App\Support\PageantNames::is('Mr. & Ms. ADFC 2026 Extra','mr-ms-adfc') && !App\Support\PageantNames::is('Mr. & Ms. ADFC 20XX','mr-ms-adfc'), 'year suffix recognition rejects unrelated names');
check((bool) preg_match('~<details id="pageant-judge-1" data-save-anchor class="pageant-judge">\s*<summary[^>]*>.*?Judge One.*?</summary>.*?Save label.*?Activate backup.*?Remove judge.*?</details>~s', $panelPage), 'judge actions are in a collapsed native details row');
check(str_contains($panelPage,'<caption>Best in Swimsuit</caption>') && !str_contains($panelPage,'<caption>Best in School Uniform</caption>') && str_contains($panelPage,'Production number') && str_contains($panelPage,'Candidate name'), 'only current category table appears with candidate columns');
check(substr_count($panelPage, 'class="pageant-judge-score"') === 15 && str_contains($panelPage, 'Judge 15 score') && str_contains($panelPage, 'Scroll horizontally to see all judge scores'), 'score table renders all 15 judges with scrolling guidance');
$live = http('GET','/admin/pageant-categories/1/live-scores',[],$admin);
check($live->getStatusCode()===200 && json_decode($live->getContent(),true)['current']===true && str_contains($live->headers->get('Cache-Control'),'no-store'), 'administrator can fetch uncached current scores');
check(http('GET','/admin/pageant-categories/1/live-scores',[],$tab)->getStatusCode()!==200 && http('GET','/admin/pageant-categories/1/live-scores',[],$anon)->getStatusCode()!==200, 'live scores restricted to administrators');
check(http('GET','/admin/pageants/5/score-report',[],$tab)->getStatusCode()!==200 && http('GET','/admin/pageants/5/score-report',[],$anon)->getStatusCode()!==200, 'score report restricted to administrators');
check(http('GET','/admin/pageants/5/final-review',[],$tab)->getStatusCode()!==200 && http('GET','/admin/pageants/5/final-review',[],$anon)->getStatusCode()!==200, 'final review restricted to administrators');
check(http('GET','/admin/pageant-categories/1/summary',[],$tab)->getStatusCode()!==200 && http('GET','/admin/pageant-categories/1/summary',[],$anon)->getStatusCode()!==200, 'category average review restricted to administrators');
DB::table('competition_pageant_categories')->where('id',1)->update(['closed_at'=>now()]);
DB::table('competition_pageant_panel_judges')->where('id',1)->update(['active_user_id'=>2]);
check(json_decode(http('GET','/staff/pageant-judges/1/current-category',[],$tab)->getContent(),true)['category_id']===2, 'tabulator category check detects administrator progression');
check(json_decode(http('GET','/admin/pageant-categories/1/live-scores',[],$admin)->getContent(),true)['current']===false, 'live scores report category no longer current');
$panelPage=http('GET','/admin/pageant-panel?pageant=miss-sports',[],$admin)->getContent();
check(str_contains($panelPage,'<caption>Best in School Uniform</caption>') && !str_contains($panelPage,'<caption>Best in Swimsuit</caption>'), 'next category table appears after prior category saved');
DB::table('competition_tabulator_assignments')->insert([['event_id'=>5,'user_id'=>2,'record_uuid'=>'miss-sports-assignment'],['event_id'=>6,'user_id'=>2,'record_uuid'=>'queen-assignment']]);
$queenAdmin = http('GET','/admin/pageant-panel?pageant=queen-asian',[],$admin)->getContent();
$queenTab = http('GET','/staff/pageants?pageant=queen-asian',[],$tab)->getContent();
check(str_contains($queenAdmin,'Queen of Asian') && str_contains($queenTab,'Queen of Asian') && str_contains($queenTab,'<h1>Queen of Asian</h1>'), 'Queen of Asian remains accessible under its correct name');
$selected = http('GET','/staff/pageants?pageant=miss-sports',[],$tab);
check($selected->getStatusCode()===200 && str_contains($selected->getContent(),'<h1>Miss Sports</h1>') && !str_contains($selected->getContent(),'AssignedPageantSentinel') && !str_contains($selected->getContent(),'queen-assignment'), 'pageant selection scopes assigned events');
check(http('GET','/staff/pageants?pageant=unknown',[],$tab)->getStatusCode()===404, 'unknown pageant selector rejected');
check(http('GET','/staff/pageants',[],$anon)->getStatusCode()!==200 && http('GET','/staff/pageants',[],$admin)->getStatusCode()===403, 'pageant workspace restricted to tabulators');
preg_match('~<form[^>]*data-sports-create.*?</form>~s', $listing, $createForm);
check(isset($createForm[0]) && !str_contains($createForm[0], 'name="period"') && !str_contains($createForm[0], 'name="score_a"') && !str_contains($createForm[0], 'name="score_b"'), 'match creation does not request scores or period');
check(isset($createForm[0]) && !str_contains($createForm[0], 'value="completed"'), 'completed status unavailable when creating match');
check(str_contains($listing, 'data-clock-input') && str_contains($listing, 'data-shot-display') && str_contains($listing, 'not saved or shared'), 'scoreboard exposes clearly local clock controls');
check(str_contains($listing, 'data-clock-reset') && str_contains($listing, 'data-shot-reset') && !str_contains($listing, 'basketball-clock-controls') && str_contains($listing, 'Ready to finish?'), 'basketball clocks have inline controls and completion is distinct');
preg_match('~<div class="saved-scoreboard".*?</div>\s*</div>\s*</div>~s', $listing, $savedBoard);
check(str_contains($listing, 'value="20"') && str_contains($listing, 'value="8"') && str_contains($listing, 'Q1 (previously saved)'), 'scoreboard displays persisted scores and period');
check(str_contains($listing, 'main-score-input') && str_contains($listing, 'value="OT"') && str_contains($listing, 'value="All quarters"') && !str_contains($listing, 'Update match #'), 'scoreboard provides direct score inputs and period selection');
// Status changes after creation must be diagnosed without changing stored scores or results.
foreach (['Withdrawn', 'Disqualified'] as $status) {
 DB::table('competition_entries')->where('entry_id', 1)->update(['status'=>$status]);
 $before=snapshot();
 $listing=http('GET','/staff/sports',[],$tab)->getContent();
 preg_match('~<article[^>]*class="panel match-card">.*?</article>~s', $listing, $card);
 preg_match('~<select name="entry_a_id".*?</select>~s', $listing, $select);
 check(isset($card[0]) && str_contains($card[0], 'PUBLIC-A') && str_contains($card[0], $status) && (bool) preg_match('~name="score_a"[^>]*disabled~', $card[0]), "$status match shows label and disabled update");
 check(isset($select[0]) && !str_contains($select[0], 'PUBLIC-A') && str_contains($select[0], 'PUBLIC-B'), "$status entry excluded from create select");
 $r=http('PUT','/staff/sports/1',array_replace($payload,['score_a'=>99,'version'=>1,'_token'=>$tabToken]),$tab);
 check($r->getStatusCode()===422 && snapshot()===$before, "$status update rejected without mutation");
}
DB::table('competition_entries')->where('entry_id', 1)->update(['status'=>'Registered']);
$listing=http('GET','/staff/sports',[],$tab)->getContent();
preg_match('~<article[^>]*class="panel match-card">.*?</article>~s', $listing, $card);
check(isset($card[0]) && !(bool) preg_match('~name="score_a"[^>]*disabled~', $card[0]) && !str_contains($card[0], 'Match updates are unavailable'), 'restored registration enables update');
$r=http('PUT','/staff/sports/1',array_replace($payload,['score_a'=>31,'score_b'=>24,'status'=>'completed','version'=>1,'_token'=>$tabToken]),$tab);
check($r->getStatusCode()===302 && DB::table('sports_matches')->where('match_id',1)->value('status')==='completed' && (int) DB::table('sports_matches')->where('match_id',1)->value('score_a')===31, 'completion saves final scores');
$listing=http('GET','/staff/sports',[],$tab)->getContent();
preg_match('~<article[^>]*class="panel match-card">.*?</article>~s', $listing, $card);
check(isset($card[0]) && str_contains($card[0], 'Match completed') && !str_contains($card[0], 'class="match-update"') && str_contains($card[0], '>31</b>'), 'completed match shows saved scoreboard without edit form');
$before=snapshot();
foreach ([$tab, $admin] as $session) {
 $token = $session === $tab ? $tabToken : $adminToken;
 $r=http('PUT','/staff/sports/1',array_replace($payload,['score_a'=>99,'status'=>'ongoing','version'=>2,'_token'=>$token]),$session);
 check($r->getStatusCode()===422 && snapshot()===$before, 'completed match rejects updates without mutation');
}
$r=http('PUT','/staff/sports/1',array_replace($payload,['version'=>1,'_token'=>$tabToken]),$tab);
check($r->getStatusCode()===422 && snapshot()===$before, 'stale request cannot reopen completed match');
$home=http('GET','/',[],$anon); $detail=http('GET','/events/1',[],$anon);
check($home->getStatusCode()===200 && str_contains($home->getContent(),'PUBLIC-A') && !str_contains($home->getContent(),'PRIVATE-A'), 'public home shows published match but not private match');
check($detail->getStatusCode()===200 && str_contains($detail->getContent(),'PUBLIC-A') && !str_contains($detail->getContent(),'PRIVATE-A'), 'event detail scopes sports matches');
check(http('GET','/events/2',[],$anon)->getStatusCode()===404, 'private event detail inaccessible');
DB::table('competitions')->where('event_id',1)->update(['is_published'=>0]);
check(!str_contains(http('GET','/',[],$anon)->getContent(),'PUBLIC-A'), 'withdrawal removes match from public home');
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);
