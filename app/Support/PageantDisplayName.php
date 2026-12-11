<?php

namespace App\Support;

final class PageantDisplayName
{
    public static function key(string $name): string
    {
        return mb_strtolower(trim($name), 'UTF-8');
    }
}