<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_category_rosters', function (Blueprint $table) {
            $table->unsignedBigInteger('category_id')->primary();
            $table->timestamp('captured_at');
            $table->foreign('category_id', 'comp_pg_roster_category_fk')->references('id')->on('competition_pageant_categories');
        });
        Schema::create('competition_pageant_category_roster_judges', function (Blueprint $table) {
            $table->unsignedBigInteger('category_id');
            $table->unsignedBigInteger('judge_id');
            $table->string('label', 100);
            $table->primary(['category_id', 'judge_id'], 'comp_pg_roster_judges_pk');
            $table->foreign('category_id', 'comp_pg_roster_j_cat_fk')->references('category_id')->on('competition_pageant_category_rosters');
            $table->foreign('judge_id', 'comp_pg_roster_j_judge_fk')->references('id')->on('competition_pageant_panel_judges');
        });
        Schema::create('competition_pageant_category_roster_entries', function (Blueprint $table) {
            $table->unsignedBigInteger('category_id');
            $table->unsignedInteger('entry_id');
            $table->string('entry_code', 30);
            $table->string('first_name', 100);
            $table->string('last_name', 100);
            $table->primary(['category_id', 'entry_id'], 'comp_pg_roster_entries_pk');
            $table->foreign('category_id', 'comp_pg_roster_e_cat_fk')->references('category_id')->on('competition_pageant_category_rosters');
            $table->foreign('entry_id', 'comp_pg_roster_e_entry_fk')->references('entry_id')->on('competition_entries');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_category_roster_entries');
        Schema::dropIfExists('competition_pageant_category_roster_judges');
        Schema::dropIfExists('competition_pageant_category_rosters');
    }
};