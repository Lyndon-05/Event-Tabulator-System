<?php

$root = dirname(__DIR__);
$failures = [];
$views = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($root.'/resources/views', FilesystemIterator::SKIP_DOTS));
foreach ($views as $view) {
    if (!$view->isFile() || !str_ends_with($view->getFilename(), '.blade.php')) continue;
    $content = file_get_contents($view->getPathname());
    if (preg_match('~(?:src|href)\s*=\s*["\']https?://~i', $content)) $failures[] = 'External asset or link in '.$view->getPathname();
    if (preg_match_all("~asset\\('((?:vendor/offline/)[^']+)'\\)~", $content, $matches)) {
        foreach ($matches[1] as $asset) if (!is_file($root.'/public/'.$asset)) $failures[] = 'Missing asset: '.$asset;
    }
}
$css = file_get_contents($root.'/public/vendor/offline/fonts.css');
preg_match_all('~url\(([^)]+)\)~', $css, $matches);
foreach ($matches[1] as $font) {
    $font = trim($font, " \t\n\r\0\x0B\"'");
    if (str_contains($font, '://') || !is_file($root.'/public/vendor/offline/'.$font)) $failures[] = 'Missing or external font: '.$font;
}
if ($failures) { foreach ($failures as $failure) echo "FAIL $failure\n"; exit(1); }
echo "PASS Blade assets and font files are available locally\n";