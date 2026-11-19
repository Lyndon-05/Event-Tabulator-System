<?php

namespace App\Support;

final class PageantScoreSheet
{
    public static function fingerprint($scores): string
    {
        $rows = [];
        foreach ($scores as $score) {
            $rows[(string) $score->entry_id] = number_format((float) $score->score, 2, '.', '').':'.$score->recorded_by;
        }
        ksort($rows, SORT_NUMERIC);
        return hash('sha256', json_encode($rows, JSON_THROW_ON_ERROR));
    }
}