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
            'mr-ms-adfc', 'mr-and-ms-asian' => ['mr. & ms. adfc', 'mr. and ms. asian'],
            'miss-sports' => ['miss sports'],
            'queen-asian', 'queen-of-asian', 'queen-adfc' => ['queen of asian'],
            default => [],
        };
    }
}