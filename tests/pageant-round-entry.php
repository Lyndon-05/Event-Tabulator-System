<?php

require __DIR__.'/pageant-pairs.php';

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpKernel\Exception\HttpException;

Schema::create('competition_participants', function (Blueprint $t) { $t->increments('participant_id'); $t->integer('student_id')->nullable(); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('status'); });
(require dirname(__DIR__).'/database/migrations/2026_11_17_000002_create_pageant_rounds.php')->up();
DB::table('competition_participants')->insert(['participant_id'=>1,'student_id'=>42]);
DB::table('competition_entries')->insert(['entry_id'=>1,'event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered']);
$roundController = new App\Http\Controllers\PageantRoundController();
$roundController->store(Request::create('/', 'POST', ['name'=>'Final', 'round_order'=>1, 'weight'=>100, 'criteria'=>[['name'=>'Talent','weight'=>100,'maximum_score'=>10]]]), 1);
$criterion = DB::table('competition_pageant_round_criteria')->first();
$scoreController = new App\Http\Controllers\PageantScoreController();
$scoreRequest = function ($user, $score) use ($criterion) {
    $request = Request::create('/', 'POST', ['assignment_id'=>1, 'entry_id'=>1, 'scores'=>[$criterion->id=>$score]]);
    $request->attributes->set('staffUser', (object)['user_id'=>$user, 'role'=>'Tabulator']);
    return $request;
};
try { $scoreController->store($scoreRequest(1, 8), 1); throw new RuntimeException('Former primary accepted after takeover'); } catch (HttpException $e) { if ($e->getStatusCode() !== 403) throw $e; }
try { $scoreController->store($scoreRequest(2, 11), 1); throw new RuntimeException('Excess score accepted'); } catch (ValidationException $e) {}
$scoreController->store($scoreRequest(2, 8), 1);
if (DB::table('competition_pageant_round_scores')->value('recorded_by') != 2) throw new RuntimeException('Recorder not saved');
try { $scoreController->store($scoreRequest(2, 8), 1); throw new RuntimeException('Duplicate score accepted'); } catch (ValidationException $e) {}
try { $roundController->store(Request::create('/', 'POST', ['name'=>'Extra', 'round_order'=>2, 'weight'=>1, 'criteria'=>[['name'=>'Extra','weight'=>100,'maximum_score'=>10]]]), 1); throw new RuntimeException('Rules changed after scores'); } catch (ValidationException $e) {}
echo "PASS round configuration, active backup scoring, duplicate and rule-change protection\n";