<?php

require __DIR__.'/pageant-panel.php';

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpKernel\Exception\HttpException;

Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->integer('student_id')->nullable(); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('status'); });
DB::table('competition_participants')->insert(['participant_id'=>1,'student_id'=>7]);
DB::table('competition_entries')->insert(['entry_id'=>1,'event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered']);
DB::table('competition_participants')->insert(['participant_id'=>2,'student_id'=>8]);
DB::table('competition_entries')->insert(['entry_id'=>2,'event_id'=>1,'participant_id'=>2,'team_id'=>null,'status'=>'Registered']);
$panel = new App\Http\Controllers\PageantPanelController();
$panel->store(Request::create('/', 'POST', ['event_id'=>1,'label'=>'Judge 2','primary_user_id'=>1,'backup_user_id'=>2]));
$judge = DB::table('competition_pageant_panel_judges')->whereNull('deleted_at')->first();
$controller = new App\Http\Controllers\PageantCategoryController();
$controller->setup(Request::create('/', 'POST', ['maximums'=>[100,50,20,10]]), 1);
$categories = DB::table('competition_pageant_categories')->orderBy('category_order')->get();
if ($categories->count() !== 4 || $categories[0]->name !== 'Best in Swimsuit') throw new RuntimeException('Categories not configured');
$session = app('session.store'); $session->start(); $session->put('admin_id', 3);
$admin = Request::create('/', 'POST'); $admin->setLaravelSession($session);
try { $controller->close($admin, $categories[0]->id); throw new RuntimeException('Incomplete category closed'); } catch (ValidationException $e) {}
$makeScore = function ($user, $score, $categoryId = 1, $version = null) use ($judge) { $existing = DB::table('competition_pageant_category_scores')->where('category_id', $categoryId)->where('judge_id', $judge->id)->get(); $r = Request::create('/', 'POST', ['judge_id'=>$judge->id,'scores'=>[1=>$score,2=>$score], 'sheet_version'=>$version ?? App\Support\PageantScoreSheet::fingerprint($existing)]); $r->attributes->set('staffUser', (object)['user_id'=>$user,'role'=>'Tabulator']); return $r; };
try { $controller->score($makeScore(2, 9), $categories[0]->id); throw new RuntimeException('Inactive backup accepted'); } catch (HttpException $e) { if ($e->getStatusCode() !== 403) throw $e; }
try { $controller->score($makeScore(1, 9), $categories[1]->id); throw new RuntimeException('Future category accepted'); } catch (ValidationException $e) {}
$emptyVersion = App\Support\PageantScoreSheet::fingerprint(collect());
$controller->score($makeScore(1, 90), $categories[0]->id);
if (DB::table('competition_pageant_category_scores')->where('category_id',$categories[0]->id)->count() !== 2) throw new RuntimeException('All candidate scores not saved');
try { $controller->score($makeScore(1, 91, $categories[0]->id, $emptyVersion), $categories[0]->id); throw new RuntimeException('Stale sheet accepted'); } catch (ValidationException $e) {}
$controller->score($makeScore(1, 91, $categories[0]->id), $categories[0]->id);
if ((float) DB::table('competition_pageant_category_scores')->where('category_id',$categories[0]->id)->value('score') !== 91.0) throw new RuntimeException('Open category edit not saved');
$controller->close($admin, $categories[0]->id);
try { $controller->score($makeScore(1, 92, $categories[0]->id), $categories[0]->id); throw new RuntimeException('Closed category edited'); } catch (ValidationException $e) {}
$takeover = Request::create('/', 'POST', ['reason'=>'Emergency']); $takeover->setLaravelSession($session);
$panel->activate($takeover, $judge->id);
try { $controller->score($makeScore(1, 40), $categories[1]->id); throw new RuntimeException('Former primary accepted'); } catch (HttpException $e) { if ($e->getStatusCode() !== 403) throw $e; }
$controller->score($makeScore(2, 40, $categories[1]->id), $categories[1]->id);
if (DB::table('competition_pageant_category_scores')->where('category_id',$categories[1]->id)->value('recorded_by') != 2) throw new RuntimeException('Backup score not attributed');
echo "PASS sequential categories, completeness, authorization, duplicate protection and takeover\n";