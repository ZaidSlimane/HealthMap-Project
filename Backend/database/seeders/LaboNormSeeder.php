<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class LaboNormSeeder extends Seeder
{
    public function run(): void
    {
        // Insert reference ranges for common lab tests
        $norms = [
            ['id_norm' => 1,  'libel_norm' => 'mm/h',     'val_n_e' => '1-10 mm',       'val_n_f' => '3-10 mm',       'val_n_h' => '3-10 mm'],
            ['id_norm' => 2,  'libel_norm' => 'mm/2h',    'val_n_e' => '5-20 mm',       'val_n_f' => '8-15 mm',       'val_n_h' => '8-15 mm'],
            ['id_norm' => 3,  'libel_norm' => 'g/l',      'val_n_e' => '0.70-1.00 g/l', 'val_n_f' => '0.60-0.80 g/l', 'val_n_h' => '0.70-1.00 g/l'],
            ['id_norm' => 4,  'libel_norm' => 'mg/l',     'val_n_e' => '1.9-166 mg/l',  'val_n_f' => '1.9-166 mg/l',  'val_n_h' => '1.9-166 mg/l'],
            ['id_norm' => 5,  'libel_norm' => 'mg/l',     'val_n_e' => '0-2 mg/l',      'val_n_f' => '0-2 mg/l',      'val_n_h' => '0-2 mg/l'],
            ['id_norm' => 6,  'libel_norm' => 'UI/l',     'val_n_e' => '10-40 UI/l',    'val_n_f' => '7-35 UI/l',     'val_n_h' => '10-40 UI/l'],
            ['id_norm' => 7,  'libel_norm' => 'UI/l',     'val_n_e' => '7-35 UI/l',     'val_n_f' => '7-35 UI/l',     'val_n_h' => '10-40 UI/l'],
            ['id_norm' => 8,  'libel_norm' => 'mmol/l',   'val_n_e' => '136-146',       'val_n_f' => '136-146',       'val_n_h' => '136-146'],
            ['id_norm' => 9,  'libel_norm' => 'mmol/l',   'val_n_e' => '3.5-5.0',       'val_n_f' => '3.5-5.0',       'val_n_h' => '3.5-5.0'],
            ['id_norm' => 10, 'libel_norm' => 'mg/l',     'val_n_e' => '0-5 mg/l',      'val_n_f' => '0-5 mg/l',      'val_n_h' => '0-5 mg/l'],
            ['id_norm' => 11, 'libel_norm' => 'g/l',      'val_n_e' => '1.5-2.5 g/l',   'val_n_f' => '0.06-0.11 g/l', 'val_n_h' => '0.06-0.11 g/l'],
            ['id_norm' => 12, 'libel_norm' => 'mmol/l',   'val_n_e' => '135-250',       'val_n_f' => '135-250',       'val_n_h' => '135-250'],
            ['id_norm' => 13, 'libel_norm' => 'mg/l',     'val_n_e' => '60-110',        'val_n_f' => '44-80 mg/l',    'val_n_h' => '44-133 mg/l'],
            ['id_norm' => 14, 'libel_norm' => 'g/l',      'val_n_e' => '1.20-1.50 g/l', 'val_n_f' => '1.20-1.50 g/l', 'val_n_h' => '1.20-1.50 g/l'],
            ['id_norm' => 15, 'libel_norm' => 'g/l',      'val_n_e' => null,            'val_n_f' => '0.60-1.60 g/l', 'val_n_h' => '0.70-1.70 g/l'],
            ['id_norm' => 16, 'libel_norm' => 'g/l',      'val_n_e' => null,            'val_n_f' => '0.35-1.50 g/l', 'val_n_h' => '0.40-1.70 g/l'],
            ['id_norm' => 17, 'libel_norm' => 'µIU/ml',   'val_n_e' => '0.5-6.0',       'val_n_f' => '0.4-4.0',       'val_n_h' => '0.4-4.0'],
            ['id_norm' => 18, 'libel_norm' => 'µg/l',     'val_n_e' => '7-140 µg/l',    'val_n_f' => '11-307 µg/l',   'val_n_h' => '24-336 µg/l'],
        ];

        foreach ($norms as $norm) {
            DB::table('labo_norm')->updateOrInsert(['id_norm' => $norm['id_norm']], $norm);
        }

        // Link labo_test analyses to their norms
        // V.DE SEDIMENTATION → norm 1 (mm/h) — we'll use norm 1 for VS 1h and norm 2 for VS 2h
        // but labo_test.norm_id is per test, so map based on test content
        $testNormMap = [
            13 => 1,  // V.DE SEDIMENTATION → mm/h VS 1h range
            21 => 3,  // GLYCEMIE → g/l
            22 => 13, // CREATININE SANGUINE → mg/l
            29 => 4,  // BILIRUBINE TOTALE → mg/l 1.9-166
            30 => 5,  // BILIRUBINE DIRECTE → mg/l 0-2
            31 => 6,  // ASAT(TGO) → UI/l
            32 => 7,  // ALAT(TGP) → UI/l
            33 => 15, // CHOLESTROL TOTAL → g/l
            34 => 16, // TRIGLYCERIDE → g/l
            23 => 8,  // NATREMIE → mmol/l
            24 => 9,  // KALIEMIE → mmol/l
            43 => 10, // CRP → mg/l
            28 => 11, // ACIDE URIQUE → g/l
            58 => 17, // TSH3 → µIU/ml
            39 => 18, // FERRITINE → µg/l
        ];

        foreach ($testNormMap as $analyseId => $normId) {
            DB::table('labo_test')
                ->where('id_analyse', $analyseId)
                ->update(['norm_id' => $normId]);
        }

        $this->command->info('✓ labo_norm: ' . count($norms) . ' reference ranges seeded');
        $this->command->info('✓ labo_test: ' . count($testNormMap) . ' tests linked to norms');
    }
}
