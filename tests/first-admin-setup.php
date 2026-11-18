<?php
/** Isolated SQLite tests; never use the configured shared database. */
declare(strict_types=1);
use App\Support\FirstAdminSetup;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

require dirname(__DIR__).'/vendor/autoload.php';
$app=require dirname(__DIR__).'/bootstrap/app.php';
$kernel=$app->make(Illuminate\Contracts\Http\Kernel::class); $kernel->bootstrap();
config(['database.default'=>'first_admin_test','database.connections.first_admin_test'=>['driver'=>'sqlite','database'=>':memory:','prefix'=>'','foreign_key_constraints'=>true],'session.driver'=>'array','cache.default'=>'array']);
DB::purge('first_admin_test');
if (DB::connection()->getDatabaseName() !== ':memory:') throw new RuntimeException('Refusing to touch a non-test database');
$temp=sys_get_temp_dir().DIRECTORY_SEPARATOR.'adfc-setup-test-'.bin2hex(random_bytes(8));
mkdir($temp.DIRECTORY_SEPARATOR.'app'.DIRECTORY_SEPARATOR.'private', 0700, true); $app->useStoragePath($temp);
Schema::create('users', function(Blueprint $t){$t->increments('user_id');$t->string('user_uid')->unique();$t->string('username')->unique();$t->string('full_name');$t->string('password_hash');$t->string('status');$t->boolean('must_change_password');});
Schema::create('access_roles', function(Blueprint $t){$t->increments('role_id');$t->string('role_name')->unique();$t->text('description')->nullable();$t->boolean('is_active');});
Schema::create('user_access_roles', function(Blueprint $t){$t->integer('user_id');$t->integer('role_id');$t->string('module_code');$t->primary(['user_id','role_id','module_code']);});
Schema::create('system_settings', function(Blueprint $t){$t->increments('setting_id');$t->string('module_code');$t->string('setting_key');$t->text('setting_value')->nullable();$t->unique(['module_code','setting_key']);});
function ck(bool $v,string $name):void {echo ($v?'PASS ':'FAIL ').$name.PHP_EOL;if(!$v)exit(1);}
function code(string $token, int $time):void {file_put_contents(FirstAdminSetup::tokenFile(), $time.':'.hash('sha256',$token));}
$token=str_repeat('a',64); $data=['setup_token'=>$token,'username'=>'eventadmin','full_name'=>'Event Admin','password'=>'test-pass-12345'];
try {FirstAdminSetup::create($data);ck(false,'missing setup token denied');}catch(ValidationException $e){ck(true,'missing setup token denied');}
code($token,time()-5); try {FirstAdminSetup::create($data);ck(false,'expired token denied');}catch(ValidationException $e){ck(true,'expired token denied');}
code($token,time()+1800); try {FirstAdminSetup::create(array_replace($data,['setup_token'=>str_repeat('b',64)]));ck(false,'incorrect token denied');}catch(ValidationException $e){ck(true,'incorrect token denied');}
FirstAdminSetup::create($data); $user=DB::table('users')->where('username','eventadmin')->first();
ck($user && Hash::check($data['password'],$user->password_hash) && DB::table('user_access_roles')->where('user_id',$user->user_id)->where('module_code','event')->exists(), 'first admin created with hashed password and scoped role');
ck(DB::table('system_settings')->where('setting_key',FirstAdminSetup::MARKER)->exists() && !file_exists(FirstAdminSetup::tokenFile()),'permanent marker saved and token consumed');
code($token,time()+1800); try {FirstAdminSetup::create(array_replace($data,['username'=>'second']));ck(false,'second setup denied');}catch(ValidationException $e){ck(true,'second setup denied');}
DB::table('user_access_roles')->delete(); try {FirstAdminSetup::create(array_replace($data,['username'=>'third']));ck(false,'marker blocks setup after role removal');}catch(ValidationException $e){ck(true,'marker blocks setup after role removal');}
DB::table('system_settings')->delete(); DB::table('user_access_roles')->insert(['user_id'=>$user->user_id,'role_id'=>1,'module_code'=>'event']);
try {FirstAdminSetup::create(array_replace($data,['username'=>'fourth']));ck(false,'existing assignment blocks setup without marker');}catch(ValidationException $e){ck(true,'existing assignment blocks setup without marker');}
DB::table('user_access_roles')->delete(); DB::table('access_roles')->update(['is_active'=>false]);
try {FirstAdminSetup::create(array_replace($data,['username'=>'fifth']));ck(false,'inactive role cannot be reactivated');}catch(ValidationException $e){ck(true,'inactive role cannot be reactivated');}
DB::table('access_roles')->update(['is_active'=>true]);
try {FirstAdminSetup::create($data);ck(false,'duplicate username rejected');}catch(Illuminate\Database\UniqueConstraintViolationException $e){ck(DB::table('user_access_roles')->count()===0 && DB::table('system_settings')->count()===0,'duplicate username rolls back all changes');}
$remote=Request::create('http://localhost/first-admin-setup','GET',[],[],[],['REMOTE_ADDR'=>'192.168.1.5']); $response=$kernel->handle($remote); ck($response->getStatusCode()===404,'remote setup page denied');
$untrusted=Request::create('http://evil.example/first-admin-setup','GET',[],[],[],['REMOTE_ADDR'=>'127.0.0.1']); $response=$kernel->handle($untrusted); ck($response->getStatusCode()===404,'untrusted host denied');
$local=Request::create('http://localhost/first-admin-setup','GET',[],[],[],['REMOTE_ADDR'=>'127.0.0.1']); $response=$kernel->handle($local); ck($response->getStatusCode()===200 && str_contains($response->getContent(),'Create the first admin'),'local setup form renders');
@unlink(FirstAdminSetup::tokenFile()); rmdir($temp.DIRECTORY_SEPARATOR.'app'.DIRECTORY_SEPARATOR.'private'); rmdir($temp.DIRECTORY_SEPARATOR.'app'); rmdir($temp);