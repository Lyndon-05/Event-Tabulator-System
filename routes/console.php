<?php
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

Artisan::command('event-admin:setup-code', function () {
    $path = \App\Support\FirstAdminSetup::tokenFile();
    $directory = dirname($path);
    if (!is_dir($directory) && !mkdir($directory, 0700, true) && !is_dir($directory)) { $this->error('Could not create private storage.'); return 1; }
    $token = bin2hex(random_bytes(32));
    $handle = @fopen($path, 'x');
    if (!$handle) { $this->error('A setup code file already exists. Remove the expired file locally before generating another.'); return 1; }
    try { if (fwrite($handle, (string) (time() + 1800).':'.hash('sha256', $token)) === false) throw new \RuntimeException('Cannot write setup code.'); }
    finally { fclose($handle); }
    @chmod($path, 0600);
    if (DIRECTORY_SEPARATOR === '\\') {
        $identity = trim((string) shell_exec('whoami'));
        if ($identity === '') { @unlink($path); $this->error('Unable to secure the setup code file.'); return 1; }
        $result = 1;
        exec('icacls '.escapeshellarg($path).' /inheritance:r /grant:r '.escapeshellarg($identity.':(F)').' >NUL 2>&1', $ignored, $result);
        if ($result !== 0) { @unlink($path); $this->error('Unable to restrict access to the setup code file.'); return 1; }
    }
    $this->info('One-time setup code (expires in 30 minutes; keep it private):');
    $this->line($token);
    return 0;
})->purpose('Generate a local first-administrator setup code');

Artisan::command('event-admin:create {username} {name}', function (string $username, string $name) {
    $validator = \Illuminate\Support\Facades\Validator::make(
        ['username' => $username, 'name' => $name],
        ['username' => ['required', 'string', 'max:50', 'alpha_dash:ascii', 'unique:users,username'], 'name' => ['required', 'string', 'max:150']]
    );
    if ($validator->fails()) { $this->error($validator->errors()->first()); return 1; }
    $password = $this->secret('Temporary password (8 to 72 characters)');
    if (!is_string($password) || strlen($password) < 8 || strlen($password) > 72 || $password !== $this->secret('Confirm temporary password')) {
        $this->error('Password is invalid or the confirmation did not match.'); return 1;
    }
    $role = DB::table('access_roles')->where('role_name', \App\Support\EventAdministrator::ROLE)->where('is_active', true)->first();
    if (!$role) { $this->error('The active Event Tabulation Administrator role must be provisioned by a OneCampus administrator first.'); return 1; }
    DB::transaction(function () use ($username, $name, $password, $role) {
        $lockedRole = DB::table('access_roles')->where('role_id', $role->role_id)->lockForUpdate()->first();
        if (!$lockedRole || !$lockedRole->is_active) throw new \RuntimeException('The event administrator role is no longer active.');
        $id = DB::table('users')->insertGetId(['username'=>$username, 'full_name'=>$name, 'password_hash'=>Hash::make($password), 'status'=>'Active', 'must_change_password'=>true, 'user_uid'=>(string) Str::uuid()]);
        DB::table('user_access_roles')->insert(['user_id'=>$id, 'role_id'=>$role->role_id, 'module_code'=>\App\Support\EventAdministrator::MODULE]);
        DB::table('system_settings')->insertOrIgnore(['module_code'=>\App\Support\EventAdministrator::MODULE, 'setting_key'=>\App\Support\FirstAdminSetup::MARKER, 'setting_value'=>'1']);
    });
    $this->info('Event-scoped administrator created. The temporary password must be changed on first sign-in.');
    return 0;
})->purpose('Create an administrator scoped to Event Tabulation');

