<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_score_audit', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('score_id');
            $table->decimal('previous_score', 7, 2)->nullable();
            $table->decimal('new_score', 7, 2);
            $table->unsignedInteger('changed_by');
            $table->timestamp('changed_at');
            $table->foreign('score_id', 'comp_pg_audit_score_fk')->references('id')->on('competition_pageant_category_scores');
            $table->foreign('changed_by', 'comp_pg_audit_user_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_score_audit');
    }
};