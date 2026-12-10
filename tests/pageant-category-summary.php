<?php

require __DIR__.'/pageant-categories.php';

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

$summary = App\Support\PageantCategorySummary::calculate($categories[0]->id);
if (count($summary['rows']) !== 2 || abs($summary['rows'][0]['average'] - 91) > 0.000001 || $summary['judges'] !== 1) throw new RuntimeException('Incorrect category averages');
view()->share('adminUser', (object)['full_name'=>'Administrator']);
view()->share('errors', new Illuminate\Support\ViewErrorBag());
$review = (new App\Http\Controllers\PageantCategorySummaryController())->show(Illuminate\Http\Request::create('/'), $categories[0]->id)->getContent();
if (!str_contains($review, 'not a final ranking') || !str_contains($review, 'Candidate One') || !str_contains($review, '91.00') || !str_contains($review, 'pageant-review.css')) throw new RuntimeException('Review page missing clear values or warning');
if (!str_contains($review, 'class="category-review-toolbar"') || !str_contains($review, 'href="'.route('admin.pageant.categories.report', $categories[0]->id).'"') || strpos($review, 'Print Top 5 averages') < strpos($review, 'Candidate averages')) throw new RuntimeException('Category print link missing from averages toolbar');
$makeRow = fn ($code, $average) => ['entry'=>(object)['entry_code'=>$code], 'average'=>$average];
$rankingRows = [$makeRow('1',100),$makeRow('2',99),$makeRow('3',98),$makeRow('4',97),$makeRow('5',96.004),$makeRow('6',96.001),$makeRow('7',95)];
$top = App\Support\PageantCategorySummary::topFive($rankingRows);
if (count($top['rows']) !== 6 || !$top['cutoffTied'] || $top['rows'][0]['entry']->entry_code !== '1') throw new RuntimeException('Top-five cutoff tie not preserved');
$small = App\Support\PageantCategorySummary::topFive(array_slice($rankingRows, 0, 2));
if (count($small['rows']) !== 2 || $small['cutoffTied']) throw new RuntimeException('Small candidate list incorrect');
$topPage = (new App\Http\Controllers\PageantCategorySummaryController())->show(Illuminate\Http\Request::create('/?filter=top5'), $categories[0]->id)->getContent();
if (!str_contains($topPage, 'Highest displayed averages first') || !str_contains($topPage, 'Top 5 averages')) throw new RuntimeException('Top-five filter not shown');
try { (new App\Http\Controllers\PageantCategorySummaryController())->show(Illuminate\Http\Request::create('/?filter=invalid'), $categories[0]->id); throw new RuntimeException('Invalid filter accepted'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
try { App\Support\PageantCategorySummary::calculate($categories[1]->id); throw new RuntimeException('Open category accepted'); } catch (ValidationException $e) {}
DB::table('competition_entries')->where('entry_id',2)->update(['status'=>'Withdrawn']);
$historical = App\Support\PageantCategorySummary::calculate($categories[0]->id);
if (!$historical['snapshotAvailable'] || count($historical['rows']) !== 2) throw new RuntimeException('Saved roster was not preserved');
DB::table('competition_participants')->where('participant_id',1)->update(['first_name'=>'Changed']);
$historical = App\Support\PageantCategorySummary::calculate($categories[0]->id);
if ($historical['rows'][0]['entry']->first_name !== 'Candidate') throw new RuntimeException('Saved candidate name changed');
DB::table('competition_entries')->where('entry_id',2)->update(['status'=>'Registered']);
$fixture = DB::table('competition_pageant_categories')->orderBy('category_order')->get();
foreach ($fixture->skip(1) as $category) {
    if (DB::table('competition_pageant_category_rosters')->where('category_id',$category->id)->exists()) continue;
    DB::table('competition_pageant_categories')->where('id',$category->id)->update(['closed_at'=>now()]);
    DB::table('competition_pageant_category_rosters')->insert(['category_id'=>$category->id,'captured_at'=>now()]);
    foreach (DB::table('competition_pageant_category_roster_judges')->where('category_id',$fixture[0]->id)->get() as $j) DB::table('competition_pageant_category_roster_judges')->insert(['category_id'=>$category->id,'judge_id'=>$j->judge_id,'label'=>$j->label]);
    foreach (DB::table('competition_pageant_category_roster_entries')->where('category_id',$fixture[0]->id)->get() as $e) DB::table('competition_pageant_category_roster_entries')->insert(['category_id'=>$category->id,'entry_id'=>$e->entry_id,'entry_code'=>$e->entry_code,'first_name'=>$e->first_name,'last_name'=>$e->last_name]);
    foreach ([1,2] as $entry) DB::table('competition_pageant_category_scores')->updateOrInsert(['category_id'=>$category->id,'judge_id'=>$judge->id,'entry_id'=>$entry], ['recorded_by'=>2,'score'=>$category->maximum_score,'created_at'=>now(),'updated_at'=>now()]);
}
$totals = App\Support\PageantWeightedTotals::calculate(1);
if (count($totals)!==2 || abs($totals[0]['total'] - 97.75)>0.0001) throw new RuntimeException('Weighted category total incorrect');
Schema::create('competition_results', function (Illuminate\Database\Schema\Blueprint $t) { $t->increments('result_id'); $t->integer('entry_id'); });
DB::table('competitions')->where('event_id',1)->update(['event_name'=>'Mr. & Ms. ADFC']);
$divisionController = new App\Http\Controllers\PageantDivisionController();
$divisionRequest = Illuminate\Http\Request::create('/','POST',['divisions'=>[1=>'Mr',2=>'Ms']]); $divisionRequest->setLaravelSession($session);
$divisionController->store($divisionRequest,1);
if (DB::table('competition_pageant_divisions')->count()!==2) throw new RuntimeException('Division assignments not saved');
$weightedPage = (new App\Http\Controllers\PageantWeightedTotalsController())->show(1)->getContent();
if (!str_contains($weightedPage,'Provisional division rankings') || !str_contains($weightedPage,'Mr. division') || !str_contains($weightedPage,'Ms. division') || !str_contains($weightedPage,'No titles')) throw new RuntimeException('Separate provisional rankings not shown');
DB::table('competition_results')->insert(['entry_id'=>1]);
try { $divisionController->store($divisionRequest,1); throw new RuntimeException('Division changed with existing results'); } catch (ValidationException $e) {}
echo "PASS saved category averages, open category rejection and roster snapshot\n";