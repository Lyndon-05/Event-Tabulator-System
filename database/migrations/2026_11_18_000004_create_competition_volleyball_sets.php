<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_volleyball_sets', function (Blueprint $table) {
            $table->unsignedBigInteger('match_id');
            $table->unsignedTinyInteger('set_number');
            $table->unsignedInteger('score_a');
            $table->unsignedInteger('score_b');
            $table->primary(['match_id', 'set_number'], 'comp_volleyball_sets_pk');
            $table->foreign('match_id', 'comp_volleyball_sets_match_fk')->references('match_id')->on('sports_matches')->cascadeOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_volleyball_sets');
    }
};