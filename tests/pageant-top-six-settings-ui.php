<?php

require __DIR__.'/pageant-advancement.php';

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

Schema::create('competition_pageant_top_six_methods', function (Blueprint $table) {
    $table->integer('event_id')->primary();
    $table->string('method');
    $table->integer('updated_by');
    $table->dateTime('updated_at');
});
Schema::create('competition_pageant_top_six_order', fn (Blueprint $table) => $table->integer('event_id'));
Schema::create('competition_pageant_top_six_tie_decisions', fn (Blueprint $table) => $table->integer('event_id'));
$event = DB::table('competitions')->where('event_id', 1)->first();
$html = view('components.pageant-top-six-settings', ['event'=>$event])->render();
if (!str_contains($html, 'Selection method: Percentage') || !str_contains($html, 'Top 6 has already been confirmed.') || str_contains($html, 'Save selection method')) throw new RuntimeException('Locked inline settings were not rendered correctly.');
$request = Request::create('/', 'PUT', ['method'=>'ranking']);
$request->attributes->set('pageantManager', (object) ['user_id'=>3, 'role'=>'Administrator']);
try {
    (new App\Http\Controllers\PageantAdvancementSettingsController())->update($request, 1);
    throw new RuntimeException('Locked method was changed.');
} catch (ValidationException $exception) {}
if (DB::table('competition_pageant_top_six_methods')->exists()) throw new RuntimeException('Locked method was persisted.');
echo "PASS inline locked settings and server-side lock\n";