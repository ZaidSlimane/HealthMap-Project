<?php

namespace App\Modules\Laboratory\Controllers;

use App\Http\Controllers\Controller;
use App\Modules\Laboratory\Services\LaboNormHydrationService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/**
 * Handles the "Saisie des résultats" workflow (Phase 3 & 4).
 *
 * Phase 3 (Dynamic Hydration):
 *   GET  /laboratory/saisie/{admissionId}   → Fetch all labo_result rows for the admission,
 *                                             hydrate with age/gender-specific normal ranges,
 *                                             group by analysis parent.
 *
 * Phase 4 (Result Saving):
 *   POST /laboratory/saisie/{admissionId}   → Atomic transaction: update res, observ, unite,
 *                                             set date_res = NOW(), transition etat 0→2.
 *   POST /laboratory/saisie/{admissionId}/validate → Mark as completed (etat 3).
 */
class LaboSaisieController extends Controller
{
    public function __construct(
        private readonly LaboNormHydrationService $hydrationService
    ) {}

    /**
     * GET /laboratory/saisie/{admissionId}
     *
     * Returns the patient banner + grouped result rows with patient-specific normal ranges.
     */
    public function show(int $admissionId): JsonResponse
    {
        try {
            $data = $this->hydrationService->hydrateForAdmission($admissionId);

            if (empty($data)) {
                return response()->json(['message' => 'Admission not found'], 404);
            }

            return response()->json($data);
        } catch (\Exception $e) {
            return response()->json(['message' => 'Error loading saisie data: ' . $e->getMessage()], 500);
        }
    }

    /**
     * POST /laboratory/saisie/{admissionId}
     *
     * Body: { "results": [{ "id": 5, "res": "12", "observ": "", "unite": "g/dL" }, ...] }
     *
     * Saves the values in an atomic transaction:
     * 1. Update labo_result: res, observ, unite, date_res, etat=2
     * 2. Update labo_demande status: pending → in_progress
     */
    public function save(int $admissionId, Request $request): JsonResponse
    {
        $results = $request->input('results', []);

        if (empty($results)) {
            return response()->json(['message' => 'No results provided'], 422);
        }

        try {
            DB::transaction(function () use ($admissionId, $results) {
                $demandeIds = [];

                foreach ($results as $result) {
                    $id = $result['id'] ?? null;
                    if (!$id) {
                        continue;
                    }

                    // Get the associated demande_id for status update
                    $demandeId = DB::table('labo_result')
                        ->where('id', $id)
                        ->where('admission_id', $admissionId)
                        ->value('labo_demande_id');

                    if ($demandeId) {
                        $demandeIds[$demandeId] = $demandeId;
                    }

                    // Update the result row
                    DB::table('labo_result')
                        ->where('id', $id)
                        ->where('admission_id', $admissionId)
                        ->update([
                            'res'        => $result['res'] ?? null,
                            'observ'     => $result['observ'] ?? null,
                            'unite'      => $result['unite'] ?? null,
                            'date_res'   => now(),
                            'etat'       => 2, // Saisie (entered)
                            'updated_at' => now(),
                        ]);
                }

                // Update demande status: pending → in_progress
                if (!empty($demandeIds)) {
                    DB::table('labo_demande')
                        ->whereIn('id', array_values($demandeIds))
                        ->where('status', 'pending')
                        ->update(['status' => 'in_progress']);
                }
            });

            return response()->json(['message' => 'Results saved successfully.']);
        } catch (\Exception $e) {
            return response()->json(['message' => 'Error saving results: ' . $e->getMessage()], 500);
        }
    }

    /**
     * POST /laboratory/saisie/{admissionId}/validate
     *
     * Mark all results as validated (etat = 3) and update demande status to 'completed'.
     */
    public function validate(int $admissionId, Request $request): JsonResponse
    {
        try {
            DB::transaction(function () use ($admissionId) {
                // Get all demande_ids for this admission
                $demandeIds = DB::table('labo_result')
                    ->where('admission_id', $admissionId)
                    ->distinct('labo_demande_id')
                    ->pluck('labo_demande_id')
                    ->toArray();

                // Update results: etat 2 → 3 (validated)
                DB::table('labo_result')
                    ->where('admission_id', $admissionId)
                    ->where('etat', 2)
                    ->update(['etat' => 3, 'updated_at' => now()]);

                // Update demandes: in_progress → completed
                if (!empty($demandeIds)) {
                    DB::table('labo_demande')
                        ->whereIn('id', $demandeIds)
                        ->where('status', 'in_progress')
                        ->update(['status' => 'completed']);
                }
            });

            return response()->json(['message' => 'Results validated successfully.']);
        } catch (\Exception $e) {
            return response()->json(['message' => 'Error validating results: ' . $e->getMessage()], 500);
        }
    }

    /**
     * GET /laboratory/saisie (list view — admissions with pending labo_result rows)
     *
     * Returns paginated list of admissions with unsaisied results (etat=0) ready for entry.
     */
    public function index(Request $request): JsonResponse
    {
        try {
            $perPage = (int)$request->input('per_page', 15);
            $page = (int)$request->input('page', 1);

            $rows = DB::table('labo_result as lr')
                ->join('admissions as a', 'a.id', '=', 'lr.admission_id')
                ->join('patients as p', 'p.id', '=', 'a.patient_id')
                ->join('services as s', 's.id', '=', 'a.service_id')
                ->leftJoin('users as u', 'u.id', '=', 'lr.per_recep')
                ->leftJoin('labo_demande as ld', 'ld.id', '=', 'lr.labo_demande_id')
                ->where('lr.etat', 0) // Nouveau — not yet saisied
                ->groupBy('a.id', 'p.name', 'p.first_name', 's.name', 'u.name', 'u.first_name', 'ld.created_at', 'lr.labo_demande_id')
                ->select(
                    'a.id as admission_id',
                    DB::raw("CONCAT(COALESCE(p.name, ''), ' ', COALESCE(p.first_name, '')) as patient_name"),
                    's.name as service',
                    DB::raw("COALESCE(CONCAT(COALESCE(u.name, ''), ' ', COALESCE(u.first_name, '')), 'Service laboratoire') as medecin"),
                    DB::raw('COALESCE(ld.created_at, MIN(lr.created_at)) as date_request'),
                    DB::raw('COUNT(lr.id) as test_count')
                )
                ->orderBy('date_request', 'desc')
                ->paginate($perPage, ['*'], 'page', $page);

            return response()->json($rows);
        } catch (\Exception $e) {
            return response()->json(['message' => 'Error fetching worklist: ' . $e->getMessage()], 500);
        }
    }
}
