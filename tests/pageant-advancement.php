<?php

require __DIR__.'/pageant-categories.php';

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;
use Illuminate\Database\Schema\Blueprint;

(require dirname(__DIR__).'/database/migrations/2026_11_19_000010_create_competition_pageant_top_six.php')->up();
Schema::create('competition_pageant_top_six_methods', function (Blueprint $t) { $t->integer('event_id'); $t->string('method'); });
Schema::create('competition_pageant_top_six_order', fn (Blueprint $t) => $t->integer('event_id'));
Schema::create('competition_pageant_top_six_tie_decisions', fn (Blueprint $t) => $t->integer('event_id'));
DB::table('competition_pageant_top_six_methods')->insert(['event_id'=>1,'method'=>'percentage']);
Schema::drop('competition_pageant_top_six_order');
Schema::create('competition_results', fn (Blueprint $t) => [$t->increments('result_id'),$t->integer('entry_id')]);
DB::table('competition_pageant_score_audit')->delete();
DB::table('competition_pageant_category_scores')->delete();
DB::table('competition_pageant_category_roster_entries')->delete();
DB::table('competition_pageant_category_roster_judges')->delete();
DB::table('competition_pageant_category_rosters')->delete();
DB::table('competition_pageant_division_sheet_locks')->delete();
DB::table('competition_pageant_divisions')->delete();
DB::table('competition_entries')->delete();
DB::table('competition_participants')->delete();
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Mr. & Ms. ADFC 2026']);
DB::table('competition_pageant_categories')->where('event_id',1)->delete();
DB::table('competition_pageant_category_weights')->delete();
$pre = DB::table('competition_pageant_categories')->insertGetId(['event_id'=>1,'name'=>'Talent','category_order'=>1,'maximum_score'=>100,'closed_at'=>now()]);
$final = DB::table('competition_pageant_categories')->insertGetId(['event_id'=>1,'name'=>'Final Q&A','category_order'=>2,'maximum_score'=>100]);
$criterion = DB::table('competition_criteria')->first();
DB::table('competition_pageant_category_weights')->insert(['category_id'=>$pre,'criterion_id'=>$criterion->criterion_id,'weight_percentage'=>50]);
DB::table('competition_pageant_category_weights')->insert(['category_id'=>$final,'criterion_id'=>$criterion->criterion_id,'weight_percentage'=>50]);
DB::table('competition_pageant_category_rosters')->insert(['category_id'=>$pre,'captured_at'=>now()]);
DB::table('competition_pageant_category_roster_judges')->insert(['category_id'=>$pre,'judge_id'=>$judge->id,'label'=>'Judge 2']);
$advancement = new App\Http\Controllers\PageantAdvancementController();
$sample = $advancement->reportPreview(1);
$sampleHtml = $sample->getContent();
if (substr_count($sampleHtml, 'PROVISIONAL CANDIDATE LIST — NOT FINALISTS — DO NOT ANNOUNCE') !== 2 || !str_contains($sampleHtml, 'No registered candidates in this division.') || str_contains($sampleHtml, 'Confirmed finalists') || DB::table('competition_pageant_advancements')->exists()) throw new RuntimeException('Empty preview is not clearly separated from results');
if (!str_contains($sample->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Preview cache policy missing');
for ($i=1;$i<=14;$i++) {
    DB::table('competition_participants')->insert(['participant_id'=>$i,'student_id'=>$i,'first_name'=>'Candidate','last_name'=>(string)$i]);
    DB::table('competition_entries')->insert(['entry_id'=>$i,'event_id'=>1,'participant_id'=>$i,'team_id'=>null,'status'=>'Registered','entry_code'=>sprintf('%02d',$i)]);
    DB::table('competition_pageant_divisions')->insert(['entry_id'=>$i,'division'=>$i<=7?'Mr':'Ms','assigned_by'=>3,'assigned_at'=>now()]);
    DB::table('competition_pageant_candidate_profiles')->insert(['entry_id'=>$i,'event_id'=>1,'division'=>$i<=7?'Mr':'Ms','production_number'=>$i,'display_name'=>'Candidate '.$i,'updated_by'=>3,'updated_at'=>now()]);
    DB::table('competition_pageant_category_roster_entries')->insert(['category_id'=>$pre,'entry_id'=>$i,'entry_code'=>sprintf('%02d',$i),'first_name'=>'Candidate','last_name'=>(string)$i]);
    DB::table('competition_pageant_category_scores')->insert(['category_id'=>$pre,'judge_id'=>$judge->id,'entry_id'=>$i,'recorded_by'=>2,'score'=>100-(($i-1)%7),'created_at'=>now(),'updated_at'=>now()]);
}
DB::table('competition_entries')->whereIn('entry_id', [5,6,7,12,13,14])->update(['status'=>'Withdrawn']);
$partial = $advancement->reportPreview(1)->getContent();
if (!str_contains($partial, 'Candidate 1') || !str_contains($partial, 'Candidate 8') || str_contains($partial, 'Candidate 7</th>') || str_contains($partial, 'Candidate 14</th>') || !str_contains($partial, 'window.print()') || str_contains($partial, 'Confirmed finalists')) throw new RuntimeException('Partial candidate preview missing candidates or includes withdrawn entries');
DB::table('competition_entries')->whereIn('entry_id', [5,6,7,12,13,14])->update(['status'=>'Registered']);
DB::beginTransaction();
$panel = new App\Http\Controllers\PageantPanelController();
$panel->destroy($judge->id);
$panel->store(Request::create('/?pageant=mr-ms-adfc','POST',['event_id'=>1,'label'=>'Final Judge','primary_user_id'=>1,'backup_user_id'=>2]));
if (!DB::table('competition_pageant_category_roster_judges')->where('category_id',$pre)->where('judge_id',$judge->id)->exists()) throw new RuntimeException('Preliminary roster lost after panel change');
view()->share('adminUser',(object)['full_name'=>'Admin']); view()->share('errors',new Illuminate\Support\ViewErrorBag());
$advancement->show(1)->getContent();
$newJudge = DB::table('competition_pageant_panel_judges')->where('label','Final Judge')->first();
DB::table('competition_pageant_category_scores')->insert(['category_id'=>$final,'judge_id'=>$newJudge->id,'entry_id'=>1,'recorded_by'=>1,'score'=>80,'created_at'=>now(),'updated_at'=>now()]);
try { $panel->destroy($newJudge->id); throw new RuntimeException('Panel change accepted after current scoring started'); } catch (ValidationException $e) {}
try { $panel->store(Request::create('/?pageant=mr-ms-adfc','POST',['event_id'=>1,'label'=>'Late Judge','primary_user_id'=>1,'backup_user_id'=>2])); throw new RuntimeException('Late judge accepted'); } catch (ValidationException $e) {}
DB::rollBack();
echo "PASS panel replacement preserves preliminary roster and stops after scoring starts\n";
DB::beginTransaction();
foreach ([5,6,7,12,13,14] as $id) {
    DB::table('competition_pageant_category_scores')->where('entry_id',$id)->delete();
    DB::table('competition_pageant_category_roster_entries')->where('entry_id',$id)->delete();
    DB::table('competition_entries')->where('entry_id',$id)->update(['status'=>'Withdrawn']);
}
$smallRequest = Request::create('/','POST',[]); $smallRequest->setLaravelSession($session);
view()->share('adminUser',(object)['full_name'=>'Admin']); view()->share('errors',new Illuminate\Support\ViewErrorBag());
$smallPage = $advancement->show(1)->getContent();
if (!str_contains($smallPage, 'all advance; no People’s Choice') || str_contains($smallPage, 'name="choice_mr"')) throw new RuntimeException('Small division form incorrect');
if (str_contains($smallPage, 'Candidate IDs in order') || str_contains($smallPage, '<th scope="col">Candidate ID</th>') || !str_contains($smallPage, 'Production number</th>')) throw new RuntimeException('Candidate number display incorrect');
$advancement->store($smallRequest, 1);
$smallIds = App\Support\PageantAdvancement::entries(DB::table('competition_pageant_categories')->where('id',$final)->first());
if (count($smallIds) !== 8 || DB::table('competition_pageant_advancement_entries')->where('selection_type','peoples_choice')->exists()) throw new RuntimeException('Small division advancement incorrect');
$smallReport = $advancement->report(1)->getContent();
if (!str_contains($smallReport, 'Candidate 1') || !str_contains($smallReport, 'Candidate 8') || str_contains($smallReport, 'People’s Choice</td>') || !str_contains($smallReport, 'Rank 1</td>')) throw new RuntimeException('Small division official report incorrect');
$smallScores = []; foreach ([1,2,3,4] as $id) $smallScores[$id] = 80 + $id;
$smallFinal = Request::create('/','POST',['judge_id'=>$judge->id,'division'=>'Mr','scores'=>$smallScores,'sheet_version'=>App\Support\PageantScoreSheet::fingerprint(collect())]);
$smallFinal->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']);
Schema::create('competition_pageant_top_six_order', fn (Blueprint $t) => $t->integer('event_id'));
(new App\Http\Controllers\PageantCategoryController())->score($smallFinal,$final);
if (DB::table('competition_pageant_category_scores')->where('category_id',$final)->count() !== 4) throw new RuntimeException('Small division final scoring failed');
DB::rollBack();
if (Schema::hasTable('competition_pageant_top_six_order')) Schema::drop('competition_pageant_top_six_order');
echo "PASS smaller divisions confirm and print score-based finalists without People’s Choice\n";
try { $advancement->report(1); throw new RuntimeException('Unconfirmed report accepted'); } catch (ValidationException $e) {}
// Expand the fixture to twelve candidates per division without changing the leading scores.
for ($i=15;$i<=24;$i++) {
    DB::table('competition_participants')->insert(['participant_id'=>$i,'student_id'=>$i,'first_name'=>'Candidate','last_name'=>(string)$i]);
    DB::table('competition_entries')->insert(['entry_id'=>$i,'event_id'=>1,'participant_id'=>$i,'team_id'=>null,'status'=>'Registered','entry_code'=>sprintf('%02d',$i)]);
    DB::table('competition_pageant_divisions')->insert(['entry_id'=>$i,'division'=>$i<=19?'Mr':'Ms','assigned_by'=>3,'assigned_at'=>now()]);
    DB::table('competition_pageant_candidate_profiles')->insert(['entry_id'=>$i,'event_id'=>1,'division'=>$i<=19?'Mr':'Ms','production_number'=>$i,'display_name'=>'Candidate '.$i,'updated_by'=>3,'updated_at'=>now()]);
    DB::table('competition_pageant_category_roster_entries')->insert(['category_id'=>$pre,'entry_id'=>$i,'entry_code'=>sprintf('%02d',$i),'first_name'=>'Candidate','last_name'=>(string)$i]);
    DB::table('competition_pageant_category_scores')->insert(['category_id'=>$pre,'judge_id'=>$judge->id,'entry_id'=>$i,'recorded_by'=>2,'score'=>50-$i,'created_at'=>now(),'updated_at'=>now()]);
}
$request=Request::create('/','POST',['choice_mr'=>7,'choice_ms'=>14]);$request->setLaravelSession($session);
$finalCategory=DB::table('competition_pageant_categories')->where('id',$final)->first();
try { App\Support\PageantAdvancement::entries($finalCategory); throw new RuntimeException('Final opened before selection'); } catch (ValidationException $e) {}
DB::table('competition_pageant_category_scores')->where('category_id',$pre)->where('entry_id',6)->update(['score'=>96]);
try { $advancement->store($request,1); throw new RuntimeException('Tied cutoff accepted'); } catch (ValidationException $e) {}
if (DB::table('competition_pageant_advancements')->exists()) throw new RuntimeException('Failed selection partially saved');
DB::table('competition_pageant_category_scores')->where('category_id',$pre)->where('entry_id',6)->update(['score'=>95]);
DB::table('competition_entries')->where('entry_id',14)->update(['status'=>'Withdrawn']);
try { $advancement->store($request,1); throw new RuntimeException('Changed roster accepted'); } catch (ValidationException $e) {}
DB::table('competition_entries')->where('entry_id',14)->update(['status'=>'Registered']);
// Entry codes are not score order; tied scores must retain a shared rank.
DB::table('competition_pageant_category_scores')->where('category_id',$pre)->where('entry_id',1)->update(['score'=>98]);
$topChoice=Request::create('/','POST',['choice_mr'=>1,'choice_ms'=>14]);$topChoice->setLaravelSession($session);
try { $advancement->store($topChoice,1); throw new RuntimeException('Top five selected as people choice'); } catch (ValidationException $e) {}
$advancement->store($request,1);
$ids=App\Support\PageantAdvancement::entries($finalCategory);
if (count($ids)!==12 || in_array(6,$ids,true) || in_array(13,$ids,true) || !in_array(7,$ids,true) || !in_array(14,$ids,true)) throw new RuntimeException('Incorrect finalists');
if (DB::table('competition_pageant_advancement_entries')->where('selection_type','peoples_choice')->count()!==2) throw new RuntimeException('People choice not saved');
$report = $advancement->report(1);
$html = $report->getContent();
if (substr_count($html, 'class="pageant-report-logo"') !== 2 || !str_contains($html, 'images/adfc-logo.jpg')) throw new RuntimeException('Each division announcement must include the ADFC logo');
$confirmedReview = $advancement->show(1)->getContent();
if (!str_contains($confirmedReview, 'Top 6 confirmed') || !str_contains($confirmedReview, 'Candidate 7') || !str_contains($confirmedReview, 'Print Top 6 announcement sheets') || str_contains($confirmedReview, 'Confirm Top 6 for both divisions')) throw new RuntimeException('Confirmed advancement review is not accessible and read-only');
if (substr_count($html, 'Confirmed finalists · Not final winners') !== 2 || !str_contains($html, 'Candidate 7') || !str_contains($html, 'Candidate 14') || str_contains($html, 'Candidate 6</th>') || str_contains($html, 'Candidate 24</th>')) throw new RuntimeException('Incorrect printable finalists');
if (!(strpos($html, 'Candidate 2</th>') < strpos($html, 'Candidate 1</th>') && strpos($html, 'Candidate 1</th>') < strpos($html, 'Candidate 4</th>') && strpos($html, 'Candidate 4</th>') < strpos($html, 'Candidate 7</th>'))) throw new RuntimeException('Printable finalists not ordered by saved score');
if (substr_count($html, 'Rank 2</td>') !== 3 || substr_count($html, 'People’s Choice</td>') !== 2 || !str_contains($html, 'Rank 4</td>')) throw new RuntimeException('Printable tie ranks or People’s Choice incorrect');
if (!str_contains($report->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Report cache policy missing');
try { $advancement->store($request,1); throw new RuntimeException('Duplicate advancement accepted'); } catch (ValidationException $e) {}
$invalid=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>'Mr','scores'=>[6=>90],'sheet_version'=>App\Support\PageantScoreSheet::fingerprint(collect())]);$invalid->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']);
try { (new App\Http\Controllers\PageantCategoryController())->score($invalid,$final); throw new RuntimeException('Nonfinalist scored'); } catch (ValidationException $e) {}
try { App\Support\PageantWeightedTotals::calculate(1); throw new RuntimeException('Preliminary totals carried forward'); } catch (ValidationException $e) {}
$mrFinalists = array_values(array_filter($ids, fn ($id)=>$id<=7));
$finalScores=[];foreach($mrFinalists as $id)$finalScores[$id]=80+$id;
$finalRequest=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>'Mr','scores'=>$finalScores,'sheet_version'=>App\Support\PageantScoreSheet::fingerprint(collect())]);$finalRequest->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']);
Schema::create('competition_pageant_top_six_order', function (Blueprint $t) { $t->integer('event_id'); $t->integer('entry_id'); $t->integer('position'); });
(new App\Http\Controllers\PageantCategoryController())->score($finalRequest,$final);
if (DB::table('competition_pageant_category_scores')->where('category_id',$final)->count()!==6 || DB::table('competition_pageant_category_scores')->where('category_id',$pre)->count()!==24) throw new RuntimeException('Final scores did not start separately');
try { App\Support\PageantFinalReview::calculate(1); throw new RuntimeException('Open final review accepted'); } catch (ValidationException $e) {}
$msFinalists = array_values(array_filter($ids, fn ($id)=>$id>7));
$msScores=[];foreach($msFinalists as $id)$msScores[$id]=90;
$msRequest=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>'Ms','scores'=>$msScores,'sheet_version'=>App\Support\PageantScoreSheet::fingerprint(collect())]);$msRequest->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']);
$categoryController = new App\Http\Controllers\PageantCategoryController();
$categoryController->score($msRequest,$final);
foreach (['Mr'=>$mrFinalists,'Ms'=>$msFinalists] as $division=>$entries) {
    $scores=DB::table('competition_pageant_category_scores')->where('category_id',$final)->where('judge_id',$judge->id)->whereIn('entry_id',$entries)->get();
    $lock=Request::create('/','POST',['judge_id'=>$judge->id,'division'=>$division,'sheet_version'=>App\Support\PageantScoreSheet::fingerprint($scores)]);$lock->attributes->set('staffUser',(object)['user_id'=>2,'role'=>'Tabulator']);$categoryController->lockSheet($lock,$final);
}
$categoryController->close($admin,$final);
$review=App\Support\PageantFinalReview::calculate(1);
$closedReview = $advancement->show(1)->getContent();
if (!str_contains($closedReview, 'Print Top 6 announcement sheets') || !str_contains($closedReview, 'Candidate 7')) throw new RuntimeException('Confirmed review unavailable after final category closes');
if (count($review['rankings']['Mr']['rows'])!==6 || count($review['rankings']['Ms']['rows'])!==6 || !$review['rankings']['Ms']['unresolved'] || $review['rankings']['Mr']['rows'][0]['score'] !== 87.0) throw new RuntimeException('Final division review or tie handling incorrect');
view()->share('adminUser',(object)['full_name'=>'Admin']); view()->share('errors',new Illuminate\Support\ViewErrorBag());
$finalPage=(new App\Http\Controllers\PageantFinalReviewController())->show(1)->getContent();
if (!str_contains($finalPage,'Not official results') || !str_contains($finalPage,'A tie remains') || !str_contains($finalPage,'preliminary scores do not carry over')) throw new RuntimeException('Final review warnings missing');
DB::table('competition_pageant_candidate_profiles')->delete();
Schema::drop('competition_pageant_top_six_tie_decisions');
Schema::drop('competition_pageant_top_six_order');
Schema::drop('competition_pageant_top_six_methods');
echo "PASS Top 6 persistence, finalists-only scoring and preliminary reset guard\n";