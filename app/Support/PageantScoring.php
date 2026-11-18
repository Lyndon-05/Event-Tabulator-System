<?php

namespace App\Support;

use InvalidArgumentException;

/** Pure calculations; callers must enforce authorization and persist decisions. */
final class PageantScoring
{
    /** @param array<int, array{weight: float, maximum: float, score: float}> $criteria */
    public static function judgeTotal(array $criteria): float
    {
        if (!$criteria || abs(array_sum(array_column($criteria, 'weight')) - 100) > 0.000001) {
            throw new InvalidArgumentException('Criterion weights must total 100.');
        }
        $total = 0.0;
        foreach ($criteria as $criterion) {
            if (!is_finite($criterion['weight']) || !is_finite($criterion['maximum']) || !is_finite($criterion['score']) || $criterion['weight'] <= 0 || $criterion['maximum'] <= 0 || $criterion['score'] < 0 || $criterion['score'] > $criterion['maximum']) {
                throw new InvalidArgumentException('Invalid criterion or score.');
            }
            $total += $criterion['score'] / $criterion['maximum'] * $criterion['weight'];
        }
        return $total;
    }

    /** @param array<int, float|null> $judgeTotals */
    public static function roundAverage(array $judgeTotals): float
    {
        if (!$judgeTotals) {
            throw new InvalidArgumentException('At least one judge is required.');
        }
        foreach ($judgeTotals as $total) {
            if ($total === null || !is_finite($total) || $total < 0 || $total > 100) {
                throw new InvalidArgumentException('Every judge must have a valid total.');
            }
        }
        return array_sum($judgeTotals) / count($judgeTotals);
    }

    /** @param array<int, array{weight: float, score: float}> $completedRounds */
    public static function cumulative(array $completedRounds): float
    {
        if (!$completedRounds) {
            throw new InvalidArgumentException('At least one completed round is required.');
        }
        $weighted = 0.0;
        $weights = 0.0;
        foreach ($completedRounds as $round) {
            if (!is_finite($round['weight']) || !is_finite($round['score']) || $round['weight'] <= 0 || $round['weight'] > 100 || $round['score'] < 0 || $round['score'] > 100) {
                throw new InvalidArgumentException('Invalid round weight or score.');
            }
            $weights += $round['weight'];
            $weighted += $round['weight'] * $round['score'];
        }
        if ($weights > 100.000001) {
            throw new InvalidArgumentException('Round weights cannot exceed 100.');
        }
        return $weighted / $weights;
    }
}