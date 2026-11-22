<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('sports_result_configs', function (Blueprint $table) {
            $table->unsignedInteger('event_id')->primary();
            $table->string('format', 20);
            $table->string('tiebreakers', 50)->default('none');
            $table->string('tie_policy', 20)->default('shared');
            $table->unsignedInteger('confirmed_by')->nullable();
            $table->dateTime('confirmed_at')->nullable();
            $table->foreign('event_id', 'sports_config_event_fk')->references('event_id')->on('competitions');
            $table->foreign('confirmed_by', 'sports_config_user_fk')->references('user_id')->on('users');
        });
        Schema::create('sports_placement_matches', function (Blueprint $table) {
            $table->unsignedBigInteger('match_id')->primary();
            $table->unsignedInteger('event_id');
            $table->unsignedInteger('winner_rank');
            $table->unsignedInteger('loser_rank');
            $table->foreign('event_id', 'sports_place_event_fk')->references('event_id')->on('sports_result_configs');
            $table->foreign('match_id', 'sports_place_match_fk')->references('match_id')->on('sports_matches');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('sports_placement_matches');
        Schema::dropIfExists('sports_result_configs');
    }
};