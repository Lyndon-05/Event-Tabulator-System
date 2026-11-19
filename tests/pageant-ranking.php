<?php

require dirname(__DIR__).'/vendor/autoload.php';

use App\Support\PageantRanking;

function assertRanking(bool $condition, string $label): void { if (!$condition) throw new RuntimeException($label); echo "PASS $label\n"; }
function rejectRanking(callable $callback, string $label): void { try { $callback(); } catch (InvalidArgumentException $e) { assertRanking(true, $label); return; } throw new RuntimeException($label); }

$result = PageantRanking::rank([
    ['id'=>1,'score'=>90.0,'tie_breaks'=>[8.0]],
    ['id'=>2,'score'=>90.0,'tie_breaks'=>[9.0]],
    ['id'=>3,'score'=>85.0,'tie_breaks'=>[7.0]],
]);
assertRanking(array_column($result['rows'], 'id') === [2,1,3] && !$result['unresolved'], 'configured tie-break sorts equal totals');
assertRanking(PageantRanking::advancement($result, 2) === [2,1], 'top candidates advance provisionally');
$tied = PageantRanking::rank([['id'=>1,'score'=>90,'tie_breaks'=>[8]],['id'=>2,'score'=>90,'tie_breaks'=>[8]],['id'=>3,'score'=>80,'tie_breaks'=>[9]]]);
assertRanking($tied['unresolved'] === [[1,2]], 'remaining tie flagged');
rejectRanking(fn () => PageantRanking::advancement($tied, 1), 'tied cutoff blocks advancement');
rejectRanking(fn () => PageantRanking::rank([['id'=>1,'score'=>80,'tie_breaks'=>[null]]]), 'missing tie-break rejected');
rejectRanking(fn () => PageantRanking::rank([['id'=>1,'score'=>80,'tie_breaks'=>[]],['id'=>1,'score'=>90,'tie_breaks'=>[]]]), 'duplicate candidate rejected');
rejectRanking(fn () => PageantRanking::advancement(['rows'=>[['id'=>1,'rank'=>2],['id'=>2,'rank'=>1]]], 1), 'invalid ranking order rejected');
$forged = PageantRanking::rank([['id'=>1,'score'=>80,'tie_breaks'=>[],'rank'=>99]]);
assertRanking($forged['rows'][0]['rank'] === 1, 'rank is calculated rather than trusted from input');