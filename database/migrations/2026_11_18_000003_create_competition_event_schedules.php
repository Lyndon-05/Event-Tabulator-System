<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_event_schedules', function (Blueprint $table) {
            $table->unsignedInteger('event_id')->primary();
            $table->string('venue', 255)->nullable();
            $table->time('start_time')->nullable();
            $table->time('end_time')->nullable();
            $table->foreign('event_id', 'comp_event_schedule_event_fk')->references('event_id')->on('competitions')->cascadeOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_event_schedules');
    }
};