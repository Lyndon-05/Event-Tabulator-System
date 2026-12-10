<?php

namespace App\Support;

use InvalidArgumentException;

/** Compares counts of first places, then second places, and so on. */
final class PageantPortionRanking
{
    /** Resolve ties without allowing manual input to override unequal scores. */
    public static function resolvePortion(array $scores, array $manualOrder, ?string $reason): array
    {
        if (!$scores) throw new InvalidArgumentException('A portion must contain candidates.');
        $ids = [];
        foreach ($scores as $row) {
            if (!isset($row['id'], $row['score']) || !is_int($row['id']) || $row['id'] < 1 || !is_numeric($row['score']) || !is_finite((float) $row['score']) || isset($ids[$row['id']])) throw new InvalidArgumentException('Invalid portion scores.');
            $ids[$row['id']] = round((float) $row['score'], 4);
        }
        $expected = array_keys($ids); $submitted = $manualOrder;
        sort($expected); sort($submitted);
        if ($submitted !== $expected) throw new InvalidArgumentException('The manual order must include every candidate exactly once.');
        $hasTie = count(array_unique(array_values($ids), SORT_REGULAR)) !== count($ids);
        if ($hasTie && !trim((string) $reason)) throw new InvalidArgumentException('A reason is required for tied candidates.');
        foreach ($manualOrder as $index => $id) if ($index > 0 && $ids[$manualOrder[$index - 1]] < $ids[$id]) throw new InvalidArgumentException('Manual order can only resolve equal scores.');
        return $manualOrder;
    }

    /** @param array<int, array<int, int>> $portionOrders Candidate IDs in resolved order for each portion. */
    public static function calculate(array $portionOrders): array
    {
        if (!$portionOrders || !$portionOrders[0]) throw new InvalidArgumentException('At least one scored portion and candidate are required.');
        $expected = $portionOrders[0];
        foreach ($expected as $id) if (!is_int($id) || $id < 1) throw new InvalidArgumentException('Candidate IDs must be positive integers.');
        if (count(array_unique($expected)) !== count($expected)) throw new InvalidArgumentException('A candidate appears more than once.');
        sort($expected);
        $counts = array_fill_keys($expected, array_fill(0, count($expected), 0));
        foreach ($portionOrders as $order) {
            $ids = $order;
            sort($ids);
            if ($ids !== $expected) throw new InvalidArgumentException('Each portion must contain the same candidates exactly once.');
            foreach ($order as $position => $id) $counts[$id][$position]++;
        }
        $rows = [];
        foreach ($counts as $id => $places) $rows[] = ['id'=>$id, 'places'=>$places];
        $compare = static function ($a, $b) {
            foreach ($a['places'] as $position => $count) {
                $result = $b['places'][$position] <=> $count;
                if ($result) return $result;
            }
            return 0;
        };
        usort($rows, static fn ($a, $b) => $compare($a, $b) ?: ($a['id'] <=> $b['id']));
        $ties = []; $group = [];
        foreach ($rows as $index => $row) {
            if ($index && $compare($rows[$index - 1], $row) !== 0) {
                if (count($group) > 1) $ties[] = $group;
                $group = [];
            }
            $group[] = $row['id'];
        }
        if (count($group) > 1) $ties[] = $group;
        return ['rows'=>$rows, 'ties'=>$ties];
    }

    /** Apply a manager's ordering only within groups with identical placement counts. */
    public static function resolveOverall(array $ranking, array $manualOrder, ?string $reason): array
    {
        $rows = $ranking['rows'] ?? [];
        $ids = array_column($rows, 'id');
        $expected = $ids;
        $submitted = $manualOrder;
        sort($expected);
        sort($submitted);
        if (!$ids || $submitted !== $expected || count(array_unique($ids)) !== count($ids)) {
            throw new InvalidArgumentException('The manual order must include every candidate exactly once.');
        }
        $byId = [];
        foreach ($rows as $row) $byId[$row['id']] = $row['places'];
        $tied = false;
        for ($i = 1; $i < count($ids); $i++) {
            if ($rows[$i - 1]['places'] === $rows[$i]['places']) $tied = true;
        }
        if ($tied && !trim((string) $reason)) throw new InvalidArgumentException('A reason is required for tied candidates.');
        for ($i = 1; $i < count($manualOrder); $i++) {
            $previous = $byId[$manualOrder[$i - 1]];
            $current = $byId[$manualOrder[$i]];
            foreach ($previous as $place => $count) {
                if ($count === $current[$place]) continue;
                if ($count < $current[$place]) throw new InvalidArgumentException('Manual order can only resolve equal placement counts.');
                break;
            }
        }
        return $manualOrder;
    }
}