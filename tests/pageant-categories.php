<?php

require __DIR__.'/pageant-panel.php';

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpKernel\Exception\HttpException;

Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->integer('student_id')->nullable(); $t->string('first_name'); $t->string('last_name'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('status'); $t->string('entry_code'); });
(require dirname(__DIR__).'/database/migrations/2026_11_19_000007_create_competition_pageant_divisions.php')->up();
(require dirname(__DIR__).'/database/migrations/2026_11_19_000008_create_competition_pageant_division_sheet_locks.php')->up();
(require dirname(__DIR__).'/database/migrations/2026_11_19_000009_create_competition_pageant_candidate_profiles.php')->up();
(require dirname(__DIR__).'/database/migrations/2026_11_19_000003_create_competition_pageant_category_rosters.php')->up();
DB::table('competition_participants')->insert(['participant_id'=>1,'student_id'=>7,'first_name'=>'Candidate','last_name'=>'One']);
DB::table('competition_entries')->insert(['entry_id'=>1,'event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered','entry_code'=>'001']);
DB::table('competition_participants')->insert(['participant_id'=>2,'student_id'=>8,'first_name'=>'Candidate','last_name'=>'Two']);
DB::table('competition_entries')->insert(['entry_id'=>2,'event_id'=>1,'participant_id'=>2,'team_id'=>null,'status'=>'Registered','entry_code'=>'002']);
$panel = new App\Http\Controllers\PageantPanelController();
$panel->store(Request::create('/?pageant=miss-sports', 'POST', ['event_id'=>1,'label'=>'Judge 2','primary_user_id'=>1,'backup_user_id'=>2]));
$judge = DB::table('competition_pageant_panel_judges')->whereNull('deleted_at')->first();
$controller = new App\Http\Controllers\PageantCategoryController();
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Mr. & Ms. ADFC']);
try { $controller->setup(Request::create('/', 'POST'), 1); throw new RuntimeException('Incomplete pageant setup accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['setup'])) throw $e; }
if (DB::table('competition_pageant_categories')->exists()) throw new RuntimeException('Incomplete setup created categories');
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Miss Sports']);
(require dirname(__DIR__).'/database/migrations/2026_12_11_000001_create_pageant_combined_methods.php')->up();
try { $controller->setup(Request::create('/', 'POST'), 1); throw new RuntimeException('Missing scoring system accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['setup'])) throw $e; }
$settingsSession = app('session.store'); $settingsSession->start(); $settingsSession->put('admin_id', 3);
$settingsRequest = Request::create('/', 'POST', ['method'=>'points']); $settingsRequest->setLaravelSession($settingsSession);
(new App\Http\Controllers\PageantCombinedSettingsController())->update($settingsRequest, 1);
if (App\Support\PageantCombinedSettings::method(1) !== 'points') throw new RuntimeException('Scoring system not saved');
try { $controller->setup(Request::create('/', 'POST'), 1); throw new RuntimeException('Missing candidate profiles accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['setup'])) throw $e; }
$profileController = new App\Http\Controllers\PageantCandidateProfileController();
foreach ([1=>'Ms. Computer Studies', 2=>'Ms. Engineering'] as $id=>$name) { $r = Request::create('/', 'PUT', ['production_number'=>$id, 'display_name'=>$name]); $r->setLaravelSession($settingsSession); $profileController->update($r, $id); }
$duplicateName = Request::create('/', 'PUT', ['production_number'=>2, 'display_name'=>'Ms. Computer Studies']); $duplicateName->setLaravelSession($settingsSession);
try { $profileController->update($duplicateName, 2); throw new RuntimeException('Duplicate Miss Sports name accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['display_name'])) throw $e; }
$invalid = Request::create('/', 'PUT', ['production_number'=>2, 'display_name'=>'Custom name']); $invalid->setLaravelSession($settingsSession);
try { $profileController->update($invalid, 2); throw new RuntimeException('Invalid Miss Sports display name accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['display_name'])) throw $e; }
$duplicate = Request::create('/', 'PUT', ['production_number'=>1, 'display_name'=>'Ms. Engineering']); $duplicate->setLaravelSession($settingsSession);
try { $profileController->update($duplicate, 2); throw new RuntimeException('Duplicate production number accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['production_number'])) throw $e; }
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Queen of Asian']);
$custom = Request::create('/', 'PUT', ['production_number'=>2, 'display_name'=>'Custom Queen Name']); $custom->setLaravelSession($settingsSession); $profileController->update($custom, 2);
$customDuplicate = Request::create('/', 'PUT', ['production_number'=>1, 'display_name'=>'  custom queen name  ']); $customDuplicate->setLaravelSession($settingsSession);
try { $profileController->update($customDuplicate, 1); throw new RuntimeException('Duplicate Queen name accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['display_name'])) throw $e; }
DB::table('competition_pageant_candidate_profiles')->where('entry_id',1)->update(['display_name'=>' CUSTOM QUEEN NAME ']);
if (!str_contains(implode(' ', App\Support\PageantSetup::missing(DB::table('competitions')->where('event_id',1)->first())), 'unique display name')) throw new RuntimeException('Existing duplicate not flagged');
DB::table('competition_pageant_candidate_profiles')->where('entry_id',1)->update(['display_name'=>'Ms. Computer Studies']);
if (App\Support\PageantSetup::missing(DB::table('competitions')->where('event_id',1)->first())) throw new RuntimeException('Queen candidate setup not recognized');
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Miss Sports']);
foreach (['Best in Swimsuit','Best in School Uniform','Best in Talent','Best in Evening Gown'] as $index => $name) DB::table('competition_criteria')->insert(['event_id'=>1,'criterion_name'=>$name,'display_order'=>$index + 1,'weight_percentage'=>25,'maximum_score'=>[100,50,20,10][$index]]);
DB::table('competition_criteria')->where('criterion_name','Best in Talent')->update(['weight_percentage'=>10]);
try { $controller->setup(Request::create('/', 'POST'), 1); throw new RuntimeException('Invalid criteria weight accepted'); } catch (ValidationException $e) {}
if (DB::table('competition_pageant_categories')->count() !== 0) throw new RuntimeException('Invalid setup partially saved');
DB::table('competition_criteria')->where('criterion_name','Best in Talent')->update(['weight_percentage'=>25]);
$controller->setup(Request::create('/', 'POST'), 1);
$categories = DB::table('competition_pageant_categories')->orderBy('category_order')->get();
if ($categories->count() !== 4 || $categories[0]->name !== 'Best in Swimsuit') throw new RuntimeException('Categories not configured');
if (DB::table('competition_pageant_category_weights')->count() !== 4) throw new RuntimeException('Criteria weights not linked');
$session = app('session.store'); $session->start(); $session->put('admin_id', 3);
$admin = Request::create('/', 'POST'); $admin->setLaravelSession($session);
try { $controller->close($admin, $categories[0]->id); throw new RuntimeException('Incomplete category closed'); } catch (ValidationException $e) {}
$makeScore = function ($user, $score, $categoryId = 1, $version = null) use ($judge) { $existing = DB::table('competition_pageant_category_scores')->where('category_id', $categoryId)->where('judge_id', $judge->id)->get(); $r = Request::create('/', 'POST', ['judge_id'=>$judge->id,'scores'=>[1=>$score,2=>$score], 'sheet_version'=>$version ?? App\Support\PageantScoreSheet::fingerprint($existing)]); $r->attributes->set('staffUser', (object)['user_id'=>$user,'role'=>'Tabulator']); return $r; };
try { $controller->score($makeScore(2, 9), $categories[0]->id); throw new RuntimeException('Inactive backup accepted'); } catch (HttpException $e) { if ($e->getStatusCode() !== 403) throw $e; }
try { $controller->score($makeScore(1, 9), $categories[1]->id); throw new RuntimeException('Future category accepted'); } catch (ValidationException $e) {}
$emptyVersion = App\Support\PageantScoreSheet::fingerprint(collect());
$controller->score($makeScore(1, 90), $categories[0]->id);
try { (new App\Http\Controllers\PageantCombinedSettingsController())->update($settingsRequest, 1); throw new RuntimeException('Started scoring system changed'); } catch (ValidationException $e) { if (!isset($e->errors()['method'])) throw $e; }
DB::table('competition_pageant_combined_methods')->where('event_id', 1)->delete();
try { $controller->score($makeScore(1, 90), $categories[0]->id); throw new RuntimeException('Missing method allowed scoring'); } catch (ValidationException $e) { if (!isset($e->errors()['setup'])) throw $e; }
try { (new App\Http\Controllers\PageantCombinedSettingsController())->update($settingsRequest, 1); throw new RuntimeException('Started event without method changed'); } catch (ValidationException $e) { if (!isset($e->errors()['method'])) throw $e; }
DB::table('competition_pageant_combined_methods')->insert(['event_id'=>1,'method'=>'points','updated_by'=>3,'updated_at'=>now()]);
if (DB::table('competition_pageant_category_scores')->where('category_id',$categories[0]->id)->count() !== 2) throw new RuntimeException('All candidate scores not saved');
try { $controller->score($makeScore(1, 91, $categories[0]->id, $emptyVersion), $categories[0]->id); throw new RuntimeException('Stale sheet accepted'); } catch (ValidationException $e) {}
$controller->score($makeScore(1, 91, $categories[0]->id), $categories[0]->id);
if ((float) DB::table('competition_pageant_category_scores')->where('category_id',$categories[0]->id)->value('score') !== 91.0) throw new RuntimeException('Open category edit not saved');
$audit = DB::table('competition_pageant_score_audit')->whereNotNull('previous_score')->first();
if (!$audit || (float) $audit->previous_score !== 90.0 || (float) $audit->new_score !== 91.0 || $audit->changed_by != 1) throw new RuntimeException('Score edit audit missing');
$controller->close($admin, $categories[0]->id);
try { $controller->score($makeScore(1, 92, $categories[0]->id), $categories[0]->id); throw new RuntimeException('Closed category edited'); } catch (ValidationException $e) {}
$takeover = Request::create('/', 'POST', ['reason'=>'Emergency']); $takeover->setLaravelSession($session);
$panel->activate($takeover, $judge->id);
try { $controller->score($makeScore(1, 40), $categories[1]->id); throw new RuntimeException('Former primary accepted'); } catch (HttpException $e) { if ($e->getStatusCode() !== 403) throw $e; }
$controller->score($makeScore(2, 40, $categories[1]->id), $categories[1]->id);
if (DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->value('recorded_by') != 2) throw new RuntimeException('Backup score not attributed');
(require dirname(__DIR__).'/database/migrations/2026_11_19_000004_create_competition_pageant_sheet_locks.php')->up();
$lock = Request::create('/', 'POST', ['judge_id'=>$judge->id, 'sheet_version'=>App\Support\PageantScoreSheet::fingerprint(DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->where('judge_id',$judge->id)->get())]);
$lock->attributes->set('staffUser', (object)['user_id'=>2,'role'=>'Tabulator']);
$controller->lockSheet($lock, $categories[1]->id);
if (!DB::table('competition_pageant_sheet_locks')->where('category_id',$categories[1]->id)->where('locked_by',2)->exists()) throw new RuntimeException('Sheet not locked');
try { $controller->score($makeScore(2, 41, $categories[1]->id), $categories[1]->id); throw new RuntimeException('Locked sheet edited'); } catch (ValidationException $e) {}
try { $controller->lockSheet($lock, $categories[1]->id); throw new RuntimeException('Sheet locked twice'); } catch (ValidationException $e) {}
(require dirname(__DIR__).'/database/migrations/2026_11_19_000005_create_competition_pageant_sheet_unlocks.php')->up();
$unlock = Request::create('/', 'POST', ['judge_id'=>$judge->id,'reason'=>'Correction requested']); $unlock->setLaravelSession($session);
$controller->unlockSheet($unlock, $categories[1]->id);
if (DB::table('competition_pageant_sheet_locks')->exists() || DB::table('competition_pageant_sheet_unlocks')->value('reason') !== 'Correction requested') throw new RuntimeException('Unlock not audited');
$controller->score($makeScore(2, 41, $categories[1]->id), $categories[1]->id);
try { $controller->unlockSheet($unlock, $categories[0]->id); throw new RuntimeException('Closed category unlocked'); } catch (ValidationException $e) {}
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Mr. & Ms. ADFC']);
DB::table('competition_pageant_candidate_profiles')->delete();
DB::table('competition_pageant_divisions')->insert([['entry_id'=>1,'division'=>'Mr','assigned_by'=>3,'assigned_at'=>now()],['entry_id'=>2,'division'=>'Ms','assigned_by'=>3,'assigned_at'=>now()]]);
Schema::create('competition_pageant_top_six_methods', function (Blueprint $t) { $t->integer('event_id')->primary(); $t->string('method'); });
Schema::create('competition_pageant_top_six_order', fn (Blueprint $t) => $t->integer('event_id'));
Schema::create('competition_pageant_top_six_tie_decisions', fn (Blueprint $t) => $t->integer('event_id'));
try { $controller->score($makeScore(2, 41, $categories[1]->id), $categories[1]->id); throw new RuntimeException('Incomplete setup accepted'); } catch (ValidationException $e) { if (!$e->errors()['setup']) throw $e; }
DB::table('competition_pageant_top_six_methods')->insert(['event_id'=>1, 'method'=>'percentage']);
DB::table('competition_pageant_candidate_profiles')->insert([['entry_id'=>1,'event_id'=>1,'division'=>'Mr','production_number'=>1,'display_name'=>'Mr. Engineering','updated_by'=>3,'updated_at'=>now()],['entry_id'=>2,'event_id'=>1,'division'=>'Ms','production_number'=>1,'display_name'=>'Ms. Engineering','updated_by'=>3,'updated_at'=>now()]]);
$makeDivision = function ($division, $entry, $value) use ($judge, $categories) {
    $scores=DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->where('judge_id',$judge->id)->where('entry_id',$entry)->get();
    $r=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>$division,'scores'=>[$entry=>$value],'sheet_version'=>App\Support\PageantScoreSheet::fingerprint($scores)]);
    $r->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']); return $r;
};
$controller->score($makeDivision('Mr',1,42),$categories[1]->id);
if ((float)DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->where('entry_id',2)->value('score') !== 41.0) throw new RuntimeException('Mr submission changed Ms score');
$mrScores=DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->where('entry_id',1)->get();
$mrLock=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>'Mr','sheet_version'=>App\Support\PageantScoreSheet::fingerprint($mrScores)]); $mrLock->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']);
$controller->lockSheet($mrLock,$categories[1]->id);
try { $controller->score($makeDivision('Mr',1,43),$categories[1]->id); throw new RuntimeException('Locked Mr sheet edited'); } catch (ValidationException $e) {}
$controller->score($makeDivision('Ms',2,44),$categories[1]->id);
if ((float)DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->where('entry_id',2)->value('score') !== 44.0) throw new RuntimeException('Ms sheet blocked by Mr lock');
$mrUnlock=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>'Mr','reason'=>'Correction']); $mrUnlock->setLaravelSession($session);
$controller->unlockSheet($mrUnlock,$categories[1]->id);
if (DB::table('competition_pageant_division_unlocks')->where('division','Mr')->value('reason') !== 'Correction') throw new RuntimeException('Division unlock not recorded');
$controller->score($makeDivision('Mr',1,43),$categories[1]->id);
try { $controller->close($admin,$categories[1]->id); throw new RuntimeException('Category closed without both division locks'); } catch (ValidationException $e) {}
foreach (['Mr'=>1,'Ms'=>2] as $division=>$entry) {
    $scores=DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->where('judge_id',$judge->id)->where('entry_id',$entry)->get();
    $r=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>$division,'sheet_version'=>App\Support\PageantScoreSheet::fingerprint($scores)]); $r->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']); $controller->lockSheet($r,$categories[1]->id);
}
$controller->close($admin,$categories[1]->id);
if (!DB::table('competition_pageant_categories')->where('id',$categories[1]->id)->value('closed_at')) throw new RuntimeException('Both division sheets did not allow progression');
// Restore only the isolated fixture for tests that exercise the earlier open-category state.
DB::table('competition_pageant_category_roster_entries')->where('category_id',$categories[1]->id)->delete();
DB::table('competition_pageant_category_roster_judges')->where('category_id',$categories[1]->id)->delete();
DB::table('competition_pageant_category_rosters')->where('category_id',$categories[1]->id)->delete();
DB::table('competition_pageant_categories')->where('id',$categories[1]->id)->update(['closed_at'=>null,'closed_by'=>null]);
DB::table('competition_pageant_candidate_profiles')->delete();
Schema::drop('competition_pageant_top_six_tie_decisions');
Schema::drop('competition_pageant_top_six_order');
Schema::drop('competition_pageant_top_six_methods');
echo "PASS sequential categories, completeness, authorization, duplicate protection and takeover\n";