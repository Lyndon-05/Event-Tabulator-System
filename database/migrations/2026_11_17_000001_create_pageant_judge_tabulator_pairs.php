<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_judge_tabulator_pairs', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedInteger('assignment_id');
            $table->unsignedInteger('primary_user_id');
            $table->unsignedInteger('backup_user_id')->nullable();
            $table->unsignedInteger('active_user_id');
            $table->unsignedInteger('activated_by')->nullable();
            $table->text('activation_reason')->nullable();
            $table->timestamp('activated_at')->nullable();
            $table->timestamps();
            $table->unique('assignment_id', 'comp_pageant_pair_assignment_unique');
            $table->foreign('assignment_id', 'comp_pageant_pair_judge_fk')->references('assignment_id')->on('competition_judges');
            $table->foreign('primary_user_id', 'comp_pageant_pair_primary_fk')->references('user_id')->on('users');
            $table->foreign('backup_user_id', 'comp_pageant_pair_backup_fk')->references('user_id')->on('users');
            $table->foreign('active_user_id', 'comp_pageant_pair_active_fk')->references('user_id')->on('users');
            $table->foreign('activated_by', 'comp_pageant_pair_activator_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_judge_tabulator_pairs');
    }
};