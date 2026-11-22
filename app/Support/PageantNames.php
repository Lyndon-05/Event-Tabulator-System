<?php

namespace App\Support;

final class PageantNames
{
    public const LABELS = ['mr-ms-adfc'=>'Mr. & Ms. ADFC', 'miss-sports'=>'Miss Sports', 'queen-asian'=>'Queen of Asian'];
    public const CATEGORY_TEMPLATES = [
        'mr-ms-adfc' => ['Talent Portion', 'School Uniform', 'Swimwear', 'Production Number', 'Formal Wear and Evening Gown', 'Preliminary Q&A', 'Final Q&A'],
        'miss-sports' => ['Production Number', 'Sports Execution', 'Final Q&A'],
        'queen-asian' => ['Production Number', 'Talent Portion', 'Costume Segment', 'Evening gown', 'Preliminary Q&A', 'Final Q&A'],
    ];

    public static function matches(string $key): array
    {
        return match ($key) {
            'mr-ms-adfc', 'mr-and-ms-asian' => ['mr. & ms. adfc', 'ms. and mr. adfc', 'mr. and ms. asian'],
            'miss-sports' => ['miss sports'],
            'queen-asian', 'queen-of-asian', 'queen-adfc' => ['queen of asian'],
            default => [],
        };
    }

    /** Restrict automatic recognition to an exact name or that name plus a four-digit year. */
    public static function query($query, string $key, string $column = 'event_name')
    {
        $names = self::matches($key);
        return $query->where(function ($nested) use ($names, $column) {
            foreach ($names as $name) {
                $nested->orWhereRaw('LOWER(TRIM('.$column.')) = ?', [$name]);
                $nested->orWhere(function ($year) use ($name, $column) {
                    $year->whereRaw('LOWER(TRIM('.$column.')) LIKE ?', [$name.' ____'])
                        ->whereRaw('LENGTH(TRIM('.$column.')) = ?', [strlen($name) + 5])
                        ->whereRaw('SUBSTR(TRIM('.$column.'), -4, 1) BETWEEN ? AND ?', ['0','9'])
                        ->whereRaw('SUBSTR(TRIM('.$column.'), -3, 1) BETWEEN ? AND ?', ['0','9'])
                        ->whereRaw('SUBSTR(TRIM('.$column.'), -2, 1) BETWEEN ? AND ?', ['0','9'])
                        ->whereRaw('SUBSTR(TRIM('.$column.'), -1, 1) BETWEEN ? AND ?', ['0','9']);
                });
            }
        });
    }

    public static function editionKey(string $name): ?string
    {
        foreach (array_keys(self::LABELS) as $key) if (self::is($name, $key)) return $key;
        return null;
    }

    public static function currentSelection(string $name, int $eventId): array
    {
        $key = self::editionKey($name);
        return $key ? ['pageant'=>$key, 'event'=>$eventId] : [];
    }

    public static function is(string $name, string $key): bool
    {
        $name = strtolower(trim($name));
        foreach (self::matches($key) as $base) if ($name === $base || preg_match('/^'.preg_quote($base, '/').' [0-9]{4}$/D', $name)) return true;
        return false;
    }
}