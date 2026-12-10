<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('competition_pageant_sheet_themes', function (Blueprint $table) {
            $table->string('image_filename', 80)->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('competition_pageant_sheet_themes', function (Blueprint $table) {
            $table->dropColumn('image_filename');
        });
    }
};