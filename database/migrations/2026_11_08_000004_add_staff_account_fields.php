<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE users MODIFY role ENUM('Administrator','Tabulator','Judge','Event Organizer') NOT NULL");
        }
        Schema::table('users', function (Blueprint $table) {
            $table->boolean('must_change_password')->default(false);
        });
    }

    public function down(): void
    {
        // Removing an account role or forced-reset state could invalidate existing accounts.
        throw new RuntimeException('This migration cannot be rolled back automatically; preserve and review staff accounts first.');
    }
};