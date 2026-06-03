<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Create labo_norm (reference ranges)
        Schema::create('labo_norm', function (Blueprint $table) {
            $table->id('id_norm');
            $table->string('libel_norm')->comment('Unit and display label, e.g. g/dL');
            $table->string('val_n_e')->nullable()->comment('Child range (age < 16)');
            $table->string('val_n_f')->nullable()->comment('Female range (adult)');
            $table->string('val_n_h')->nullable()->comment('Male range (adult)');
            $table->timestamps();
        });

        // 2. Add norm_id FK to labo_test
        Schema::table('labo_test', function (Blueprint $table) {
            $table->unsignedBigInteger('norm_id')->nullable()->after('reactif_id');
            $table->foreign('norm_id')->references('id_norm')->on('labo_norm')->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('labo_test', function (Blueprint $table) {
            $table->dropForeign(['norm_id']);
            $table->dropColumn('norm_id');
        });
        Schema::dropIfExists('labo_norm');
    }
};
