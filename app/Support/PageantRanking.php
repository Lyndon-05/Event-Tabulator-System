<?php

namespace App\Support;

use InvalidArgumentException;

/** Pure provisional ranking. It does not approve, publish, or advance candidates. */
final class PageantRanking
{
    /**
     * @param array<int, array{id:int, score:float, tie_breaks:array<int,float>}> $candidates
     * @return array{rows:array, unresolved:array}
     */
    public static function rank(array $candidates, int $precision = 4): array
    {
        if ($precision < 0 || $precision > 8) throw new InvalidArgumentException('Invalid ranking precision.');
        $ids = []; $tieCount = null;
        foreach ($candidates as $candidate) {
            if (!isset($candidate['id'], $candidate['score'], $candidate['tie_breaks']) || !is_int($candidate['id']) || $candidate['id'] <= 0 || isset($ids[$candidate['id']]) || !is_numeric($candidate['score']) || !is_finite((float) $candidate['score']) || !is_array($candidate['tie_breaks'])) throw new InvalidArgumentException('Invalid candidate result.');
            $ids[$candidate['id']] = true;
            $tieCount ??= count($candidate['tie_breaks']);
            if (count($candidate['tie_breaks']) !== $tieCount) throw new InvalidArgumentException('Every candidate needs the same tie-break inputs.');
            foreach ($candidate['tie_breaks'] as $value) if (!is_numeric($value) || !is_finite((float) $value)) throw new InvalidArgumentException('Missing or invalid tie-break score.');
        }
        $compare = static function ($a, $b) use ($precision) {
            $left = array_merge([(float) $a['score']], array_map('floatval', $a['tie_breaks']));
            $right = array_merge([(float) $b['score']], array_map('floatval', $b['tie_breaks']));
            foreach ($left as $i => $value) {
                $result = round($right[$i], $precision) <=> round($value, $precision);
                if ($result !== 0) return $result;
            }
            return 0;
        };
        usort($candidates, static fn ($a, $b) => $compare($a, $b) ?: ($a['id'] <=> $b['id']));
        $rows = []; $unresolved = []; $group = []; $rank = 0;
        foreach ($candidates as $index => $candidate) {
            if ($index === 0 || $compare($candidates[$index - 1], $candidate) !== 0) {
                if (count($group) > 1) $unresolved[] = $group;
                $group = []; $rank = $index + 1;
            }
            $group[] = $candidate['id'];
            $candidate['rank'] = $rank;
            $rows[] = $candidate;
        }
        if (count($group) > 1) $unresolved[] = $group;
        return ['rows'=>$rows, 'unresolved'=>$unresolved];
    }

    public static function advancement(array $ranking, int $places): array
    {
        $rows = $ranking['rows'] ?? null;
        if (!is_array($rows) || !array_is_list($rows) || $places < 1 || $places > count($rows)) throw new InvalidArgumentException('Invalid advancement count.');
        foreach ($rows as $index => $row) {
            if (!isset($row['id'], $row['rank']) || !is_int($row['id']) || !is_int($row['rank']) || ($index > 0 && $row['rank'] < $rows[$index - 1]['rank'])) throw new InvalidArgumentException('Invalid ranking rows.');
        }
        if ($places < count($rows) && $rows[$places - 1]['rank'] === $rows[$places]['rank']) throw new InvalidArgumentException('The advancement cutoff is tied and requires manual resolution.');
        return array_column(array_slice($rows, 0, $places), 'id');
    }
}