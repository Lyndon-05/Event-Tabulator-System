<?php
/** Run: php tests/role-preview-removal.php. No database access is required. */
declare(strict_types=1);

require dirname(__DIR__).'/vendor/autoload.php';
$app = require dirname(__DIR__).'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);

foreach (['judge', 'organizer', 'tabulator', 'viewer'] as $role) {
    $request = Illuminate\Http\Request::create('/demo/'.$role.'/dashboard', 'GET');
    $response = $kernel->handle($request);
    $ok = $response->getStatusCode() === 404;
    echo ($ok ? 'PASS ' : 'FAIL ').$role." preview unavailable\n";
    $kernel->terminate($request, $response);
    if (!$ok) exit(1);
}

$views = new RecursiveIteratorIterator(new RecursiveDirectoryIterator(dirname(__DIR__).'/resources/views'));
foreach ($views as $file) {
    if (!$file->isFile() || !str_ends_with($file->getFilename(), '.blade.php')) continue;
    $path = str_replace('\\', '/', $file->getPathname());
    if (str_contains($path, '/views/demo/') || str_ends_with($path, '/components/demo-layout.blade.php')) continue;
    if (preg_match('/route\([\'\"]demo[\'\"]/', file_get_contents($path))) {
        fwrite(STDERR, "FAIL preview link remains in $path\n");
        exit(1);
    }
}
echo "PASS no preview links in active views\n";