<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_rounds', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedInteger('event_id');
            $table->string('name', 150);
            $table->unsignedInteger('round_order');
            $table->decimal('weight', 5, 2);
            $table->unsignedInteger('advance_count')->nullable();
            $table->timestamps();
            $table->unique(['event_id', 'round_order'], 'comp_pageant_round_order_unique');
            $table->foreign('event_id', 'comp_pageant_round_event_fk')->references('event_id')->on('competitions');
        });
        Schema::create('competition_pageant_round_criteria', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('round_id');
            $table->string('name', 150);
            $table->decimal('weight', 5, 2);
            $table->decimal('maximum_score', 7, 2);
            $table->foreign('round_id', 'comp_pageant_criterion_round_fk')->references('id')->on('competition_pageant_rounds');
        });
        Schema::create('competition_pageant_round_scores', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('criterion_id');
            $table->unsignedInteger('assignment_id');
            $table->unsignedInteger('entry_id');
            $table->unsignedInteger('recorded_by');
            $table->decimal('score', 7, 2);
            $table->timestamps();
            $table->unique(['criterion_id', 'assignment_id', 'entry_id'], 'pageant_score_unique');
            $table->foreign('criterion_id', 'comp_pageant_score_criterion_fk')->references('id')->on('competition_pageant_round_criteria');
            $table->foreign('assignment_id', 'comp_pageant_score_judge_fk')->references('assignment_id')->on('competition_judges');
            $table->foreign('entry_id', 'comp_pageant_score_entry_fk')->references('entry_id')->on('competition_entries');
            $table->foreign('recorded_by', 'comp_pageant_score_recorder_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_round_scores');
        Schema::dropIfExists('competition_pageant_round_criteria');
        Schema::dropIfExists('competition_pageant_rounds');
    }
};