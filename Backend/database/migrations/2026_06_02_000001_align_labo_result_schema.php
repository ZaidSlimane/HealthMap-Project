<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Align labo_result table with the Smart Expansion workflow:
     * - Add analyse_id for norm lookups
     * - Add admission_id for patient context
     * - Add etat for state machine (0=New, 2=Entered, 3=Validated)
     * - Rename numeric_value → res, text_value → observ, unit → unite
     * - Add date_res for result entry timestamp
     * - Add performed_by for audit trail
     */
    public function up(): void
    {
        Schema::table('labo_result', function (Blueprint $table) {
            // Add analyse_id for normal range lookup
            if (!Schema::hasColumn('labo_result', 'analyse_id')) {
                $table->unsignedBigInteger('analyse_id')->nullable()->after('labo_demande_item_id');
                $table->foreign('analyse_id')->references('id_analyse')->on('labo_test')->nullOnDelete();
            }

            // Add admission_id for patient context (age/gender lookup)
            if (!Schema::hasColumn('labo_result', 'admission_id')) {
                $table->foreignId('admission_id')->nullable()->after('labo_demande_id')
                    ->constrained('admissions')->nullOnDelete();
            }

            // Add etat (state machine)
            if (!Schema::hasColumn('labo_result', 'etat')) {
                $table->tinyInteger('etat')->default(0)->comment('0=New, 2=Entered, 3=Validated');
            }

            // Rename numeric_value → res (backwards compatible)
            if (Schema::hasColumn('labo_result', 'numeric_value') && !Schema::hasColumn('labo_result', 'res')) {
                $table->renameColumn('numeric_value', 'res');
            }

            // Rename text_value → observ (backwards compatible)
            if (Schema::hasColumn('labo_result', 'text_value') && !Schema::hasColumn('labo_result', 'observ')) {
                $table->renameColumn('text_value', 'observ');
            }

            // Rename unit → unite (backwards compatible)
            if (Schema::hasColumn('labo_result', 'unit') && !Schema::hasColumn('labo_result', 'unite')) {
                $table->renameColumn('unit', 'unite');
            }

            // Add date_res for result entry timestamp
            if (!Schema::hasColumn('labo_result', 'date_res')) {
                $table->timestamp('date_res')->nullable()->after('observ');
            }

            // Add per_recep (person who received/entered result)
            if (!Schema::hasColumn('labo_result', 'per_recep')) {
                $table->unsignedBigInteger('per_recep')->nullable()->after('per_prelev');
            }

            // Ensure performed_by exists (for backward compatibility)
            if (!Schema::hasColumn('labo_result', 'performed_by')) {
                $table->unsignedBigInteger('performed_by')->nullable()->after('per_recep');
            }

            // Add index for common queries
            $table->index('analyse_id');
            $table->index('admission_id');
            $table->index('etat');
        });
    }

    public function down(): void
    {
        Schema::table('labo_result', function (Blueprint $table) {
            // Drop indices
            $table->dropIndex(['analyse_id']);
            $table->dropIndex(['admission_id']);
            $table->dropIndex(['etat']);

            // Drop foreign keys
            if (Schema::hasColumn('labo_result', 'analyse_id')) {
                $table->dropForeign(['analyse_id']);
            }
            if (Schema::hasColumn('labo_result', 'admission_id')) {
                $table->dropForeign(['admission_id']);
            }
            if (Schema::hasColumn('labo_result', 'per_recep')) {
                $table->dropForeign(['per_recep']);
            }

            // Drop columns
            $table->dropColumnIfExists('analyse_id');
            $table->dropColumnIfExists('admission_id');
            $table->dropColumnIfExists('etat');
            $table->dropColumnIfExists('date_res');
            $table->dropColumnIfExists('per_recep');

            // Rename back (if needed in future)
            if (Schema::hasColumn('labo_result', 'res')) {
                $table->renameColumn('res', 'numeric_value');
            }
            if (Schema::hasColumn('labo_result', 'observ')) {
                $table->renameColumn('observ', 'text_value');
            }
            if (Schema::hasColumn('labo_result', 'unite')) {
                $table->renameColumn('unite', 'unit');
            }
        });
    }
};
