<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_advancements', function (Blueprint $table) {
            $table->unsignedInteger('event_id')->primary();
            $table->unsignedBigInteger('final_category_id')->unique('comp_pg_adv_final_uq');
            $table->unsignedInteger('confirmed_by');
            $table->dateTime('confirmed_at');
            $table->foreign('event_id','comp_pg_adv_event_fk')->references('event_id')->on('competitions');
            $table->foreign('final_category_id','comp_pg_adv_category_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('confirmed_by','comp_pg_adv_admin_fk')->references('user_id')->on('users');
        });
        Schema::create('competition_pageant_advancement_entries', function (Blueprint $table) {
            $table->unsignedInteger('event_id');
            $table->unsignedInteger('entry_id');
            $table->string('division',2);
            $table->string('selection_type',20);
            $table->decimal('preliminary_score',10,4);
            $table->primary(['event_id','entry_id'],'comp_pg_adv_entry_pk');
            $table->foreign('event_id','comp_pg_adv_entry_event_fk')->references('event_id')->on('competition_pageant_advancements');
            $table->foreign('entry_id','comp_pg_adv_entry_entry_fk')->references('entry_id')->on('competition_entries');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_advancement_entries');
        Schema::dropIfExists('competition_pageant_advancements');
    }
};