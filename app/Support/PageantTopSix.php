<?php

namespace App\Support;

use InvalidArgumentException;

/** Selection rules only; callers must verify eligibility and persist decisions transactionally. */
final class PageantTopSix
{
    /** Select from a complete, already tie-resolved order. */
    public static function selectOrdered(array $orderedIds, ?int $peoplesChoice): array
    {
        if (!$orderedIds || !array_is_list($orderedIds)) throw new InvalidArgumentException('At least one candidate is required in each division.');
        foreach ($orderedIds as $id) if (!is_int($id) || $id < 1) throw new InvalidArgumentException('Invalid candidate order.');
        if (count(array_unique($orderedIds)) !== count($orderedIds)) throw new InvalidArgumentException('A candidate appears more than once.');
        if (count($orderedIds) < 6) {
            if ($peoplesChoice !== null) throw new InvalidArgumentException('People’s Choice is not available when fewer than six candidates compete.');
            return ['score_based'=>$orderedIds, 'peoples_choice'=>null];
        }
        $topFive = array_slice($orderedIds, 0, 5);
        if (!in_array($peoplesChoice, $orderedIds, true) || in_array($peoplesChoice, $topFive, true)) throw new InvalidArgumentException('People’s Choice must be an eligible candidate outside the top five.');
        return ['score_based'=>$topFive, 'peoples_choice'=>$peoplesChoice];
    }

    public static function select(array $candidates, ?int $peoplesChoice): array
    {
        if (!$candidates) throw new InvalidArgumentException('At least one candidate is required in each division.');
        $ranking = PageantRanking::rank($candidates, 4);
        if (count($candidates) < 6) {
            if ($peoplesChoice !== null) throw new InvalidArgumentException('People’s Choice is not available when fewer than six candidates compete.');
            return ['score_based'=>array_column($ranking['rows'], 'id'), 'peoples_choice'=>null];
        }
        $topFive = PageantRanking::advancement($ranking, 5);
        $ids = array_column($ranking['rows'], 'id');
        if (!in_array($peoplesChoice, $ids, true) || in_array($peoplesChoice, $topFive, true)) {
            throw new InvalidArgumentException('People’s Choice must be an eligible candidate outside the top five.');
        }
        return ['score_based'=>$topFive, 'peoples_choice'=>$peoplesChoice];
    }
}