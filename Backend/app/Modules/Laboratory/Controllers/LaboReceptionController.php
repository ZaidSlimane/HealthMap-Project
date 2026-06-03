<?php

namespace App\Modules\Laboratory\Controllers;

use App\Http\Controllers\Controller;
use App\Modules\ClinicalCore\Models\Admission;
use App\Modules\Laboratory\Models\LaboDemande;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LaboReceptionController extends Controller
{
    /**
     * GET /laboratory/reception
     * Returns pending lab requests awaiting sample receipt.
     */
    public function index(Request $request): JsonResponse
    {
        $demandes = LaboDemande::whereIn('status', ['pending', 'in_progress'])
            ->whereNull('date_recep')
            ->with([
                'consultation.patient',
                'consultation.doctor',
                'consultation.admission',
                'requestedBy',
                'items',
            ])
            ->orderByDesc('created_at')
            ->get()
            ->map(function ($demande) {
                $admission = $demande->consultation?->admission
                    ?? ($demande->admission_id ? Admission::with('patient')->find($demande->admission_id) : null);

                $patient = $demande->consultation?->patient
                    ?? $admission?->patient;

                return [
                    'id' => $demande->id,
                    'admission_number' => $admission?->id,
                    'admission_id' => $demande->admission_id,
                    'patient' => $patient ? [
                        'nom' => $patient->nom ?? $patient->name,
                        'prenom' => $patient->prenom ?? $patient->first_name,
                        'name' => $patient->name ?? $patient->nom,
                        'first_name' => $patient->first_name ?? $patient->prenom,
                    ] : null,
                    'service' => $admission?->service?->name ?? $admission?->service?->label ?? null,
                    'doctor' => $demande->consultation?->doctor ? [
                        'name' => $demande->consultation->doctor->name,
                    ] : null,
                    'requested_at' => $demande->created_at,
                    'requested_by' => $demande->requestedBy ? [
                        'name' => $demande->requestedBy->name,
                    ] : null,
                    'nurse' => $demande->requestedBy ? [
                        'name' => $demande->requestedBy->name,
                    ] : null,
                    'collection_date' => $demande->date_recep,
                    'urgency' => $demande->urgency,
                    'status' => $demande->status,
                    'notes' => $demande->notes,
                    'items' => $demande->items,
                ];
            });

        return response()->json($demandes);
    }

    /**
     * PATCH /laboratory/reception/{id}/receive
     * Marks a sample as received by setting date_recep = now() on the labo_demande record.
     * Also updates the status to 'in_progress' if it was 'pending'.
     */
    public function receive(int $id): JsonResponse
    {
        $demande = LaboDemande::findOrFail($id);

        $demande->date_recep = now();
        $demande->requested_by = $demande->requested_by ?? Auth::id();

        if ($demande->status === 'pending') {
            $demande->status = 'in_progress';
        }

        $demande->save();

        return response()->json([
            'message' => 'Prélèvement reçu avec succès.',
            'demande' => $demande->fresh([
                'consultation.patient',
                'consultation.doctor',
            ]),
        ]);
    }

    /**
     * Legacy Start/Démarrer alias for the receptionist workflow.
     */
    public function start(int $id): JsonResponse
    {
        return $this->receive($id);
    }
}
