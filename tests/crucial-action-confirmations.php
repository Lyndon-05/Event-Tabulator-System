<?php
/** Run: php tests/crucial-action-confirmations.php. Checks confirmation wiring without changing data. */
declare(strict_types=1);
$views = dirname(__DIR__).'/resources/views/';
$checks = [
    'admin/event-publication.blade.php' => ['data-confirm-message=', 'Withdraw this event from public view?', 'Publish this event?'],
    'components/admin-modal.blade.php' => ['data-confirm-message=', '@submit='],
    'admin/participant-photos.blade.php' => ['data-confirm-message=', 'Remove this participant photo?'],
    'sports/assignments.blade.php' => ['Assign this tabulator', 'Remove this tabulator assignment?', 'data-confirm-message=', '<x-layout'],
    'sports/manage.blade.php' => ['sports.manage-content', '<x-staff-shell', '<x-layout'],
    'components/staff-shell.blade.php' => ['confirm-actions.js', 'data-confirm-message='],
    'sports/manage-content.blade.php' => ['Create this match?', 'Save these match changes?', 'data-confirm-message='],
    'components/layout.blade.php' => ['confirm-actions.js', 'confirm-actions.css'],
    'admin/pageant-panel.blade.php' => ['data-category-close', 'data-confirm-message="Save this category and proceed?', 'data-confirm-label="Save category"', "['miss-sports', 'queen-asian']", 'data-allow-lock-updates'],
];
foreach ($checks as $file => $expected) {
    $content = file_get_contents($views.$file);
    foreach ($expected as $needle) {
        if (!str_contains($content, $needle)) { fwrite(STDERR, "FAIL $file missing $needle\n"); exit(1); }
    }
    if (preg_match('/\bconfirm\s*\(/', $content)) { fwrite(STDERR, "FAIL browser confirmation in $file\n"); exit(1); }
    echo "PASS $file modal wiring\n";
}
