<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_segments', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedInteger('event_id');
            $table->unsignedBigInteger('source_category_id')->nullable()->unique('comp_pg_segment_source_uq');
            $table->string('name', 100);
            $table->unsignedInteger('segment_order');
            $table->timestamp('locked_at')->nullable();
            $table->unsignedInteger('locked_by')->nullable();
            $table->timestamps();
            $table->unique(['event_id','segment_order'], 'comp_pg_segment_order_uq');
            $table->foreign('event_id', 'comp_pg_segment_event_fk')->references('event_id')->on('competitions');
            $table->foreign('source_category_id', 'comp_pg_segment_source_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('locked_by', 'comp_pg_segment_locker_fk')->references('user_id')->on('users');
        });
        Schema::create('competition_pageant_segment_criteria', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('segment_id');
            $table->string('name', 100);
            $table->decimal('weight', 5, 2);
            $table->decimal('minimum_score', 7, 2)->default(0);
            $table->decimal('maximum_score', 7, 2);
            $table->foreign('segment_id', 'comp_pg_seg_criterion_fk')->references('id')->on('competition_pageant_segments');
        });
        Schema::create('competition_pageant_segment_scores', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('criterion_id');
            $table->unsignedBigInteger('judge_id');
            $table->unsignedInteger('entry_id');
            $table->unsignedInteger('recorded_by');
            $table->unsignedBigInteger('source_score_id')->nullable()->unique('comp_pg_seg_score_source_uq');
            $table->decimal('score', 7, 2);
            $table->timestamps();
            $table->unique(['criterion_id','judge_id','entry_id'], 'comp_pg_seg_score_uq');
            $table->foreign('criterion_id', 'comp_pg_seg_score_criterion_fk')->references('id')->on('competition_pageant_segment_criteria');
            $table->foreign('judge_id', 'comp_pg_seg_score_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $table->foreign('entry_id', 'comp_pg_seg_score_entry_fk')->references('entry_id')->on('competition_entries');
            $table->foreign('recorded_by', 'comp_pg_seg_score_recorder_fk')->references('user_id')->on('users');
            $table->foreign('source_score_id', 'comp_pg_seg_score_source_fk')->references('id')->on('competition_pageant_category_scores');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_segment_scores');
        Schema::dropIfExists('competition_pageant_segment_criteria');
        Schema::dropIfExists('competition_pageant_segments');
    }
};