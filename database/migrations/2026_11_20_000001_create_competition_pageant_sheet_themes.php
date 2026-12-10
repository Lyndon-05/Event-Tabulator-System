<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_sheet_themes', function (Blueprint $table) {
            $table->unsignedInteger('event_id')->primary();
            $table->string('theme', 32);
            $table->foreign('event_id', 'comp_pg_theme_event_fk')->references('event_id')->on('competitions');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_sheet_themes');
    }
};