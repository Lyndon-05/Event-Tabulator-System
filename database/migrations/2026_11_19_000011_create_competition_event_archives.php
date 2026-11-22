<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_event_archives', function (Blueprint $table) {
            $table->unsignedInteger('event_id')->primary();
            $table->unsignedInteger('archived_by');
            $table->dateTime('archived_at');
            $table->foreign('event_id', 'comp_archive_event_fk')->references('event_id')->on('competitions');
            $table->foreign('archived_by', 'comp_archive_user_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_event_archives');
    }
};