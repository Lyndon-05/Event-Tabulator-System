<?php
/** Isolated SQLite staff provisioning tests; never connects to configured database. */
declare(strict_types=1);
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;
require dirname(__DIR__).'/vendor/autoload.php';
$app=require dirname(__DIR__).'/bootstrap/app.php'; $kernel=$app->make(Illuminate\Contracts\Http\Kernel::class); $kernel->bootstrap();
app()->instance('request', Request::create('http://localhost/'));
config(['database.default'=>'staff_test','database.connections.staff_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>'','foreign_key_constraints'=>true],'session.driver'=>'array','cache.default'=>'array']); DB::purge('staff_test');
if(DB::connection()->getDatabaseName()!==':memory:') throw new RuntimeException('Isolated database required');
Schema::create('users',function(Blueprint $t){$t->increments('user_id');$t->string('user_uid')->nullable()->unique();$t->string('username')->unique();$t->string('full_name');$t->string('password_hash');$t->string('status');$t->integer('student_id')->nullable();$t->boolean('must_change_password')->default(false);});
Schema::create('students',function(Blueprint $t){$t->increments('student_id');$t->string('student_number')->nullable();$t->string('first_name');$t->string('last_name');$t->string('record_status');});
Schema::create('competition_participants',function(Blueprint $t){$t->increments('participant_id');$t->integer('student_id')->nullable();$t->string('status');$t->string('first_name');$t->string('last_name');});
Schema::create('enrollments',function(Blueprint $t){$t->increments('enrollment_id');$t->integer('student_id');$t->string('enrollment_status');});
Schema::create('employee_details',function(Blueprint $t){$t->integer('user_id')->primary();$t->string('employee_code');$t->string('employment_status');});
Schema::create('access_roles',function(Blueprint $t){$t->increments('role_id');$t->string('role_name')->unique();$t->text('description')->nullable();$t->boolean('is_active');});
Schema::create('user_access_roles',function(Blueprint $t){$t->integer('user_id');$t->integer('role_id');$t->string('module_code');$t->primary(['user_id','role_id','module_code']);$t->foreign('user_id')->references('user_id')->on('users');$t->foreign('role_id')->references('role_id')->on('access_roles');});
Schema::create('competition_staff_requests',function(Blueprint $t){$t->increments('id');$t->string('full_name');$t->string('username')->unique();$t->string('password_hash');$t->string('requested_role');$t->string('status');$t->integer('reviewed_by')->nullable();$t->timestamp('reviewed_at')->nullable();$t->integer('user_id')->nullable();$t->timestamps();});
Schema::create('competitions',function(Blueprint $t){$t->increments('event_id');$t->string('event_name');$t->string('event_category');$t->date('event_date')->nullable();$t->string('status');$t->text('description')->nullable();$t->integer('created_by')->nullable();$t->string('record_uuid')->nullable();$t->boolean('is_published')->default(false);});
Schema::create('competition_pageant_panel_judges',function(Blueprint $t){$t->increments('id');$t->integer('event_id');$t->integer('primary_user_id');$t->integer('backup_user_id');$t->integer('active_user_id');$t->string('label');$t->timestamp('deleted_at')->nullable();});
Schema::create('competition_pageant_categories',function(Blueprint $t){$t->increments('id');$t->integer('event_id');$t->integer('category_order');$t->string('name');$t->decimal('maximum_score');$t->timestamp('closed_at')->nullable();});
Schema::create('competition_entries',function(Blueprint $t){$t->increments('entry_id');$t->integer('event_id');$t->integer('participant_id')->nullable();$t->integer('team_id')->nullable();$t->string('status');$t->string('entry_code');});
Schema::create('competition_criteria',function(Blueprint $t){$t->increments('criterion_id');$t->integer('event_id');$t->string('criterion_name');$t->decimal('weight_percentage');$t->decimal('maximum_score');$t->integer('display_order');$t->text('description')->nullable();$t->string('record_uuid');});
Schema::create('competition_scores',function(Blueprint $t){$t->increments('score_id');$t->integer('criterion_id');});
DB::table('competitions')->insert([['event_id'=>1,'event_name'=>'Mr. & Ms. ADFC','event_category'=>'Pageant','status'=>'Upcoming','is_published'=>1],['event_id'=>2,'event_name'=>'Private Event Sentinel','event_category'=>'Sports','status'=>'Upcoming','is_published'=>0]]);
DB::table('users')->insert(['user_id'=>1,'username'=>'admin','full_name'=>'Admin','password_hash'=>Hash::make('admin-password'),'status'=>'Active']);
DB::table('access_roles')->insert([['role_id'=>1,'role_name'=>'Event Tabulation Administrator','is_active'=>1],['role_id'=>4,'role_name'=>'Event Tabulation Organizer','is_active'=>0]]);
DB::table('user_access_roles')->insert(['user_id'=>1,'role_id'=>1,'module_code'=>'event']);
$session=app('session.store'); $session->start(); $session->put('admin_id',1);
function reqStaff(array $data): Request { $r=Request::create('/','POST',$data);$r->setLaravelSession(app('session.store'));return $r; }
function okStaff(bool $ok,string $label):void{echo ($ok?'PASS ':'FAIL ').$label.PHP_EOL;if(!$ok)exit(1);}
$registration=new App\Http\Controllers\StaffRegistrationController(); $accounts=new App\Http\Controllers\StaffApplicationsController(); $login=new App\Http\Controllers\LoginController();
$payload=['full_name'=>'Judge Applicant','username'=>'judge1','password'=>'judge-password','password_confirmation'=>'judge-password'];
try{$registration->store(reqStaff($payload),'judge');okStaff(false,'judge registration denied');}catch(Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e){okStaff(!DB::table('competition_staff_requests')->where('username','judge1')->exists(),'judge registration denied without mutation');}
DB::table('competition_staff_requests')->insert(['full_name'=>'Old Judge','username'=>'oldjudge','password_hash'=>'hash','requested_role'=>'Judge','status'=>'Pending','created_at'=>now(),'updated_at'=>now()]);
$application=DB::table('competition_staff_requests')->where('username','oldjudge')->first();
try{$accounts->review(reqStaff(['decision'=>'approve']),$application->id);okStaff(false,'legacy judge approval denied');}catch(ValidationException $e){okStaff(!DB::table('users')->where('username','oldjudge')->exists(),'legacy judge approval denied without account');}
$accounts->review(reqStaff(['decision'=>'reject']),$application->id);
okStaff(DB::table('competition_staff_requests')->where('id',$application->id)->value('status')==='Rejected','legacy judge application can be rejected');
$session->flush(); $session->put('admin_id',1);
DB::table('students')->insert(['student_id'=>1,'student_number'=>'S1','first_name'=>'Student','last_name'=>'One','record_status'=>'Active']);
DB::table('users')->insert([['user_id'=>30,'username'=>'employee1','full_name'=>'Employee One','password_hash'=>Hash::make('employee-password'),'status'=>'Active','student_id'=>null],['user_id'=>31,'username'=>'student1','full_name'=>'Student One','password_hash'=>Hash::make('student-password'),'status'=>'Active','student_id'=>1]]);
DB::table('employee_details')->insert(['user_id'=>30,'employee_code'=>'E1','employment_status'=>'Active']);
DB::table('access_roles')->where('role_id',4)->update(['is_active'=>1]);
$accounts->assignExisting(reqStaff(['role'=>'Event Organizer','user_id'=>30]));
$accounts->assignExisting(reqStaff(['role'=>'Tabulator','user_id'=>31]));
okStaff(App\Support\EventRoles::has(DB::table('users')->where('user_id',30)->first(),'Event Organizer') && App\Support\EventRoles::has(DB::table('users')->where('user_id',31)->first(),'Tabulator') && Hash::check('student-password',DB::table('users')->where('user_id',31)->value('password_hash')),'existing employee and student get scoped roles without changing passwords');
try{$accounts->assignExisting(reqStaff(['role'=>'Event Organizer','user_id'=>31]));okStaff(false,'student organizer denied');}catch(ValidationException $e){okStaff(true,'student organizer denied');}
try{$accounts->assignExisting(reqStaff(['role'=>'Tabulator','user_id'=>31]));okStaff(false,'duplicate denied');}catch(ValidationException $e){okStaff(true,'duplicate role denied');}
$session->flush(); $response=$login->loginRole(reqStaff(['username'=>'student1','password'=>'student-password']),'tabulator');okStaff(str_contains($response->getTargetUrl(),'/staff/sports'),'student tabulator signs in with existing account');
$session->flush(); $session->put('admin_id',1); $registration->store(reqStaff(array_replace($payload,['username'=>'reject1'])),'organizer');$id=DB::table('competition_staff_requests')->where('username','reject1')->value('id');$accounts->review(reqStaff(['decision'=>'reject']),$id);
okStaff(!DB::table('users')->where('username','reject1')->exists() && DB::table('competition_staff_requests')->where('id',$id)->value('password_hash')==='', 'rejection creates no account and clears hash');
$registration->store(reqStaff(array_replace($payload,['username'=>'managed1'])),'tabulator');
$id=DB::table('competition_staff_requests')->where('username','managed1')->value('id');
$accounts->review(reqStaff(['decision'=>'approve']),$id);
$managedId=DB::table('competition_staff_requests')->where('id',$id)->value('user_id');
$accounts->updateAccount(reqStaff(['full_name'=>'Updated Person','username'=>'updated-person']),$managedId);
okStaff(DB::table('users')->where('user_id',$managedId)->value('username')==='updated-person' && DB::table('competition_staff_requests')->where('id',$id)->value('full_name')==='Updated Person','application-created account can be edited');
try { $accounts->updateAccount(reqStaff(['full_name'=>'Bad','username'=>'student1']),$managedId); okStaff(false,'duplicate username rejected'); } catch (ValidationException $e) { okStaff(DB::table('users')->where('user_id',$managedId)->value('username')==='updated-person','duplicate username rejected without mutation'); }
try { $accounts->updateAccount(reqStaff(['full_name'=>'Bad','username'=>'other']),31); okStaff(false,'shared student editing denied'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) { okStaff(true,'shared student editing denied'); }
$accounts->updateAccount(reqStaff(['full_name'=>'Judge Applicant','username'=>'managed1']),$managedId);
$reset=['current_password'=>'admin-password','password'=>'temporary-pass','password_confirmation'=>'temporary-pass'];
try {$accounts->resetPassword(reqStaff($reset),31);okStaff(false,'existing OneCampus account reset denied');} catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {okStaff(Hash::check('student-password',DB::table('users')->where('user_id',31)->value('password_hash')),'existing OneCampus account reset denied');}
try {$accounts->resetPassword(reqStaff(array_replace($reset,['current_password'=>'wrong'])),$managedId);okStaff(false,'incorrect administrator password denied');} catch (ValidationException $e) {okStaff(true,'incorrect administrator password denied');}
$accounts->resetPassword(reqStaff($reset),$managedId);
$managed=DB::table('users')->where('user_id',$managedId)->first();
okStaff(Hash::check('temporary-pass',$managed->password_hash) && $managed->must_change_password,'application account reset requires password change');
$session->flush(); $response=$login->loginRole(reqStaff(['username'=>'managed1','password'=>'temporary-pass']),'tabulator');
okStaff(str_contains($response->getTargetUrl(),'/staff/change-password') && !$session->has('tabulator_id'),'temporary password cannot access workspace');
$passwordController = new App\Http\Controllers\TemporaryPasswordController();
$response = $passwordController->update(reqStaff(['current_password'=>'temporary-pass','password'=>'personal-password','password_confirmation'=>'personal-password']));
okStaff(str_contains($response->getTargetUrl(),'/login') && !$session->has('password_change_user') && Hash::check('personal-password', DB::table('users')->where('user_id',$managedId)->value('password_hash')) && !DB::table('users')->where('user_id',$managedId)->value('must_change_password'), 'tabulator can change temporary password');
$session->flush();
$response = $login->loginRole(reqStaff(['username'=>'managed1','password'=>'personal-password']),'tabulator');
okStaff(str_contains($response->getTargetUrl(),'/staff/sports') && (int)$session->get('tabulator_id') === (int)$managedId, 'tabulator can sign in with changed password');
$session->flush(); $session->put('admin_id',1);
$accounts->removeAccess(reqStaff([]),$managedId);
okStaff(DB::table('users')->where('user_id',$managedId)->exists() && DB::table('competition_staff_requests')->where('id',$id)->exists() && !App\Support\EventRoles::has(DB::table('users')->where('user_id',$managedId)->first(),'Tabulator'),'access removal preserves account and application');
$session->flush(); $login->loginRole(reqStaff(['username'=>'managed1','password'=>'personal-password']),'tabulator');
okStaff(!$session->has('tabulator_id'),'removed access prevents sign in');
$session->flush();
$response = $login->loginRole(reqStaff(['username'=>'managed1','password'=>'temporary-pass']),'tabulator');
okStaff(!$session->has('tabulator_id') && !$session->has('password_change_user'), 'temporary password no longer grants access after change');
$session->flush(); $session->put('admin_id',1); view()->share('errors',new Illuminate\Support\ViewErrorBag());
DB::table('users')->insert(['user_id'=>20,'username'=>'organizer1','full_name'=>'Event Organizer','password_hash'=>Hash::make('organizer-pass'),'status'=>'Active']);
DB::table('access_roles')->where('role_id',4)->update(['is_active'=>1]);
DB::table('user_access_roles')->insert(['user_id'=>20,'role_id'=>4,'module_code'=>'event']);
$session->flush(); $login->loginRole(reqStaff(['username'=>'organizer1','password'=>'organizer-pass']),'organizer');
$workspace=(new App\Http\Controllers\StaffWorkspaceController())->show(reqStaff([]));
okStaff($workspace->getStatusCode()===200 && str_contains($workspace->getContent(),'Create event') && str_contains($workspace->getContent(),'Private Event Sentinel'),'organizer can access event management and unpublished events');
okStaff(str_contains($workspace->headers->get('Cache-Control'),'no-store'),'organizer workspace is private');
$guard = new App\Http\Middleware\Organizer();
$organizerRequest = reqStaff(['event_name'=>'Organizer Test','event_category'=>'Pageant','status'=>'Upcoming']);
$allowed = $guard->handle($organizerRequest, fn () => response('allowed'));
okStaff($allowed->getContent()==='allowed','active organizer passes authorization');
$criteriaController = new App\Http\Controllers\OrganizerCriteriaController();
$criteriaPage = $criteriaController->index(reqStaff([]))->getContent();
okStaff(str_contains($criteriaPage,'Mr. &amp; Ms. ADFC') && str_contains($criteriaPage,'Miss Sports') && !str_contains($criteriaPage,'Current scoring limitation'), 'organizer criteria shows separate pageant navigation without limitation notice');
okStaff(str_contains($criteriaPage,'value="Mr. &amp; Ms. ADFC" readonly aria-readonly="true"') && !str_contains($criteriaPage,'<select name="event_id"'), 'organizer pageant field is fixed and read-only');
okStaff(str_contains($criteriaPage, 'Formal Wear and Evening Gown') && str_contains($criteriaPage, 'Preliminary Q&amp;A') && !str_contains($criteriaPage, 'Sports Execution'), 'selected pageant shows its own category suggestions');
$criteriaRequest = reqStaff(['_pageant'=>'mr-ms-adfc','event_id'=>1,'criterion_name'=>'Talent','weight_percentage'=>100,'maximum_score'=>100,'display_order'=>1]);
$criteriaController->store($criteriaRequest, new App\Http\Controllers\AdminController());
okStaff(DB::table('competition_criteria')->where('criterion_name','Talent')->exists(), 'organizer can create pageant criteria');
$criterionId = DB::table('competition_criteria')->where('criterion_name','Talent')->value('criterion_id');
$criteriaController->update(reqStaff(['_pageant'=>'mr-ms-adfc','event_id'=>1,'criterion_name'=>'Talent revised','weight_percentage'=>100,'maximum_score'=>100,'display_order'=>1]), $criterionId, new App\Http\Controllers\AdminController());
okStaff(DB::table('competition_criteria')->where('criterion_id',$criterionId)->value('criterion_name')==='Talent revised', 'organizer can edit pageant criteria before setup');
$adminCriteria = new App\Http\Controllers\AdminController();
$extra = ['_pageant'=>'mr-ms-adfc','event_id'=>1,'criterion_name'=>'Extra','weight_percentage'=>'0.01','maximum_score'=>100,'display_order'=>2];
try { $criteriaController->store(reqStaff($extra), $adminCriteria); okStaff(false,'organizer over 100 rejected'); } catch (ValidationException $e) { okStaff(!DB::table('competition_criteria')->where('criterion_name','Extra')->exists(),'organizer over 100 rejected'); }
try { $adminCriteria->store(reqStaff($extra), 'criteria'); okStaff(false,'administrator over 100 rejected'); } catch (ValidationException $e) { okStaff(isset($e->errors()['weight_percentage']),'administrator over 100 rejected'); }
$criteriaController->update(reqStaff(['_pageant'=>'mr-ms-adfc','event_id'=>1,'criterion_name'=>'Talent revised','weight_percentage'=>'99.99','maximum_score'=>100,'display_order'=>1]), $criterionId, $adminCriteria);
$adminCriteria->store(reqStaff($extra), 'criteria');
$extraId = DB::table('competition_criteria')->where('criterion_name','Extra')->value('criterion_id');
try { $adminCriteria->update(reqStaff(array_replace($extra,['weight_percentage'=>'0.02'])), 'criteria', $extraId); okStaff(false,'edit above 100 rejected'); } catch (ValidationException $e) { okStaff((float) DB::table('competition_criteria')->where('criterion_id',$extraId)->value('weight_percentage') === 0.01,'edit above 100 rejected without mutation'); }
DB::table('competition_criteria')->where('criterion_id',$extraId)->update(['weight_percentage'=>5]);
$adminCriteria->update(reqStaff(array_replace($extra,['weight_percentage'=>4])), 'criteria', $extraId);
okStaff((float) DB::table('competition_criteria')->where('criterion_id',$extraId)->value('weight_percentage') === 4.0, 'existing over-limit total can be reduced incrementally');
try { $adminCriteria->update(reqStaff(array_replace($extra,['weight_percentage'=>5])), 'criteria', $extraId); okStaff(false,'over-limit increase rejected'); } catch (ValidationException $e) { okStaff(true,'over-limit increase rejected'); }
DB::table('competition_criteria')->where('criterion_id',$extraId)->delete();
$criteriaController->update(reqStaff(['_pageant'=>'mr-ms-adfc','event_id'=>1,'criterion_name'=>'Talent revised','weight_percentage'=>100,'maximum_score'=>100,'display_order'=>1]), $criterionId, $adminCriteria);
$criteriaPage = $criteriaController->index(reqStaff([]))->getContent();
okStaff(str_contains($criteriaPage, 'Total category weight: 100.00% / 100%'), 'criteria page displays event total');
try { $criteriaController->store(reqStaff(['_pageant'=>'mr-ms-adfc','event_id'=>2,'criterion_name'=>'Other','weight_percentage'=>100,'maximum_score'=>100,'display_order'=>1]), new App\Http\Controllers\AdminController()); okStaff(false,'organizer cannot modify non-pageant criteria'); } catch (ValidationException $e) { okStaff(true,'organizer cannot modify non-pageant criteria'); }
try { $criteriaController->store(reqStaff(['_pageant'=>'miss-sports','event_id'=>1,'criterion_name'=>'Mismatch','weight_percentage'=>100,'maximum_score'=>100,'display_order'=>1]), new App\Http\Controllers\AdminController()); okStaff(false,'organizer cannot change selected pageant'); } catch (ValidationException $e) { okStaff(!DB::table('competition_criteria')->where('criterion_name','Mismatch')->exists(),'organizer cannot change selected pageant'); }
$overview=(new App\Http\Controllers\OrganizerPageantOverviewController())->index($organizerRequest);
okStaff(str_contains($overview->getContent(),'Pageant overview') && str_contains($overview->getContent(),'Mr. &amp; Ms. ADFC') && str_contains($overview->getContent(),'read-only') && !str_contains($overview->getContent(),'Activate backup'),'organizer sees account-free read-only pageant overview');
DB::table('competition_pageant_categories')->insert([['event_id'=>1,'category_order'=>1,'name'=>'Best in Swimsuit','maximum_score'=>20,'closed_at'=>now()],['event_id'=>1,'category_order'=>2,'name'=>'Best in Talent','maximum_score'=>20,'closed_at'=>null]]);
DB::table('competition_pageant_panel_judges')->insert(['event_id'=>1,'label'=>'Judge One','primary_user_id'=>20,'backup_user_id'=>30,'active_user_id'=>30]);
DB::table('competition_participants')->insert(['participant_id'=>1,'student_id'=>1,'status'=>'Active','first_name'=>'Casey','last_name'=>'Cruz']);
DB::table('competition_entries')->insert(['event_id'=>1,'participant_id'=>1,'team_id'=>null,'status'=>'Registered','entry_code'=>'0001']);
$overview=(new App\Http\Controllers\OrganizerPageantOverviewController())->index($organizerRequest)->getContent();
okStaff(str_contains($overview,'Best in Swimsuit') && str_contains($overview,'Saved</span>') && str_contains($overview,'Current</span>') && str_contains($overview,'Backup active') && str_contains($overview,'0001') && str_contains($overview,'Casey') && str_contains($overview,'aria-valuetext="1 of 2 categories saved"'),'organizer overview shows progress, backup and candidates');
okStaff(str_contains($overview,'organizer-navigation.css') && str_contains($overview,'organizer-app') && str_contains($overview,'<details class="staff-card organizer-pageant-card organizer-pageant-collapsible"') && str_contains($overview,'View details'), 'organizer uses pinned navigation and collapsible pageant cards');
try { $legacy=Request::create('/','POST',['primary_user_id'=>1]); $legacy->attributes->set('pageantManager',(object)['role'=>'Event Organizer']); (new App\Http\Controllers\PageantPairController())->store($legacy,1); okStaff(false,'organizer legacy assignment denied'); } catch (Symfony\Component\HttpKernel\Exception\HttpException $e) { okStaff($e->getStatusCode()===403,'organizer legacy assignment denied'); }
(new App\Http\Controllers\OrganizerEventController())->store($organizerRequest, new App\Http\Controllers\AdminController());
$created = DB::table('competitions')->where('event_name','Organizer Test')->first();
okStaff($created && $created->created_by == 20 && !$created->is_published,'organizer creates an unpublished event attributed to their account');
$edit = reqStaff(['event_name'=>'Edited Event','event_category'=>'Pageant','status'=>'Ongoing']);
(new App\Http\Controllers\OrganizerEventController())->update($edit, $created->event_id, new App\Http\Controllers\AdminController());
okStaff(DB::table('competitions')->where('event_id',$created->event_id)->value('event_name')==='Edited Event','organizer can edit event');
$session->put('staff_role','Judge');
okStaff($guard->handle($organizerRequest, fn () => response('allowed'))->getStatusCode()===302,'non-organizer denied management');
$session->put('staff_role','Event Organizer');
Schema::drop('competitions');
$workspace=(new App\Http\Controllers\StaffWorkspaceController())->show(reqStaff([]));
okStaff(str_contains($workspace->getContent(),'Event information is unavailable') && !str_contains($workspace->getContent(),'No published events yet'),'database outage is distinct from empty event list');
okStaff(!str_contains($workspace->getContent(),'In your workspace'),'event counts hidden during database outage');
$session->flush(); $session->put('admin_id',1);
DB::table('access_roles')->where('role_id',4)->update(['is_active'=>0]);$registration->store(reqStaff(array_replace($payload,['username'=>'pending1'])),'organizer');$id=DB::table('competition_staff_requests')->where('username','pending1')->value('id');
try{$accounts->review(reqStaff(['decision'=>'approve']),$id);okStaff(false,'inactive role blocks approval');}catch(ValidationException $e){okStaff(DB::table('competition_staff_requests')->where('id',$id)->value('status')==='Pending' && !DB::table('users')->where('username','pending1')->exists(),'inactive role blocks approval without mutation');}
try{$accounts->create(reqStaff(['full_name'=>'Admin','username'=>'bad','role'=>'Administrator','password'=>'temporary-pass','password_confirmation'=>'temporary-pass']));okStaff(false,'administrator role rejected');}catch(ValidationException $e){okStaff(true,'administrator role rejected');}
$existingRoleCount=DB::table('user_access_roles')->count();
try{$registration->store(reqStaff(array_replace($payload,['username'=>'student1'])),'tabulator');okStaff(false,'existing username rejected');}catch(ValidationException $e){okStaff(DB::table('user_access_roles')->count()===$existingRoleCount,'existing username rejected without role assignment');}
$registration->store(reqStaff(array_replace($payload,['username'=>'collision'])),'tabulator');$collision=DB::table('competition_staff_requests')->where('username','collision')->first();
DB::table('users')->insert(['username'=>'collision','full_name'=>'Existing user','password_hash'=>Hash::make('different-password'),'status'=>'Active']);
try{$accounts->review(reqStaff(['decision'=>'approve']),$collision->id);okStaff(false,'existing account collision denied');}catch(ValidationException $e){okStaff(DB::table('competition_staff_requests')->where('id',$collision->id)->value('status')==='Pending' && DB::table('user_access_roles')->count()===$existingRoleCount,'existing account collision denied without mutation');}
$anon=Request::create('http://localhost/staff/accounts','POST',['full_name'=>'Bad'],[],[],['HTTP_ACCEPT'=>'application/json']); $response=$kernel->handle($anon);okStaff($response->getStatusCode()!==200 && !DB::table('users')->where('username','bad')->exists(),'unauthorized request cannot create staff');