<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('sports_matches', function (Blueprint $table) {
            $table->bigIncrements('match_id');
            $table->unsignedInteger('event_id');
            $table->unsignedInteger('entry_a_id');
            $table->unsignedInteger('entry_b_id');
            $table->enum('sport', ['basketball', 'volleyball', 'other']);
            $table->string('sport_label', 100)->nullable();
            $table->unsignedInteger('score_a')->nullable();
            $table->unsignedInteger('score_b')->nullable();
            $table->string('period', 100)->nullable();
            $table->enum('status', ['scheduled', 'ongoing', 'completed'])->default('scheduled');
            $table->unsignedInteger('version')->default(0);
            $table->timestamps();
            $table->foreign('event_id')->references('event_id')->on('events')->restrictOnDelete()->cascadeOnUpdate();
            $table->foreign('entry_a_id')->references('entry_id')->on('event_entries')->restrictOnDelete()->cascadeOnUpdate();
            $table->foreign('entry_b_id')->references('entry_id')->on('event_entries')->restrictOnDelete()->cascadeOnUpdate();
            $table->index('event_id');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('sports_matches');
    }
};
