<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use PDO;
use Throwable;

class ConnectionSetupController
{
    private function localOnly(Request $request): void
    {
        // Never trust forwarded addresses or hostnames for this local tool.
        abort_unless(in_array($request->server('REMOTE_ADDR'), ['127.0.0.1', '::1'], true)
            && in_array(strtolower($request->getHost()), ['127.0.0.1', 'localhost', '::1', '[::1]'], true), 404);
    }

    public function show(Request $request)
    {
        $this->localOnly($request);
        $connection = config('database.default');
        $settings = config("database.connections.$connection", []);
        return response()->view('connection-setup', [
            'host' => $settings['host'] ?? '', 'port' => $settings['port'] ?? 3306,
            'database' => $settings['database'] ?? '',
        ])->header('Cache-Control', 'no-store');
    }

    private function result(array $result)
    {
        return redirect()->route('connection.setup')->with('connection_result', $result)->header('Cache-Control', 'no-store');
    }

    public function test(Request $request)
    {
        $this->localOnly($request);
        $data = $request->validate(['host' => ['required', 'ipv4'], 'port' => ['required', 'integer', 'between:1,65535']]);
        $connection = config('database.default');
        $settings = config("database.connections.$connection", []);
        // Only connect to the explicitly configured database endpoint. This prevents
        // a local browser page from redirecting database credentials to another host.
        if (!in_array($settings['driver'] ?? '', ['mysql', 'mariadb'], true)
            || !empty($settings['url']) || !empty($settings['unix_socket'])
            || $data['host'] !== ($settings['host'] ?? null)
            || (int) $data['port'] !== (int) ($settings['port'] ?? 3306)) {
            return $this->result(['type' => 'warning', 'message' => 'This address is not the configured database endpoint. No connection was attempted. Change DB_HOST and DB_PORT in the local .env file first, then restart the application.']);
        }

        try {
            $options = $settings['options'] ?? [];
            $options[PDO::ATTR_TIMEOUT] = 5;
            $name = 'connection_setup_test';
            config(["database.connections.$name" => array_merge($settings, ['options' => $options])]);
            try {
                DB::connection($name)->select('SELECT 1');
            } finally {
                DB::purge($name);
            }
            $result = ['type' => 'success', 'message' => 'Connected successfully to the configured database using this device’s settings.'];
        } catch (Throwable $exception) {
            $previous = $exception;
            while ($previous->getPrevious()) $previous = $previous->getPrevious();
            $code = $previous instanceof \PDOException ? ($previous->errorInfo[1] ?? null) : null;
            $message = match ((int) $code) {
                1044, 1045, 1698 => 'The server responded, but the database account was denied access. Check the username, password, and server permissions.',
                1049 => 'The server responded, but the configured database was not found.',
                default => 'Could not connect to the configured database. Check the server address, port, network, database credentials, and server permissions.',
            };
            $result = ['type' => 'error', 'message' => $message];
        }
        return $this->result($result);
    }
}