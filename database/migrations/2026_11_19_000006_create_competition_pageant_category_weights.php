<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('competition_pageant_category_weights', function (Blueprint $table) {
            $table->unsignedBigInteger('category_id')->primary();
            $table->unsignedInteger('criterion_id');
            $table->decimal('weight_percentage', 5, 2);
            $table->foreign('category_id', 'comp_pg_weight_cat_fk')->references('id')->on('competition_pageant_categories');
            $table->foreign('criterion_id', 'comp_pg_weight_criterion_fk')->references('criterion_id')->on('competition_criteria');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('competition_pageant_category_weights');
    }
};