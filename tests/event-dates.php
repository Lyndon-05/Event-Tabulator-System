<?php
/** Isolated event-date validation: php tests/event-dates.php */
declare(strict_types=1);
use Carbon\Carbon;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
config(['database.default'=>'date_test', 'database.connections.date_test'=>['driver'=>'sqlite', 'database'=>':memory:', 'prefix'=>''], 'session.driver'=>'array']);
DB::purge('date_test');
if (DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Isolated database required');
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_name'); $t->string('event_category'); $t->string('status'); $t->date('event_date')->nullable(); $t->text('description')->nullable(); $t->string('record_uuid'); $t->integer('created_by')->nullable(); });
(require dirname(__DIR__).'/database/migrations/2026_11_18_000003_create_competition_event_schedules.php')->up();
$session=app('session.store'); $session->start(); $session->put('admin_id', 1);
Carbon::setTestNow(Carbon::parse('2026-11-08 12:00:00', 'Asia/Manila'));
$controller=new App\Http\Controllers\AdminController();
$scheduleRequest = Request::create('/', 'POST', ['event_name'=>'Scheduled', 'event_category'=>'Pageant', 'status'=>'Upcoming', 'event_date'=>'2026-11-09', 'venue'=>'School Hall', 'start_time'=>'08:00', 'end_time'=>'12:00']); $scheduleRequest->setLaravelSession($session);
$controller->store($scheduleRequest, 'events');
$schedule = DB::table('competition_event_schedules')->first();
if (!$schedule || $schedule->venue !== 'School Hall' || $schedule->start_time !== '08:00') throw new RuntimeException('Schedule not saved');
$update = Request::create('/', 'PUT', ['event_name'=>'Scheduled', 'event_category'=>'Pageant', 'status'=>'Upcoming', 'event_date'=>'2026-11-09', 'venue'=>'New Hall', 'start_time'=>'09:00', 'end_time'=>'13:00']); $update->setLaravelSession($session);
$controller->update($update, 'events', $schedule->event_id);
if (DB::table('competition_event_schedules')->where('event_id', $schedule->event_id)->value('venue') !== 'New Hall') throw new RuntimeException('Schedule not updated');
$invalid = Request::create('/', 'POST', ['event_name'=>'Invalid', 'event_category'=>'Pageant', 'status'=>'Upcoming', 'event_date'=>'2026-11-09', 'start_time'=>'12:00', 'end_time'=>'08:00']); $invalid->setLaravelSession($session);
try { $controller->store($invalid, 'events'); throw new RuntimeException('Invalid schedule accepted'); } catch (ValidationException $e) {}
echo "PASS event schedule saved and invalid time range rejected\n";
$checks=0; $failures=0;
function checkEventDate(bool $ok, string $label): void { global $checks,$failures; ++$checks; if (!$ok) ++$failures; echo ($ok?'PASS ':'FAIL ').$label.PHP_EOL; }
function requestDate(?string $date): Request { $r=Request::create('/', 'POST', ['event_name'=>'Test', 'event_category'=>'Sports', 'status'=>'Upcoming', 'event_date'=>$date]); $r->setLaravelSession(app('session.store')); return $r; }
$form = view('admin.event-fields')->render();
checkEventDate((bool) preg_match('/name="event_date"[^>]*value="2026-11-08"/', $form), 'new form defaults to today in Philippine time');
$existing = view('admin.event-fields', ['item'=>(object)['event_id'=>5, 'event_date'=>'2026-11-20']])->render();
checkEventDate((bool) preg_match('/name="event_date"[^>]*value="2026-11-20"/', $existing), 'edit form keeps saved event date');
Carbon::setTestNow(Carbon::parse('2026-11-09 00:01:00', 'Asia/Manila'));
$tomorrowForm = view('admin.event-fields')->render();
checkEventDate((bool) preg_match('/name="event_date"[^>]*value="2026-11-09"/', $tomorrowForm), 'new form defaults to new date tomorrow');
Carbon::setTestNow(Carbon::parse('2026-11-08 12:00:00', 'Asia/Manila'));
foreach (['2026-11-07'=>false, '2026-11-08'=>true, '2026-11-09'=>true, '2027-12-31'=>true, '2025-12-31'=>false, '2028-01-01'=>false, '3123-12-12'=>false, '2026-02-30'=>false, ''=>true] as $date=>$valid) {
    try { $controller->store(requestDate($date), 'events'); $result=true; } catch (ValidationException $e) { $result=false; }
    checkEventDate($result === $valid, "create $date ".($valid?'allowed':'rejected'));
}
DB::table('competitions')->insert(['event_id'=>100, 'event_name'=>'Old', 'event_category'=>'Sports', 'status'=>'Completed', 'event_date'=>'2023-01-01', 'record_uuid'=>'old']);
$controller->update(requestDate('2023-01-01'), 'events', 100);
checkEventDate(DB::table('competitions')->where('event_id',100)->value('event_date')==='2023-01-01', 'unchanged old date preserved');
try { $controller->update(requestDate('2024-01-01'), 'events', 100); checkEventDate(false, 'changed old date rejected'); } catch (ValidationException $e) { checkEventDate(true, 'changed old date rejected'); }
$controller->update(requestDate('2027-12-31'), 'events', 100);
checkEventDate(DB::table('competitions')->where('event_id',100)->value('event_date')==='2027-12-31', 'date may be corrected to allowed year');
Carbon::setTestNow(Carbon::parse('2027-01-01 00:00:01', 'Asia/Manila'));
try { $controller->store(requestDate('2028-12-31'), 'events'); checkEventDate(true, 'new year advances allowed window'); } catch (ValidationException $e) { checkEventDate(false, 'new year advances allowed window'); }
try { $controller->store(requestDate('2026-12-31'), 'events'); checkEventDate(false, 'new year rejects yesterday'); } catch (ValidationException $e) { checkEventDate(true, 'new year rejects yesterday'); }
Carbon::setTestNow();
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);