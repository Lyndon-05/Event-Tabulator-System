<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('pageant_rounds', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedInteger('event_id');
            $table->string('name', 150);
            $table->unsignedInteger('round_order');
            $table->decimal('weight', 5, 2);
            $table->unsignedInteger('advance_count')->nullable();
            $table->timestamps();
            $table->unique(['event_id', 'round_order']);
            $table->foreign('event_id')->references('event_id')->on('competitions');
        });
        Schema::create('pageant_round_criteria', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('round_id');
            $table->string('name', 150);
            $table->decimal('weight', 5, 2);
            $table->decimal('maximum_score', 7, 2);
            $table->foreign('round_id')->references('id')->on('pageant_rounds');
        });
        Schema::create('pageant_round_scores', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('criterion_id');
            $table->unsignedInteger('assignment_id');
            $table->unsignedInteger('entry_id');
            $table->unsignedInteger('recorded_by');
            $table->decimal('score', 7, 2);
            $table->timestamps();
            $table->unique(['criterion_id', 'assignment_id', 'entry_id'], 'pageant_score_unique');
            $table->foreign('criterion_id')->references('id')->on('pageant_round_criteria');
            $table->foreign('assignment_id')->references('assignment_id')->on('competition_judges');
            $table->foreign('entry_id')->references('entry_id')->on('competition_entries');
            $table->foreign('recorded_by')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pageant_round_scores');
        Schema::dropIfExists('pageant_round_criteria');
        Schema::dropIfExists('pageant_rounds');
    }
};