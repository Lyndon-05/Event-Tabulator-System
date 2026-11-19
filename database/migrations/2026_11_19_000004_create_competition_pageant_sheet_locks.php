<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_sheet_locks', function (Blueprint $table) {
            $table->unsignedBigInteger('category_id');
            $table->unsignedBigInteger('judge_id');
            $table->unsignedInteger('locked_by');
            $table->timestamp('locked_at');
            $table->primary(['category_id', 'judge_id'], 'comp_pg_sheet_lock_pk');
            $table->foreign('category_id', 'comp_pg_sheet_category_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('judge_id', 'comp_pg_sheet_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $table->foreign('locked_by', 'comp_pg_sheet_user_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_sheet_locks');
    }
};