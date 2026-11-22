<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_division_sheet_locks', function (Blueprint $table) {
            $table->unsignedBigInteger('category_id');
            $table->unsignedBigInteger('judge_id');
            $table->string('division', 2);
            $table->unsignedInteger('locked_by');
            $table->dateTime('locked_at');
            $table->primary(['category_id','judge_id','division'], 'comp_pg_div_sheet_pk');
            $table->foreign('category_id','comp_pg_div_sheet_cat_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('judge_id','comp_pg_div_sheet_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $table->foreign('locked_by','comp_pg_div_sheet_user_fk')->references('user_id')->on('users');
        });
        Schema::create('competition_pageant_division_unlocks', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('category_id');
            $table->unsignedBigInteger('judge_id');
            $table->string('division', 2);
            $table->unsignedInteger('previously_locked_by');
            $table->dateTime('previously_locked_at');
            $table->unsignedInteger('unlocked_by');
            $table->dateTime('unlocked_at');
            $table->text('reason');
            $table->foreign('category_id','comp_pg_div_unlock_cat_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('judge_id','comp_pg_div_unlock_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $table->foreign('previously_locked_by','comp_pg_div_unlock_locker_fk')->references('user_id')->on('users');
            $table->foreign('unlocked_by','comp_pg_div_unlock_admin_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_division_unlocks');
        Schema::dropIfExists('competition_pageant_division_sheet_locks');
    }
};