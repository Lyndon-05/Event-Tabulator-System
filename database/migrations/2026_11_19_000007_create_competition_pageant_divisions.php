<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_divisions', function (Blueprint $table) {
            $table->unsignedInteger('entry_id')->primary();
            $table->string('division', 2);
            $table->unsignedInteger('assigned_by');
            $table->dateTime('assigned_at');
            $table->foreign('entry_id', 'comp_pg_div_entry_fk')->references('entry_id')->on('competition_entries');
            $table->foreign('assigned_by', 'comp_pg_div_admin_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_divisions');
    }
};