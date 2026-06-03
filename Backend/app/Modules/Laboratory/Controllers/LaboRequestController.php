<?php

namespace App\Modules\Laboratory\Controllers;

use App\Events\ExamRequested;
use App\Events\RequestCancelled;
use App\Http\Controllers\Controller;
use App\Modules\Laboratory\Models\LaboDemande;
use App\Modules\Laboratory\Requests\StoreLaboRequestRequest;
use App\Modules\Laboratory\Services\LaboRequestService;
use App\Modules\ClinicalCore\Models\Admission;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class LaboRequestController extends Controller
{
    public function __construct(
        private readonly LaboRequestService $laboRequestService
    ) {}

    /**
     * Create a new laboratory request.
     */
    public function store(StoreLaboRequestRequest $request): JsonResponse
    {
        $demande = $this->laboRequestService->createRequest($request->validated());

        broadcast(new ExamRequested('laboratory', $demande))->toOthers();

        return response()->json($demande, 201);
    }

    /**
     * List laboratory requests. Filterable by consultation_id or paginated.
     */
    public function index(Request $request): JsonResponse
    {
        if ($request->has('consultation_id')) {
            $results = $this->laboRequestService->getForConsultation(
                (int) $request->input('consultation_id')
            );

            $results->transform(function ($demande) {
                $patient = $demande->consultation?->patient
                    ?? $demande->admission?->patient;

                $demande->setRelation('patient', $patient);
                $demande->setRelation('items', $this->hydrateItems($demande->items, $patient));

                return $demande;
            });

            return response()->json($results);
        }

        $demandes = LaboDemande::with([
                'items',
                'results',
                'requestedBy',
                'consultation.patient',
                'consultation.admission.patient',
                'admission.patient',
            ])
            ->orderBy('created_at', 'desc')
            ->paginate($request->input('per_page', 15));

        $demandes->getCollection()->transform(function ($demande) {
            $patient = $demande->consultation?->patient
                ?? $demande->admission?->patient
                ?? ($demande->admission_id ? Admission::with('patient')->find($demande->admission_id)?->patient : null);

            $demande->setRelation('patient', $patient);
            $demande->setRelation('items', $this->hydrateItems($demande->items));

            return $demande;
        });

        return response()->json($demandes);
    }

    /**
     * Show a single laboratory request with relationships.
     */
    public function show(int $id): JsonResponse
    {
        $demande = LaboDemande::with([
                'items',
                'results',
                'consultation.patient',
                'consultation.admission.patient',
                'admission.patient',
            ])
            ->findOrFail($id);

        $patient = $demande->consultation?->patient
            ?? $demande->admission?->patient;

        $demande->setRelation('patient', $patient);
        $demande->setRelation('items', $this->hydrateItems($demande->items, $patient));

        return response()->json($demande);
    }

    public function storeResults(int $id, Request $request): JsonResponse
    {
        try {
            $this->laboRequestService->saveResults($id, $request->input('results'));
            return response()->json(['message' => 'Résultats enregistrés avec succès']);
        } catch (\Exception $e) {
            return response()->json(['message' => $e->getMessage()], 422);
        }
    }

    public function validate(int $id): JsonResponse
    {
        try {
            $demande = $this->laboRequestService->validate($id);
            return response()->json($demande);
        } catch (\Exception $e) {
            return response()->json(['message' => $e->getMessage()], 422);
        }
    }

    private function hydrateItems($items, $patient = null)
    {
        $age = $patient ? $this->calculateAge($patient->date_of_birth) : null;
        $gender = $patient?->gender;

        return collect($items)->map(function ($item) use ($age, $gender) {
            $details = null;

            if ($item->item_type === 'analysis') {
                $isPanel = DB::table('labo_bilan')
                    ->where('id', $item->item_id)
                    ->exists();

                if ($isPanel) {
                    $details = DB::table('labo_bilan')
                        ->where('id', $item->item_id)
                        ->select('id', 'label as name')
                        ->first();

                    if ($details) {
                        $details->analyses = DB::table('labo_bilan_analyse')
                            ->join('labo_test', 'labo_test.id_analyse', '=', 'labo_bilan_analyse.analyse_id')
                            ->where('labo_bilan_analyse.bilan_id', $item->item_id)
                            ->orderBy('labo_bilan_analyse.order_aff')
                            ->select(
                                'labo_test.id_analyse as id',
                                'labo_test.libel_analyse as name',
                                'labo_test.libel_pseudo as code',
                                'labo_test.tube_id',
                                'labo_test.reactif_id'
                            )
                            ->get()
                            ->map(fn($a) => $this->applyNormalRange($a, $age, $gender));
                    }
                } else {
                    $details = $this->getAnalysisDetails($item->item_id, $age, $gender);
                }
            } elseif ($item->item_type === 'panel') {
                $details = DB::table('labo_bilan')
                    ->where('id', $item->item_id)
                    ->select('id', 'label as name')
                    ->first();

                if ($details) {
                    $details->analyses = DB::table('labo_bilan_analyse')
                        ->join('labo_test', 'labo_test.id_analyse', '=', 'labo_bilan_analyse.analyse_id')
                        ->where('labo_bilan_analyse.bilan_id', $item->item_id)
                        ->orderBy('labo_bilan_analyse.order_aff')
                        ->select(
                            'labo_test.id_analyse as id',
                            'labo_test.libel_analyse as name',
                            'labo_test.libel_pseudo as code',
                            'labo_test.tube_id',
                            'labo_test.reactif_id'
                        )
                        ->get()
                        ->map(fn($a) => $this->applyNormalRange($a, $age, $gender));
                }
            }

            $item->analysis = $details;
            return $item;
        });
    }

    private function getAnalysisDetails($id, $age, $gender)
    {
        $data = DB::table('labo_test')
            ->leftJoin('labo_groupe', 'labo_groupe.id_groupe', '=', 'labo_test.id_groupe')
            ->where('labo_test.id_analyse', $id)
            ->select(
                'labo_test.id_analyse as id',
                'labo_test.libel_analyse as name',
                'labo_test.libel_pseudo as code',
                'labo_test.tube_id',
                'labo_test.reactif_id',
                'labo_groupe.libel_groupe as groupe'
            )
            ->first();

        return $data ? $this->applyNormalRange($data, $age, $gender) : null;
    }

    private function applyNormalRange($data, $age, $gender)
    {
        return (object) array_merge((array) $data, ['reference_range' => 'Valeur']);
    }

    private function calculateAge($dob)
    {
        if (!$dob) return null;
        return \Carbon\Carbon::parse($dob)->age;
    }

    /**
     * Cancel a pending laboratory request.
     */
    public function cancel(int $id): JsonResponse
    {
        $demande = $this->laboRequestService->cancel($id);

        broadcast(new RequestCancelled('laboratory', $demande->id))->toOthers();

        return response()->json($demande);
    }
}
