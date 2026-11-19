<?php

require __DIR__.'/pageant-pairs.php';

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

(require dirname(__DIR__).'/database/migrations/2026_11_18_000001_create_competition_pageant_panel_judges.php')->up();
(require dirname(__DIR__).'/database/migrations/2026_11_18_000002_create_competition_pageant_category_workflow.php')->up();
(require dirname(__DIR__).'/database/migrations/2026_11_19_000002_create_competition_pageant_score_audit.php')->up();
Schema::create('competition_criteria', function (Illuminate\Database\Schema\Blueprint $t) { $t->increments('criterion_id'); $t->integer('event_id'); $t->string('criterion_name'); $t->integer('display_order'); $t->decimal('weight_percentage',5,2); $t->decimal('maximum_score',7,2); });
(require dirname(__DIR__).'/database/migrations/2026_11_19_000006_create_competition_pageant_category_weights.php')->up();
$controller = new App\Http\Controllers\PageantPanelController();
$data = ['event_id'=>1, 'label'=>'Judge 1', 'primary_user_id'=>1, 'backup_user_id'=>2];
$controller->store(Request::create('/?pageant=miss-sports', 'POST', $data));
$judge = DB::table('competition_pageant_panel_judges')->first();
if (!$judge || $judge->active_user_id != 1) throw new RuntimeException('Judge not saved with primary active');
try { $controller->store(Request::create('/?pageant=miss-sports', 'POST', $data)); throw new RuntimeException('Duplicate label accepted'); } catch (ValidationException $e) {}
try { $controller->store(Request::create('/?pageant=miss-sports', 'POST', array_replace($data, ['label'=>'Judge 2','backup_user_id'=>1]))); throw new RuntimeException('Same backup accepted'); } catch (ValidationException $e) {}
$controller->update(Request::create('/', 'PUT', ['label'=>'Judge A']), $judge->id);
if (DB::table('competition_pageant_panel_judges')->value('label') !== 'Judge A') throw new RuntimeException('Judge label not updated');
$controller->destroy($judge->id);
if (!DB::table('competition_pageant_panel_judges')->whereNotNull('deleted_at')->exists()) throw new RuntimeException('Judge removal not recorded');
echo "PASS account-free judge creation, validation, edit and removal\n";