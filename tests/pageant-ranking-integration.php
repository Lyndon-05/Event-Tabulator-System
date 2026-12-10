<?php

require __DIR__.'/pageant-top-six-settings-ui.php';

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

// The required fixture prepares the in-memory database; retrieve its state
// explicitly so the test does not depend on variables from an included file.
$final = (int) DB::table('competition_pageant_categories')->where('event_id', 1)->where('name', 'Final Q&A')->value('id');
$pre = (int) DB::table('competition_pageant_categories')->where('event_id', 1)->where('name', 'Talent')->value('id');
if (!$final || !$pre) throw new RuntimeException('Preliminary and final category fixtures are required.');
$session = app('session.store');
$advancement = new App\Http\Controllers\PageantAdvancementController();

Schema::drop('competition_pageant_top_six_order');
Schema::drop('competition_pageant_top_six_tie_decisions');
Schema::create('competition_pageant_top_six_order', function (Blueprint $table) { $table->integer('event_id'); $table->integer('entry_id'); $table->integer('position'); });
Schema::create('competition_pageant_top_six_tie_decisions', function (Blueprint $table) { $table->increments('id'); $table->integer('event_id'); $table->string('division'); $table->integer('category_id')->nullable(); $table->text('ordered_entry_ids'); $table->text('reason'); $table->integer('decided_by'); $table->dateTime('decided_at'); });
DB::table('competition_pageant_category_scores')->where('category_id', $final)->delete();
DB::table('competition_pageant_advancement_entries')->delete();
DB::table('competition_pageant_advancements')->delete();
DB::table('competition_pageant_categories')->where('id', $final)->update(['closed_at'=>null]);
DB::table('competition_pageant_top_six_methods')->insert(['event_id'=>1,'method'=>'ranking','updated_by'=>3,'updated_at'=>now()]);
DB::table('competition_pageant_category_scores')->where('category_id',$pre)->where('entry_id',1)->update(['score'=>99]);
$mr = '2,1,3,4,5,6,7,15,16,17,18,19';
$ms = '8,9,10,11,12,13,14,20,21,22,23,24';
DB::table('competition_pageant_candidate_profiles')->insert(['entry_id'=>2,'event_id'=>1,'division'=>'Mr','production_number'=>1,'display_name'=>'','updated_by'=>3,'updated_at'=>now()]);
$labelOrder = function ($order) { return implode(', ', array_map(fn ($id) => (int)$id === 2 ? 'Production 1' : 'Entry '.sprintf('%02d', $id), explode(',', $order))); };
$mrLabels = $labelOrder($mr); $msLabels = $labelOrder($ms);
$page = $advancement->show(1)->getContent();
if (!str_contains($page, 'Production 1') || !str_contains($page, 'Entry 01')) throw new RuntimeException('Production and fallback numbers must be distinguishable');
$payload = ['choice_mr'=>7,'choice_ms'=>14,'display_orders'=>['Mr'=>[$pre=>$mrLabels,'overall'=>$mrLabels],'Ms'=>[$pre=>$msLabels,'overall'=>$msLabels]],'reasons'=>['Mr'=>[$pre=>'Panel decision'],'Ms'=>[]]];
$make = function ($values) use ($session) { $r = Request::create('/','POST',$values); $r->setLaravelSession($session); $r->attributes->set('pageantManager',(object)['user_id'=>2,'role'=>'Event Organizer']); return $r; };
try { $advancement->store($make(array_replace_recursive($payload,['reasons'=>['Mr'=>[$pre=>'']]])),1); throw new RuntimeException('Missing tie reason accepted'); } catch (ValidationException $e) {}
if (DB::table('competition_pageant_advancements')->exists()) throw new RuntimeException('Failed decision saved partial results');
$advancement->store($make($payload), 1);
if (DB::table('competition_pageant_advancements')->value('confirmed_by') != 2 || DB::table('competition_pageant_top_six_tie_decisions')->value('decided_by') != 2) throw new RuntimeException('Organizer attribution missing');
if (DB::table('competition_pageant_top_six_order')->where('entry_id',2)->value('position') != 1 || DB::table('competition_pageant_top_six_order')->where('entry_id',1)->value('position') != 2) throw new RuntimeException('Resolved order not saved');
$html = $advancement->report(1)->getContent();
if (strpos($html,'Candidate 2</th>') >= strpos($html,'Candidate 1</th>') || substr_count($html,'People’s Choice</td>') !== 2) throw new RuntimeException('Report did not preserve ranking and People’s Choice');
echo "PASS database ranking confirmation, tie audit, organizer attribution and report order\n";