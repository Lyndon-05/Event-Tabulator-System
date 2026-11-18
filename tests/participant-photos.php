<?php
/** Isolated participant photo checks: php tests/participant-photos.php */
declare(strict_types=1);

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
config(['database.default'=>'photo_test', 'database.connections.photo_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>'','foreign_key_constraints'=>true], 'session.driver'=>'array']);
DB::purge('photo_test');
if (DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Isolated database required');
$temp = sys_get_temp_dir().DIRECTORY_SEPARATOR.'adfc-photo-test-'.bin2hex(random_bytes(8));
$app->useStoragePath($temp);
Schema::create('competition_participants', function (Blueprint $table) { $table->increments('participant_id'); $table->integer('student_id')->nullable()->unique(); $table->string('first_name')->default('Test'); $table->string('last_name')->default('Participant'); $table->string('student_reference')->nullable()->unique(); $table->string('program_section')->nullable(); $table->string('participant_type')->default('Individual'); $table->string('status')->default('Active'); $table->string('record_uuid')->nullable(); });
Schema::create('students', function (Blueprint $t) { $t->increments('student_id'); $t->string('student_number')->nullable(); $t->string('first_name'); $t->string('last_name'); });
Schema::create('programs', function (Blueprint $t) { $t->increments('program_id'); $t->string('program_code'); });
Schema::create('blocks', function (Blueprint $t) { $t->increments('block_id'); $t->string('block_code'); });
Schema::create('enrollments', function (Blueprint $t) { $t->increments('enrollment_id'); $t->integer('student_id'); $t->integer('program_id')->nullable(); $t->integer('block_id')->nullable(); $t->integer('period_id'); $t->string('enrollment_status'); });
Schema::create('access_roles', function (Blueprint $t) { $t->increments('role_id'); $t->string('role_name'); $t->boolean('is_active'); });
Schema::create('user_access_roles', function (Blueprint $t) { $t->integer('user_id'); $t->integer('role_id'); $t->string('module_code'); });
DB::table('access_roles')->insert(['role_id'=>1,'role_name'=>'Event Tabulation Administrator','is_active'=>1]);
DB::table('user_access_roles')->insert(['user_id'=>1,'role_id'=>1,'module_code'=>'event']);
DB::table('students')->insert([['student_id'=>10,'student_number'=>'new-photo','first_name'=>'Test','last_name'=>'New'],['student_id'=>11,'student_number'=>'no-photo','first_name'=>'Test','last_name'=>'New'],['student_id'=>12,'student_number'=>'invalid-photo','first_name'=>'Test','last_name'=>'New']]);
DB::table('enrollments')->insert([['student_id'=>10,'period_id'=>1,'enrollment_status'=>'Confirmed'],['student_id'=>11,'period_id'=>1,'enrollment_status'=>'Confirmed'],['student_id'=>12,'period_id'=>1,'enrollment_status'=>'Confirmed']]);
DB::table('students')->insert([['student_id'=>13,'student_number'=>'pending','first_name'=>'Pending','last_name'=>'Student'],['student_id'=>14,'student_number'=>'cancelled','first_name'=>'Cancelled','last_name'=>'Student']]);
DB::table('enrollments')->insert([['student_id'=>13,'period_id'=>1,'enrollment_status'=>'Pending'],['student_id'=>14,'period_id'=>1,'enrollment_status'=>'Cancelled']]);
Schema::create('users', function (Blueprint $table) { $table->increments('user_id'); $table->string('role'); $table->string('status'); });
Schema::create('competitions', function (Blueprint $t) { $t->increments('event_id'); $t->string('event_name'); $t->boolean('is_published'); });
Schema::create('competition_entries', function (Blueprint $t) { $t->increments('entry_id'); $t->integer('event_id'); $t->integer('participant_id')->nullable(); $t->integer('team_id')->nullable(); $t->string('status'); $t->string('entry_code'); });
Schema::create('competition_team_members', function (Blueprint $t) { $t->integer('team_id'); $t->integer('participant_id'); });
Schema::create('competition_participant_photos', function (Blueprint $t) { $t->integer('participant_id')->primary(); $t->string('filename'); $t->timestamps(); $t->boolean('is_public')->default(false); });
DB::table('competition_participants')->insert(['participant_id'=>1]);
DB::table('users')->insert([['user_id'=>1,'role'=>'Administrator','status'=>'Active'], ['user_id'=>2,'role'=>'Tabulator','status'=>'Active'], ['user_id'=>3,'role'=>'Judge','status'=>'Active'], ['user_id'=>4,'role'=>'Event Organizer','status'=>'Active']]);
$session=app('session.store'); $session->start();
$checks=0; $failures=0;
function checkPhoto(bool $ok, string $label): void { global $checks,$failures; ++$checks; if (!$ok) ++$failures; echo ($ok?'PASS ':'FAIL ').$label.PHP_EOL; }
function photoRequest(?UploadedFile $file): Request { $r=Request::create('/', 'POST', [], [], $file ? ['photo'=>$file] : []); $r->setLaravelSession(app('session.store')); return $r; }
function pngUpload(): UploadedFile { $path=tempnam(sys_get_temp_dir(), 'adfc-photo-'); file_put_contents($path, base64_decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/aWQAAAAASUVORK5CYII=')); return new UploadedFile($path, 'candidate.png', 'image/png', null, true); }
$middleware=new App\Http\Middleware\Administrator();
foreach ([null, 2, 3, 4, 1] as $id) {
    $session->flush(); if ($id !== null) $session->put($id === 2 ? 'tabulator_id' : ($id === 1 ? 'admin_id' : 'staff_id'), $id);
    $r=photoRequest(null); $response=$middleware->handle($r, fn () => response('allowed'));
    checkPhoto(($response->getStatusCode() === 200) === ($id === 1), 'photo route administrator middleware: '.($id ?? 'anonymous'));
}
$session->flush(); $session->put('admin_id', 1);
$controller=new App\Http\Controllers\ParticipantPhotoController();
try {
    $admin = new App\Http\Controllers\AdminController();
    $create = function (?UploadedFile $file, string $reference) use ($session): Request {
        $studentId = ['new-photo'=>10, 'no-photo'=>11, 'invalid-photo'=>12][$reference];
        $request = Request::create('/', 'POST', ['student_id'=>$studentId, 'participant_type'=>'Individual', 'status'=>'Active'], [], $file ? ['photo'=>$file] : []);
        $request->setLaravelSession($session); return $request;
    };
    $admin->store($create(pngUpload(), 'new-photo'), 'participants');
    $newId=DB::table('competition_participants')->where('student_reference','new-photo')->value('participant_id');
    $newPhoto=DB::table('competition_participant_photos')->where('participant_id',$newId)->first();
    checkPhoto($newPhoto && !(bool)$newPhoto->is_public && is_file($temp.'/app/private/participant-photos/'.$newPhoto->filename), 'creating participant saves private photo');
    $admin->store($create(null, 'no-photo'), 'participants');
    checkPhoto(DB::table('competition_participants')->where('student_reference','no-photo')->exists(), 'creating participant without photo works');
    $makeStudentRequest = function(int $id) use ($session): Request { $r=Request::create('/', 'POST', ['student_id'=>$id,'first_name'=>'Forged','last_name'=>'Name','student_reference'=>'forged','participant_type'=>'Individual','status'=>'Active']); $r->setLaravelSession($session); return $r; };
    foreach ([13, 14, 999] as $id) { try { $admin->store($makeStudentRequest($id), 'participants'); checkPhoto(false, "ineligible student $id rejected"); } catch (ValidationException $e) { checkPhoto(!DB::table('competition_participants')->where('student_id',$id)->exists(), "ineligible student $id rejected"); } }
    try { $admin->store($makeStudentRequest(10), 'participants'); checkPhoto(false, 'duplicate student rejected'); } catch (ValidationException $e) { checkPhoto(DB::table('competition_participants')->where('student_id',10)->count()===1, 'duplicate student rejected'); }
    $saved=DB::table('competition_participants')->where('student_id',10)->first();
    checkPhoto($saved->first_name==='Test' && $saved->last_name==='New' && $saved->student_reference==='new-photo', 'identity comes from student record');
    $admin->update($makeStudentRequest(10), 'participants', $saved->participant_id);
    $saved=DB::table('competition_participants')->where('student_id',10)->first();
    checkPhoto($saved->first_name==='Test' && $saved->student_reference==='new-photo', 'editing cannot replace student identity');
    $invalidCreate=tempnam(sys_get_temp_dir(), 'adfc-invalid-'); file_put_contents($invalidCreate, 'not an image');
    try { $admin->store($create(new UploadedFile($invalidCreate, 'fake.png', 'image/png', null, true), 'invalid-photo'), 'participants'); checkPhoto(false, 'invalid photo blocks participant creation'); } catch (ValidationException $e) { checkPhoto(!DB::table('competition_participants')->where('student_reference','invalid-photo')->exists(), 'invalid photo blocks participant creation'); } finally { if (is_file($invalidCreate)) unlink($invalidCreate); }
    DB::table('competition_participant_photos')->where('participant_id',$newId)->delete();
    unlink($temp.'/app/private/participant-photos/'.$newPhoto->filename);
    $controller->store(photoRequest(pngUpload()), 1);
    $first=DB::table('competition_participant_photos')->where('participant_id',1)->value('filename');
    checkPhoto(!(bool)DB::table('competition_participant_photos')->where('participant_id',1)->value('is_public'), 'new photo is private by default');
    checkPhoto(is_file($temp.'/app/private/participant-photos/'.$first), 'photo stored privately');
    checkPhoto($controller->show(1)->getStatusCode() === 200, 'saved photo can be displayed');
    try { $controller->store(photoRequest(null), 1); checkPhoto(false, 'missing photo rejected'); } catch (ValidationException $e) { checkPhoto(true, 'missing photo rejected'); }
    $invalid=tempnam(sys_get_temp_dir(), 'adfc-invalid-'); file_put_contents($invalid, 'not an image');
    try { $controller->store(photoRequest(new UploadedFile($invalid, 'image.png', 'image/png', null, true)), 1); checkPhoto(false, 'invalid image rejected'); } catch (ValidationException $e) { checkPhoto(true, 'invalid image rejected'); } finally { if (is_file($invalid)) unlink($invalid); }
    checkPhoto(DB::table('competition_participant_photos')->where('participant_id',1)->value('filename') === $first, 'failed validation preserves original');
    DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'Public test','is_published'=>1],['event_id'=>2,'event_name'=>'Private test','is_published'=>0]]);
    DB::table('competition_entries')->insert([['event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered','entry_code'=>'A'],['event_id'=>2,'participant_id'=>1,'team_id'=>null,'status'=>'Registered','entry_code'=>'B']]);
    $public=new App\Http\Controllers\PublicParticipantController();
    $denied=function (int $event, int $participant) use ($public): bool { try { $public->photo($event,$participant); return false; } catch (\Symfony\Component\HttpKernel\Exception\HttpException $e) { return $e->getStatusCode()===404; } };
    checkPhoto($denied(1,1), 'private photo not accessible publicly');
    $approval=Request::create('/', 'POST', ['filename'=>$first,'is_public'=>1]); $approval->setLaravelSession($session); $controller->visibility($approval,1);
    checkPhoto($public->photo(1,1)->getStatusCode()===200 && $denied(2,1) && $denied(1,99), 'approval requires matching published event and participant');
    DB::table('competition_entries')->where('event_id',1)->update(['status'=>'Withdrawn']);
    checkPhoto($denied(1,1), 'withdrawn entry cannot expose photo');
    DB::table('competition_entries')->insert(['event_id'=>1,'participant_id'=>null,'team_id'=>10,'status'=>'Registered','entry_code'=>'TEAM']);
    DB::table('competition_team_members')->insert(['team_id'=>10,'participant_id'=>1]);
    checkPhoto($public->photo(1,1)->getStatusCode()===200, 'registered team member can display approved photo');
    DB::table('competitions')->where('event_id',1)->update(['is_published'=>0]);
    checkPhoto($denied(1,1), 'event withdrawal blocks subsequent photo access');
    DB::table('competitions')->where('event_id',1)->update(['is_published'=>1]);
    $controller->store(photoRequest(pngUpload()), 1);
    $second=DB::table('competition_participant_photos')->where('participant_id',1)->value('filename');
    checkPhoto($second !== $first && !is_file($temp.'/app/private/participant-photos/'.$first), 'replacement removes old file after saving');
    checkPhoto($denied(1,1), 'replacing photo resets public approval');
    $controller->visibility($approval,1);
    checkPhoto($denied(1,1), 'stale approval cannot expose replacement');
    $approval2=Request::create('/', 'POST', ['filename'=>$second,'is_public'=>1]); $approval2->setLaravelSession($session); $controller->visibility($approval2,1);
    $withdraw=Request::create('/', 'POST', ['filename'=>$second,'is_public'=>0]); $withdraw->setLaravelSession($session); $controller->visibility($withdraw,1);
    checkPhoto($denied(1,1), 'withdrawal of approval blocks subsequent access');
    $controller->destroy(1);
    checkPhoto(!DB::table('competition_participant_photos')->exists() && !is_file($temp.'/app/private/participant-photos/'.$second) && DB::table('competition_participants')->where('participant_id',1)->exists(), 'removing photo preserves participant');
} finally {
    if (is_dir($temp)) { $items=new RecursiveIteratorIterator(new RecursiveDirectoryIterator($temp, FilesystemIterator::SKIP_DOTS), RecursiveIteratorIterator::CHILD_FIRST); foreach ($items as $item) { $item->isDir() ? rmdir($item->getPathname()) : unlink($item->getPathname()); } rmdir($temp); }
}
echo "\n$checks checks, $failures failures\n";
exit($failures ? 1 : 0);