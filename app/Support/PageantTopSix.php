<?php

namespace App\Support;

use InvalidArgumentException;

/** Selection rules only; callers must verify eligibility and persist decisions transactionally. */
final class PageantTopSix
{
    public static function select(array $candidates, int $peoplesChoice): array
    {
        if (count($candidates) < 6) throw new InvalidArgumentException('At least six candidates are required in each division.');
        $ranking = PageantRanking::rank($candidates, 4);
        $topFive = PageantRanking::advancement($ranking, 5);
        $ids = array_column($ranking['rows'], 'id');
        if (!in_array($peoplesChoice, $ids, true) || in_array($peoplesChoice, $topFive, true)) {
            throw new InvalidArgumentException('People’s Choice must be an eligible candidate outside the top five.');
        }
        return ['score_based'=>$topFive, 'peoples_choice'=>$peoplesChoice];
    }
}