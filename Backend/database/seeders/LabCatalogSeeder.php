<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class LabCatalogSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Seed labo_groupe (Departments)
        DB::table('labo_groupe')->upsert([
            ['id_groupe' => 1, 'code' => 'B', 'libel_groupe' => 'Biochemie'],
            ['id_groupe' => 2, 'code' => 'H', 'libel_groupe' => 'Hemobiologie'],
            ['id_groupe' => 3, 'code' => 'S', 'libel_groupe' => 'Serologie'],
            ['id_groupe' => 4, 'code' => 'HS', 'libel_groupe' => 'Hemostase'],
            ['id_groupe' => 5, 'code' => 'I', 'libel_groupe' => 'Immunologie'],
            ['id_groupe' => 6, 'code' => 'HR', 'libel_groupe' => 'Hormonologie'],
            ['id_groupe' => 7, 'code' => 'G', 'libel_groupe' => 'Genitique'],
            ['id_groupe' => 8, 'code' => 'T', 'libel_groupe' => 'Marqueurs tumoreaux'],
            ['id_groupe' => 9, 'code' => 'M', 'libel_groupe' => 'Microbilogie'],
            ['id_groupe' => 10, 'code' => 'D', 'libel_groupe' => 'Divers'],
        ], ['id_groupe'], ['code', 'libel_groupe']);

        $this->command->info('✓ labo_groupe: 10 departments seeded');

        // 2. Seed labo_tube (Collection Containers)
        $tubes = [
            [1, 'Test osultivan'], [2, 'BK crachats'], [3, 'Bk urines'],
            [4, 'Calcul urinaire'], [5, 'Chimie urin 10'], [6, 'chimie urinaire'],
            [7, 'Hgpo'], [8, 'Citraté'], [9, 'Compte ADDS'],
            [10, 'Coproculture'], [11, 'Ecb crachat'], [12, 'Ecb gorge'],
            [13, 'Ecb liqui synov'], [14, 'Ecb pus'], [15, 'Ecb pv'],
            [16, 'Ecbu'], [17, 'Edta'], [18, 'Eosino pharingé'],
            [19, 'Eosino nasale'], [20, 'Examen direct'], [21, 'HEPARINE'],
            [22, 'TUBE SEC'], [23, 'RECIPIENT STERILLE'], [24, 'CRACHOIR'],
            [25, 'ÉCOUVILLONS STERILLE'], [26, 'FROTTIS SUR LAME'], [27, 'MILIEU SPECIFIQUE'],
        ];

        DB::table('labo_tube')->upsert(
            array_map(fn($t) => ['id_tube' => $t[0], 'libel_tube' => $t[1]], $tubes),
            ['id_tube'],
            ['libel_tube']
        );

        $this->command->info('✓ labo_tube: ' . count($tubes) . ' tubes seeded');

        // 3. Seed labo_bilan (Test Bundles)
        $bilans = [
            [1, 'B.P.O'], [2, 'General'], [3, 'Hépatique'], [4, 'Immunologique'],
            [5, 'Inflammatoire'], [6, 'Lipidique'], [7, 'Phospho calcique'],
            [8, 'Prénuptial femme'], [9, 'Prénuptial homme'], [10, 'Preoperatoire'],
            [11, 'Rénal'], [12, 'Thyroidie'], [13, 'Thyroid enfant'],
            [14, 'Thrombose'], [15, 'B.DIABET'],
        ];

        DB::table('labo_bilan')->upsert(
            array_map(fn($b) => ['id' => $b[0], 'label' => $b[1], 'is_active' => true], $bilans),
            ['id'],
            ['label', 'is_active']
        );

        $this->command->info('✓ labo_bilan: ' . count($bilans) . ' bundles seeded');

        // 4. Seed labo_test (Individual Analyses)
        $tests = [
            [1, 2, 'FORMULE NUMERATION SANGUINE (FNS)', 'FNS', 3, 0],
            [13, 1, 'V.DE SEDIMENTATION', 'V.DE SEDIMENTATION', 3, 0],
            [14, 1, 'GROUPE RHESUS', 'GROUPE RHESUS', 3, 0],
            [15, 1, 'PHENOTYPE', 'PHENOTYPE', 3, 0],
            [16, 1, 'TAUX DE PROTHROMBINE', 'TAUX DE PROTHROMBINE', 5, 0],
            [17, 1, 'INR', 'INR', 3, 0],
            [18, 1, 'TCK', 'TCK', 2, 0],
            [19, 1, 'UREE SANGUIN', 'UREE SANGUIN', 5, 0],
            [20, 1, 'UREE POST_DIALYSE', 'UREE POST_DIALYSE', 22, 0],
            [21, 1, 'GLYCEMIE', 'GLYCEMIE', 3, 0],
            [22, 1, 'CREATININE SANGUINE', 'CREATININE SANGUINE', 3, 0],
            [23, 1, 'NATREMIE', 'NATREMIE', 2, 0],
            [24, 1, 'KALIEMIE(K+)', 'KALIEMIE(K+)', 3, 0],
            [25, 1, 'CHLORE(CL-)', 'CHLORE(CL-)', 3, 0],
            [26, 1, 'CALCEMIE', 'CALCEMIE', 3, 0],
            [27, 1, 'PHOSPHOREMIE', 'PHOSPHOREMIE', 2, 0],
            [28, 1, 'ACIDE URIQUE', 'ACIDE URIQUE', 3, 0],
            [29, 1, 'BILIRUBINE TOTALE', 'BILIRUBINE TOTALE', 3, 0],
            [30, 1, 'BILIRUBINE DIRECTE', 'BILIRUBINE DIRECTE', 3, 0],
            [31, 1, 'ASAT(TGO)', 'ASAT(TGO)', 3, 0],
            [32, 1, 'ALAT(TGP)', 'ALAT(TGP)', 3, 0],
            [33, 1, 'CHOLESTROL TOTAL', 'CHOLESTROL TOTAL', 3, 0],
            [34, 1, 'TRIGLYCERIDE', 'TRIGLYCERIDE', 8, 0],
            [35, 1, 'HDL', 'HDL', 3, 0],
            [36, 1, 'LDL', 'LDL', 8, 0],
            [37, 1, 'FER SERIQUE', 'FER SERIQUE', 7, 0],
            [38, 1, 'TIBC', 'TIBC', 4, 0],
            [39, 1, 'FERRITINE', 'FERRITINE', 3, 0],
            [40, 1, 'COEFFICIENT DE SATURATION', 'COEFFICIENT DE SATURATION', 1, 0],
            [41, 1, 'PROTIDES TOTAUX', 'PROTIDES TOTAUX', 1, 0],
            [42, 1, 'PROTEINES DES 24H', 'PROTEINES DES 24H', 1, 0],
            [43, 3, 'CRP', 'CRP', 1, 0],
            [44, 1, 'UREE URINAIRE', 'UREE URINAIRE', 1, 0],
            [45, 1, 'CREAT URINIARE', 'CREAT URINIARE', 16, 0],
            [46, 1, 'Na+ URINAIRE', 'Na+ URINAIRE', 1, 0],
            [47, 1, 'K+ URINAIRE', 'K+ URINAIRE', 1, 0],
            [48, 1, 'CHL URINAIRE', 'CHL URINAIRE', 1, 0],
            [49, 1, 'CA++ URINAIRE', 'CA++ URINAIRE', 1, 0],
            [50, 1, 'PHOS-URINAIRE', 'PHOS-URINAIRE', 1, 0],
            [51, 1, 'A.URIQUE URINAIRE', 'A.URIQUE URINAIRE', 1, 0],
            [52, 1, 'AMYLASE', 'AMYLASE', 1, 0],
            [53, 1, 'ALBUMINE', 'ALBUMINE', 1, 0],
            [54, 1, 'GLYCEMIE POST-PRANDIAL', 'GLYCEMIE POST-PRANDIAL', 1, 0],
            [55, 1, 'TROPONINE(TNHS)', 'TROPONINE(TNHS)', 1, 0],
            [56, 1, 'FT4(FT4N)', 'FT4(FT4N)', 1, 0],
            [57, 1, 'FT3', 'FT3', 1, 0],
            [58, 1, 'TSH3', 'TSH3', 1, 0],
            [59, 1, 'SEROLOGIE DE WRIGHTE', 'SEROLOGIE DE WRIGHTE', 1, 0],
            [60, 3, 'HIV', 'HIV', 1, 0],
            [61, 1, 'ECBU', 'ECBU', 1, 0],
            [62, 1, 'ATB', 'ATB', 1, 0],
            [63, 1, 'ECB LCR', 'ECB LCR', 1, 0],
            [64, 1, 'HEMOCULTURE', 'HEMOCULTURE', 1, 0],
            [65, 1, 'COPRO CUTRUE', 'COPRO CUTRUE', 1, 0],
            [66, 1, 'PARASITOLOGIE', 'PARASITOLOGIE', 1, 0],
            [67, 1, 'PRELEVEMENT VAGINAL', 'PRELEVEMENT VAGINAL', 1, 0],
            [68, 1, 'P.ORL', 'P.ORL', 1, 0],
            [69, 1, 'ECB DU PUS', 'ECB DU PUS', 1, 0],
        ];

        DB::table('labo_test')->upsert(
            array_map(fn($t) => [
                'id_analyse' => $t[0],
                'id_groupe' => $t[1],
                'libel_analyse' => $t[2],
                'libel_pseudo' => $t[3],
                'tube_id' => $t[4],
                'reactif_id' => $t[5] ?: null,
                'active' => true,
            ], $tests),
            ['id_analyse'],
            ['id_groupe', 'libel_analyse', 'libel_pseudo', 'tube_id', 'reactif_id', 'active']
        );

        $this->command->info('✓ labo_test: ' . count($tests) . ' analyses seeded');

        // 5. Seed labo_bilan_analyse (Bundle ↔ Test mapping)
        $mappings = [
            [1, 1, 0],   // B.P.O → FNS
            [2, 1, 0],   // General → FNS
            [3, 45, 0],  // Hépatique → CREAT URINAIRE
            [3, 28, 1],  // Hépatique → ACIDE URIQUE
            [3, 32, 2],  // Hépatique → ALAT(TGP)
        ];

        foreach ($mappings as $m) {
            DB::table('labo_bilan_analyse')->updateOrInsert(
                ['bilan_id' => $m[0], 'analyse_id' => $m[1]],
                ['order_aff' => $m[2]]
            );
        }

        $this->command->info('✓ labo_bilan_analyse: ' . count($mappings) . ' mappings seeded');

        $this->command->info('');
        $this->command->info('🧪 Lab catalog seeding complete!');
    }
}
