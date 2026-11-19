<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_panel_judges', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedInteger('event_id');
            $table->string('label', 100);
            $table->unsignedInteger('primary_user_id');
            $table->unsignedInteger('backup_user_id');
            $table->unsignedInteger('active_user_id');
            $table->timestamp('deleted_at')->nullable();
            $table->timestamps();
            $table->unique(['event_id', 'label'], 'comp_pageant_panel_label_unique');
            $table->foreign('event_id', 'comp_panel_event_fk')->references('event_id')->on('competitions');
            $table->foreign('primary_user_id', 'comp_panel_primary_fk')->references('user_id')->on('users');
            $table->foreign('backup_user_id', 'comp_panel_backup_fk')->references('user_id')->on('users');
            $table->foreign('active_user_id', 'comp_panel_active_fk')->references('user_id')->on('users');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_panel_judges');
    }
};