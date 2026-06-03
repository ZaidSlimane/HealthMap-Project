<?php

namespace App\Modules\Laboratory\Services;

use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

/**
 * LaboNormHydrationService
 * 
 * Handles the Dynamic Hydration logic for the Saisie workflow.
 * For each result row, looks up the patient-specific normal range based on:
 * - analyse_id
 * - age_group (calculated from admission_date vs current date)
 * - gender
 */
class LaboNormHydrationService
{
    /**
     * Age group boundaries (in years)
     */
    private const AGE_GROUPS = [
        '0-1'   => [0, 1],
        '1-5'   => [1, 5],
        '5-12'  => [5, 12],
        '12-18' => [12, 18],
        '18-65' => [18, 65],
        '65+'   => [65, 999],
    ];

    /**
     * Calculate the patient's age group based on date of birth
     */
    public function getAgeGroup(?string $dateOfBirth): ?string
    {
        if (!$dateOfBirth) {
            return null;
        }

        try {
            $dob = Carbon::parse($dateOfBirth);
            $age = $dob->age;

            foreach (self::AGE_GROUPS as $group => [$minAge, $maxAge]) {
                if ($age >= $minAge && $age < $maxAge) {
                    return $group;
                }
            }

            return '65+'; // Default for very old ages
        } catch (\Exception $e) {
            return null;
        }
    }

    /**
     * Hydrate a single result row with patient-specific normal range
     * 
     * @param array $result The result row from labo_result
     * @param string|null $ageGroup Age group (e.g., '5-12')
     * @param string|null $gender Gender ('M', 'F', or null)
     * @return array Hydrated result with 'normal_range' field
     */
    public function hydrateSingleResult(array $result, ?string $ageGroup, ?string $gender): array
    {
        $normalRange = $this->lookupNormalRange(
            $result['analyse_id'] ?? null,
            $ageGroup,
            $gender
        );

        $result['normal_range'] = $normalRange ?? 'Valeur';
        return $result;
    }

    /**
     * Lookup normal range from labo_norm table
     * 
     * Priority:
     * 1. Exact match: (analyse_id, age_group, gender)
     * 2. Fallback: Child/Adult based on age_group
     * 3. Default: 'Valeur'
     */
    private function lookupNormalRange(?int $analyseId, ?string $ageGroup, ?string $gender): ?string
    {
        if (!$analyseId) {
            return null;
        }

        // Get the labo_test → labo_norm mapping
        $norm = DB::table('labo_test as lt')
            ->leftJoin('labo_norm as ln', 'ln.id_norm', '=', 'lt.norm_id')
            ->where('lt.id_analyse', $analyseId)
            ->select(
                'ln.val_n_e',    // Child range (age < 16)
                'ln.val_n_f',    // Female range (adult)
                'ln.val_n_h'     // Male range (adult)
            )
            ->first();

        if (!$norm) {
            return null;
        }

        // Apply age/gender logic
        if ($ageGroup && in_array($ageGroup, ['0-1', '1-5', '5-12', '12-18'])) {
            // Child: use val_n_e
            return $norm->val_n_e ?? null;
        } elseif ($gender === 'F') {
            // Female adult: use val_n_f
            return $norm->val_n_f ?? null;
        } else {
            // Male adult or unknown: use val_n_h
            return $norm->val_n_h ?? null;
        }
    }

    /**
     * Hydrate all results for a saisie session (admission)
     * 
     * @param int $admissionId
     * @return array Grouped results with patient context
     */
    public function hydrateForAdmission(int $admissionId): array
    {
        // Fetch admission + patient
        $admission = DB::table('admissions as a')
            ->join('patients as p', 'p.id', '=', 'a.patient_id')
            ->join('services as s', 's.id', '=', 'a.service_id')
            ->where('a.id', $admissionId)
            ->select(
                'a.id as admission_id',
                'p.id as patient_id',
                'p.name',
                'p.first_name',
                'p.date_of_birth',
                'p.gender',
                's.name as service_name'
            )
            ->first();

        if (!$admission) {
            return [];
        }

        // Calculate patient age and age group
        $ageGroup = $admission->date_of_birth
            ? $this->getAgeGroup($admission->date_of_birth)
            : null;

        // Fetch all result rows for this admission
        $rows = DB::table('labo_result as lr')
            ->leftJoin('labo_test as lt', 'lt.id_analyse', '=', 'lr.analyse_id')
            ->leftJoin('labo_groupe as lg', 'lg.id_groupe', '=', 'lt.id_groupe')
            ->where('lr.admission_id', $admissionId)
            ->select(
                'lr.id',
                'lr.analyse_id',
                'lr.res',
                'lr.unite',
                'lr.observ',
                'lr.etat',
                'lt.libel_analyse',
                'lt.libel_pseudo',
                'lg.libel_groupe as groupe_name'
            )
            ->orderBy('lg.id_groupe')
            ->orderBy('lr.id')
            ->get()
            ->toArray();

        // Hydrate each row with normal range
        $hydratedRows = collect($rows)->map(function ($row) use ($ageGroup, $admission) {
            return $this->hydrateSingleResult((array)$row, $ageGroup, $admission->gender);
        })->toArray();

        // Group by groupe_name
        $groups = collect($hydratedRows)
            ->groupBy('groupe_name')
            ->map(function ($items, $groupName) {
                return [
                    'name' => $groupName ?? 'Autres',
                    'rows' => array_values($items),
                ];
            })
            ->values()
            ->toArray();

        return [
            'patient' => [
                'name'          => trim($admission->name . ' ' . $admission->first_name),
                'date_of_birth' => $admission->date_of_birth,
                'gender'        => $admission->gender,
                'service'       => $admission->service_name,
                'age_group'     => $ageGroup,
            ],
            'groups' => $groups,
        ];
    }

    /**
     * Get all age groups for reference (e.g., in UI dropdowns)
     */
    public static function getAgeGroupOptions(): array
    {
        return array_keys(self::AGE_GROUPS);
    }
}
