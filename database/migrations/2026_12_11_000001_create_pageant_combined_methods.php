<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_combined_methods', function (Blueprint $table) {
            $table->unsignedInteger('event_id')->primary();
            $table->string('method', 16);
            $table->unsignedInteger('updated_by');
            $table->dateTime('updated_at');
            $table->foreign('event_id', 'comp_pg_comb_event_fk')->references('event_id')->on('competitions');
            $table->foreign('updated_by', 'comp_pg_comb_admin_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void { Schema::dropIfExists('competition_pageant_combined_methods'); }
};