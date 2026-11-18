<?php
namespace App\Http\Controllers;

use App\Support\FirstAdminSetup;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Throwable;

class FirstAdminSetupController
{
    private function localOnly(Request $request): void
    {
        abort_unless(in_array($request->server('REMOTE_ADDR'), ['127.0.0.1', '::1'], true)
            && in_array(strtolower($request->getHost()), ['127.0.0.1', 'localhost', '::1', '[::1]'], true), 404);
    }

    public function show(Request $request)
    {
        $this->localOnly($request);
        return response()->view('first-admin-setup')->header('Cache-Control', 'no-store, private');
    }

    public function store(Request $request)
    {
        $this->localOnly($request);
        $request->session()->forget(['_old_input']);
        try {
            $data = $request->validate([
                'setup_token' => ['required', 'string', 'size:64'],
                'full_name' => ['required', 'string', 'max:150'],
                'username' => ['required', 'string', 'max:50', 'alpha_dash:ascii'],
                'password' => ['required', 'string', 'min:12', 'max:72', 'confirmed'],
            ]);
        } catch (ValidationException $e) {
            return redirect()->route('first-admin.setup')->withErrors($e->errors())->header('Cache-Control', 'no-store, private');
        }
        try { FirstAdminSetup::create($data); }
        catch (UniqueConstraintViolationException $e) { return redirect()->route('first-admin.setup')->withErrors(['username' => 'That username is already in use.'])->header('Cache-Control', 'no-store, private'); }
        catch (ValidationException $e) { return redirect()->route('first-admin.setup')->withErrors($e->errors())->header('Cache-Control', 'no-store, private'); }
        catch (Throwable $e) { report($e); return redirect()->route('first-admin.setup')->withErrors(['setup_token' => 'Setup could not be completed. Check the database connection, schema and permissions with your administrator.'])->header('Cache-Control', 'no-store, private'); }
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('login')->with('status', 'First event administrator created. Sign in with the password you chose.')->header('Cache-Control', 'no-store, private');
    }
}