<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_sheet_unlocks', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('category_id');
            $table->unsignedBigInteger('judge_id');
            $table->unsignedInteger('previously_locked_by');
            $table->timestamp('previously_locked_at');
            $table->unsignedInteger('unlocked_by');
            $table->timestamp('unlocked_at');
            $table->text('reason');
            $table->foreign('category_id', 'comp_pg_unlock_category_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('judge_id', 'comp_pg_unlock_judge_fk')->references('id')->on('competition_pageant_panel_judges');
            $table->foreign('previously_locked_by', 'comp_pg_unlock_locker_fk')->references('user_id')->on('users');
            $table->foreign('unlocked_by', 'comp_pg_unlock_admin_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_sheet_unlocks');
    }
};