<?php

require __DIR__.'/pageant-categories.php';

use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

(require dirname(__DIR__).'/database/migrations/2026_11_19_000001_create_competition_pageant_segments.php')->up();
$before = DB::table('competition_pageant_category_scores')->orderBy('id')->get()->toJson();
App\Support\LegacyPageantImport::import(1);
$segments = DB::table('competition_pageant_segments')->orderBy('segment_order')->get();
if ($segments->count() !== 4 || !$segments[0]->locked_at || $segments[1]->locked_at) throw new RuntimeException('Category state not preserved');
$criteria = DB::table('competition_pageant_segment_criteria')->get();
if ($criteria->count() !== 4 || $criteria->contains(fn ($c) => $c->name !== 'Overall score' || (float) $c->weight !== 100.0)) throw new RuntimeException('Criteria not mapped');
$sources = DB::table('competition_pageant_category_scores')->orderBy('id')->get();
$copies = DB::table('competition_pageant_segment_scores')->orderBy('source_score_id')->get();
if ($sources->count() !== $copies->count()) throw new RuntimeException('Scores missing');
foreach ($sources as $index => $score) {
    $copy = $copies[$index];
    if ($copy->source_score_id != $score->id || $copy->judge_id != $score->judge_id || $copy->entry_id != $score->entry_id || $copy->recorded_by != $score->recorded_by || (float) $copy->score !== (float) $score->score) throw new RuntimeException('Score mapping changed');
}
if ($before !== DB::table('competition_pageant_category_scores')->orderBy('id')->get()->toJson()) throw new RuntimeException('Original scores changed');
try { App\Support\LegacyPageantImport::import(1); throw new RuntimeException('Repeated import accepted'); } catch (ValidationException $e) {}
echo "PASS legacy categories and raw scores copied with source links and original records unchanged\n";