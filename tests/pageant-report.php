<?php

require __DIR__.'/pageant-categories.php';

use Illuminate\Support\Facades\DB;

$report = (new App\Http\Controllers\PageantScoreReportController())->show(1);
$body = $report->getContent();
if ($report->getStatusCode() !== 200 || !str_contains($body, 'Candidate One') || !str_contains($body, 'Judge 2') || !str_contains($body, '91') || !str_contains($body, 'Review copy') || !str_contains($body, 'Score change history') || !str_contains($body, 'Correction requested') || !str_contains($body, 'Open / provisional')) throw new RuntimeException('Report missing score, status or audit');
if (!str_contains($report->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Report cache control missing');
DB::table('competitions')->insert(['event_id'=>2,'event_category'=>'Sports']);
try { (new App\Http\Controllers\PageantScoreReportController())->show(2); throw new RuntimeException('Non-pageant report accepted'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
echo "PASS printable review report shows individual scores, provisional state and audit\n";