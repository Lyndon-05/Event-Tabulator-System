<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_categories', function (Blueprint $t) {
            $t->bigIncrements('id');
            $t->unsignedInteger('event_id');
            $t->unsignedTinyInteger('category_order');
            $t->string('name', 100);
            $t->decimal('maximum_score', 7, 2);
            $t->timestamp('closed_at')->nullable();
            $t->unsignedInteger('closed_by')->nullable();
            $t->timestamps();
            $t->unique(['event_id', 'category_order'], 'comp_pg_category_order_uq');
            $t->foreign('event_id', 'comp_pg_category_event_fk')->references('event_id')->on('competitions');
            $t->foreign('closed_by', 'comp_pg_category_closer_fk')->references('user_id')->on('users');
        });
        Schema::create('competition_pageant_category_scores', function (Blueprint $t) {
            $t->bigIncrements('id');
            $t->unsignedBigInteger('category_id');
            $t->unsignedBigInteger('judge_id');
            $t->unsignedInteger('entry_id');
            $t->unsignedInteger('recorded_by');
            $t->decimal('score', 7, 2);
            $t->timestamps();
            $t->unique(['category_id', 'judge_id', 'entry_id'], 'comp_pg_category_score_uq');
            $t->foreign('category_id', 'comp_pg_score_category_fk')->references('id')->on('competition_pageant_categories');
            $t->foreign('judge_id', 'comp_pg_score_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $t->foreign('entry_id', 'comp_pg_score_entry_fk')->references('entry_id')->on('competition_entries');
            $t->foreign('recorded_by', 'comp_pg_score_recorder_fk')->references('user_id')->on('users');
        });
        Schema::create('competition_pageant_takeovers', function (Blueprint $t) {
            $t->bigIncrements('id');
            $t->unsignedBigInteger('judge_id')->unique('comp_pg_takeover_judge_uq');
            $t->unsignedInteger('activated_by');
            $t->text('reason');
            $t->timestamp('activated_at');
            $t->foreign('judge_id', 'comp_pg_takeover_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $t->foreign('activated_by', 'comp_pg_takeover_admin_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_takeovers');
        Schema::dropIfExists('competition_pageant_category_scores');
        Schema::dropIfExists('competition_pageant_categories');
    }
};