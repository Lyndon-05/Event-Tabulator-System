<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_candidate_profiles', function (Blueprint $table) {
            $table->unsignedInteger('entry_id')->primary();
            $table->unsignedInteger('event_id');
            $table->string('division', 2);
            $table->unsignedInteger('production_number');
            $table->string('display_name', 150);
            $table->unsignedInteger('updated_by');
            $table->dateTime('updated_at');
            $table->unique(['event_id','division','production_number'], 'comp_pg_prod_number_uq');
            $table->foreign('entry_id','comp_pg_profile_entry_fk')->references('entry_id')->on('competition_entries');
            $table->foreign('event_id','comp_pg_profile_event_fk')->references('event_id')->on('competitions');
            $table->foreign('updated_by','comp_pg_profile_user_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_candidate_profiles');
    }
};