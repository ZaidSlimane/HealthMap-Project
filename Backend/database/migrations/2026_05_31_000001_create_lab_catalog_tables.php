<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // All catalog tables already exist — only alter labo_result to the new workflow schema
        // Drop the old labo_result and recreate with the normalized workflow schema
        Schema::dropIfExists('labo_result');

        Schema::create('labo_result', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('analyse_id')->comment('Reference to labo_test');
            $table->foreignId('admission_id')->constrained('admissions')->cascadeOnDelete();
            $table->foreignId('labo_demande_id')->nullable()->constrained('labo_demande')->nullOnDelete();

            // Collection phase
            $table->dateTime('date_prelev')->nullable()->comment('Date of sample collection');
            $table->foreignId('per_prelev')->nullable()->constrained('users')->nullOnDelete()->comment('Who collected the sample');

            // Reception phase
            $table->dateTime('date_recep')->nullable()->comment('Date sample received in lab');
            $table->foreignId('per_recep')->nullable()->constrained('users')->nullOnDelete()->comment('Lab receptionist');

            // Result entry phase
            $table->dateTime('date_res')->nullable()->comment('Date result was entered');
            $table->string('res')->nullable()->comment('The actual result value');
            $table->string('unite', 50)->nullable()->comment('Unit of measurement');
            $table->text('observ')->nullable()->comment('Clinical observations');

            // Validation phase
            $table->foreignId('medecin_validateur')->nullable()->constrained('users')->nullOnDelete()->comment('Validating doctor');

            // Workflow status: 0=Nouveau, 1=Prélevé, 2=Saisie, 3=Validé
            $table->tinyInteger('etat')->default(0)->comment('0=Nouveau, 1=Prélevé, 2=Saisie, 3=Validé');

            $table->timestamps();

            $table->foreign('analyse_id')->references('id_analyse')->on('labo_test')->cascadeOnDelete();
            $table->index(['admission_id', 'etat']);
            $table->index(['labo_demande_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('labo_result');

        // Recreate the old simple schema
        Schema::create('labo_result', function (Blueprint $table) {
            $table->id();
            $table->foreignId('labo_demande_id')->nullable()->constrained('labo_demande')->nullOnDelete();
            $table->unsignedBigInteger('labo_demande_item_id')->nullable();
            $table->string('sub_analysis_name')->nullable();
            $table->decimal('numeric_value', 10, 4)->nullable();
            $table->text('text_value')->nullable();
            $table->string('unit', 50)->nullable();
            $table->string('reference_range')->nullable();
            $table->foreignId('performed_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });
    }
};
