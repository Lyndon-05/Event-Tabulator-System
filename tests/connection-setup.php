<?php
/** Run: php tests/connection-setup.php. No external database is contacted. */
declare(strict_types=1);
use Illuminate\Contracts\Http\Kernel;
use Illuminate\Http\Request;

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$kernel = $app->make(Kernel::class);
$kernel->bootstrap();
config(['session.driver' => 'array', 'cache.default' => 'array', 'app.debug' => false,
    'database.default' => 'mysql', 'database.connections.mysql.host' => '192.168.109.211',
    'database.connections.mysql.port' => 3306, 'database.connections.mysql.database' => 'adfc_onecampus',
    'database.connections.mysql.username' => 'private-user', 'database.connections.mysql.password' => 'private-secret']);

function requestSetup(Kernel $kernel, string $method, string $host, string $address, array $data = []): \Symfony\Component\HttpFoundation\Response {
    $r = Request::create('http://'.$host.'/connection-setup', $method, $data, [], [], ['REMOTE_ADDR' => $address]);
    $response = $kernel->handle($r); $kernel->terminate($r, $response); return $response;
}
function checkSetup(bool $ok, string $label): void { echo ($ok ? 'PASS ' : 'FAIL ').$label.PHP_EOL; if (!$ok) exit(1); }
$page = requestSetup($kernel, 'GET', 'localhost', '127.0.0.1');
checkSetup($page->getStatusCode() === 200 && str_contains($page->getContent(), '192.168.109.211') && !str_contains($page->getContent(), 'private-secret') && !str_contains($page->getContent(), 'private-user'), 'local setup displays endpoint without credentials');
checkSetup(requestSetup($kernel, 'GET', 'localhost', '192.168.1.25')->getStatusCode() === 404, 'remote client denied');
checkSetup(requestSetup($kernel, 'GET', 'attacker.example', '127.0.0.1')->getStatusCode() === 404, 'untrusted host denied');
$controller = new App\Http\Controllers\ConnectionSetupController();
$r = Request::create('http://localhost/connection-setup', 'POST', ['host'=>'192.168.109.212', 'port'=>3306], [], [], ['REMOTE_ADDR'=>'127.0.0.1']);
$session = app('session.store'); $session->start(); $r->setLaravelSession($session);
$response = $controller->test($r);
checkSetup($response->getStatusCode() === 302 && str_contains($session->get('connection_result.message'), 'No connection was attempted'), 'different endpoint rejected without connecting');
try { $r = Request::create('http://localhost/connection-setup', 'POST', ['host'=>'invalid', 'port'=>3306], [], [], ['REMOTE_ADDR'=>'127.0.0.1']); $r->setLaravelSession($session); $controller->test($r); checkSetup(false, 'invalid address rejected'); } catch (Illuminate\Validation\ValidationException $e) { checkSetup(true, 'invalid address rejected'); }
$sockets = stream_socket_server('tcp://127.0.0.1:0', $errno, $error);
if (!$sockets) throw new RuntimeException('Local socket fixture unavailable');
$port = (int) substr(strrchr(stream_socket_get_name($sockets, false), ':'), 1);
fclose($sockets);
config(['database.connections.mysql.host'=>'127.0.0.1', 'database.connections.mysql.port'=>$port]);
$r = Request::create('http://localhost/connection-setup', 'POST', ['host'=>'127.0.0.1', 'port'=>$port], [], [], ['REMOTE_ADDR'=>'127.0.0.1']); $r->setLaravelSession($session);
$response = $controller->test($r);
checkSetup($response->getStatusCode() === 302 && str_contains($session->get('connection_result.message'), 'Could not connect') && !str_contains($session->get('connection_result.message'), 'private-secret'), 'unavailable server returns safe error');