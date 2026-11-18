<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('pageant_judge_tabulator_pairs', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedInteger('assignment_id')->unique();
            $table->unsignedInteger('primary_user_id');
            $table->unsignedInteger('backup_user_id')->nullable();
            $table->unsignedInteger('active_user_id');
            $table->unsignedInteger('activated_by')->nullable();
            $table->text('activation_reason')->nullable();
            $table->timestamp('activated_at')->nullable();
            $table->timestamps();
            $table->foreign('assignment_id')->references('assignment_id')->on('competition_judges');
            $table->foreign('primary_user_id')->references('user_id')->on('users');
            $table->foreign('backup_user_id')->references('user_id')->on('users');
            $table->foreign('active_user_id')->references('user_id')->on('users');
            $table->foreign('activated_by')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pageant_judge_tabulator_pairs');
    }
};