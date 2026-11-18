<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('participant_photos', function (Blueprint $table) {
            $table->unsignedInteger('participant_id')->primary();
            $table->string('filename', 80);
            $table->timestamps();
            $table->foreign('participant_id')->references('participant_id')->on('participants')->cascadeOnDelete()->cascadeOnUpdate();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('participant_photos');
    }
};