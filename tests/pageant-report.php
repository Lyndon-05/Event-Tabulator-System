<?php

require __DIR__.'/pageant-categories.php';

use Illuminate\Support\Facades\DB;

$report = (new App\Http\Controllers\PageantScoreReportController())->show(1);
$body = $report->getContent();
if ($report->getStatusCode() !== 200 || !str_contains($body, 'Candidate One') || !str_contains($body, 'Judge 2') || !str_contains($body, '91') || !str_contains($body, 'Review copy') || !str_contains($body, 'Score change history') || !str_contains($body, 'Correction requested') || !str_contains($body, 'Open / provisional')) throw new RuntimeException('Report missing score, status or audit');
if (!str_contains($report->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Report cache control missing');
DB::table('competitions')->insert(['event_id'=>2,'event_category'=>'Sports']);
try { (new App\Http\Controllers\PageantScoreReportController())->show(2); throw new RuntimeException('Non-pageant report accepted'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
echo "PASS printable review report shows individual scores, provisional state and audit\n";
$specific = (new App\Http\Controllers\PageantScoreReportController())->category($categories[0]->id);
$specificBody = $specific->getContent();
if (!str_contains($specificBody, 'Best in Swimsuit') || str_contains($specificBody, 'Best in School Uniform') || !str_contains($specificBody, 'Candidate One') || !str_contains($specificBody, '91.00') || !str_contains($specificBody, 'Top 5 averages') || str_contains($specificBody, 'Score change history')) throw new RuntimeException('Category averages report incorrect');
if (!str_contains($specific->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Category report cache control missing');
try { (new App\Http\Controllers\PageantScoreReportController())->category(999999); throw new RuntimeException('Unknown category report accepted'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
echo "PASS individual category report shows top averages\n";
DB::table('competition_pageant_candidate_profiles')->insert(['entry_id'=>1,'event_id'=>1,'division'=>'Mr','production_number'=>1,'display_name'=>'Mr. Engineering','updated_by'=>3,'updated_at'=>now()]);
DB::table('competition_pageant_panel_judges')->insert(['id'=>99,'event_id'=>1,'label'=>'Judge Extra','primary_user_id'=>1,'backup_user_id'=>2,'active_user_id'=>2,'created_at'=>now(),'updated_at'=>now()]);
DB::table('competition_pageant_category_scores')->insert(['category_id'=>$categories[0]->id,'judge_id'=>99,'entry_id'=>1,'recorded_by'=>2,'score'=>88,'created_at'=>now(),'updated_at'=>now()]);
$body=(new App\Http\Controllers\PageantScoreReportController())->show(1)->getContent();
if (!preg_match('~<section class="report-section">.*?<h2>Best in Swimsuit</h2>.*?</section>~s',$body,$section) || substr_count($section[0],'Mr. Engineering') !== 1 || !str_contains($section[0],'Judge Extra') || !str_contains($section[0],'88') || !str_contains($section[0],'Not submitted')) throw new RuntimeException('Report did not group candidate scores or use profile');
if (!preg_match('~<h3>Mr\.</h3>(.*?)<h3>Ms\.</h3>(.*?)</section>~s',$section[0],$divisions) || !str_contains($divisions[1],'Mr. Engineering') || str_contains($divisions[2],'Mr. Engineering') || !str_contains($divisions[2],'Candidate Two')) throw new RuntimeException('Mr and Ms score tables are not separated');
DB::table('competition_pageant_divisions')->where('entry_id',2)->delete();
$unassigned=(new App\Http\Controllers\PageantScoreReportController())->show(1)->getContent();
if (!str_contains($unassigned,'Division not assigned') || !str_contains($unassigned,'Candidate Two')) throw new RuntimeException('Unassigned candidate omitted from report');
echo "PASS report groups one candidate row with judge columns and uses pageant display name\n";
$route = app('router')->getRoutes()->getByName('admin.pageant.categories.report');
if (!$route || !in_array(App\Http\Middleware\Administrator::class, $route->gatherMiddleware(), true)) throw new RuntimeException('Category report route is not administrator protected');
echo "PASS category report route requires administrator middleware\n";