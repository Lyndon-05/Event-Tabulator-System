<?php

require dirname(__DIR__).'/vendor/autoload.php';

use App\Support\PageantScoring;

function checkPageant(bool $condition, string $message): void
{
    if (!$condition) throw new RuntimeException($message);
    echo "PASS $message\n";
}

function rejectsPageant(callable $operation, string $message): void
{
    try { $operation(); } catch (InvalidArgumentException $exception) { checkPageant(true, $message); return; }
    throw new RuntimeException($message);
}

$total = PageantScoring::judgeTotal([['weight'=>60, 'maximum'=>10, 'score'=>8], ['weight'=>40, 'maximum'=>20, 'score'=>18]]);
checkPageant(abs($total - 84) < 0.000001, 'weighted judge score');
checkPageant(abs(PageantScoring::roundAverage([84, 90]) - 87) < 0.000001, 'judge average');
checkPageant(abs(PageantScoring::cumulative([['weight'=>20, 'score'=>80], ['weight'=>30, 'score'=>90]]) - 86) < 0.000001, 'completed rounds normalized');
rejectsPageant(fn () => PageantScoring::roundAverage([80, null]), 'missing judge blocked');
rejectsPageant(fn () => PageantScoring::judgeTotal([['weight'=>100, 'maximum'=>10, 'score'=>11]]), 'score above maximum blocked');
rejectsPageant(fn () => PageantScoring::judgeTotal([['weight'=>50, 'maximum'=>10, 'score'=>8]]), 'incomplete criteria weights blocked');
rejectsPageant(fn () => PageantScoring::cumulative([['weight'=>70, 'score'=>80], ['weight'=>40, 'score'=>90]]), 'excess round weights blocked');