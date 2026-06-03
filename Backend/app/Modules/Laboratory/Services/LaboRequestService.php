<?php

namespace App\Modules\Laboratory\Services;

use App\Modules\ClinicalCore\Models\Admission;
use App\Modules\ClinicalCore\Models\Patient;
use App\Modules\ClinicalCore\Models\Service;
use App\Modules\Laboratory\Models\LaboDemande;
use App\Modules\Laboratory\Models\LaboDemandeItem;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class LaboRequestService
{
    /**
     * Create a LaboDemande with associated LaboDemandeItem rows.
     * When a bilan (panel) is selected, expand it into individual labo_result rows.
     *
     * @param array $data Must contain request context plus 'items' (array of ['item_type', 'item_id'])
     * @return LaboDemande The created demande with items loaded
     */
    public function createRequest(array $data): LaboDemande
    {
        return DB::transaction(function () use ($data) {
            $admissionId = $data['admission_id'] ?? null;
            $consultationId = $data['consultation_id'] ?? null;

            if (!$admissionId && !$consultationId && !empty($data['patient'])) {
                $patient = Patient::create(array_merge($data['patient'], [
                    'establishment_id' => Auth::user()?->establishment_id,
                ]));

                $labService = Service::query()
                    ->where('name', 'like', '%lab%')
                    ->orWhere('name', 'like', '%labor%')
                    ->orWhere('name', 'like', '%labo%')
                    ->first();

                abort_unless($labService, 422, 'No laboratory service is configured.');

                $admission = Admission::create([
                    'patient_id' => $patient->id,
                    'service_id' => $labService->id,
                    'bed_id' => null,
                    'date_admission' => now(),
                    'motif_admission' => 'Labo externe',
                    'mode' => 'normale',
                    'status' => 'active',
                    'establishment_id' => Auth::user()?->establishment_id,
                ]);

                $admissionId = $admission->id;
            }

            $demande = LaboDemande::create([
                'consultation_id' => $consultationId,
                'admission_id' => $admissionId,
                'urgency' => $data['urgency'] ?? 'normale',
                'status' => 'pending',
                'notes' => $data['notes'] ?? null,
                'requested_by' => Auth::id(),
            ]);

            // Resolve the admission_id for labo_result rows
            if (!$admissionId && $consultationId) {
                $admissionId = DB::table('consultations')
                    ->where('id', $consultationId)
                    ->value('admission_id');
            }

            // Collect all analyse IDs to create labo_result rows
            $analyseIds = [];

            foreach ($data['items'] as $item) {
                LaboDemandeItem::create([
                    'labo_demande_id' => $demande->id,
                    'item_type' => $item['item_type'],
                    'item_id' => $item['item_id'],
                ]);

                if ($item['item_type'] === 'panel') {
                    // Expand the bilan into its individual analyses
                    $bilanAnalyses = DB::table('labo_bilan_analyse')
                        ->where('bilan_id', $item['item_id'])
                        ->pluck('analyse_id')
                        ->toArray();
                    $analyseIds = array_merge($analyseIds, $bilanAnalyses);
                } else {
                    // Individual analysis
                    $analyseIds[] = $item['item_id'];
                }
            }

            // Deduplicate and create labo_result rows with etat=0 (Nouveau)
            $analyseIds = array_unique($analyseIds);

            if ($admissionId && count($analyseIds) > 0) {
                $now = now();
                $resultRows = array_map(fn($analyseId) => [
                    'analyse_id' => $analyseId,
                    'admission_id' => $admissionId,
                    'labo_demande_id' => $demande->id,
                    'etat' => 0, // Nouveau
                    'created_at' => $now,
                    'updated_at' => $now,
                ], $analyseIds);

                DB::table('labo_result')->insert($resultRows);
            }

            return $demande->load(['items', 'requestedBy', 'consultation.patient', 'consultation.admission']);
        });
    }

    /**
     * Get all LaboDemande records for a consultation with items eager-loaded.
     */
    public function getForConsultation(int $consultationId): Collection
    {
        return LaboDemande::where('consultation_id', $consultationId)
            ->with([
                'items',
                'results',
                'requestedBy',
                'consultation.patient',
                'consultation.admission.patient',
                'admission.patient',
            ])
            ->get();
    }

    /**
     * Cancel a pending LaboDemande. Aborts with 422 if not pending.
     */
    public function cancel(int $id): LaboDemande
    {
        $demande = LaboDemande::findOrFail($id);

        if ($demande->status !== 'pending') {
            abort(422, 'Only pending requests can be cancelled.');
        }

        $demande->update([
            'status' => 'cancelled',
        ]);

        return $demande->fresh();
    }

    public function validate(int $id): LaboDemande
    {
        return DB::transaction(function () use ($id) {
            $demande = LaboDemande::findOrFail($id);

            if ($demande->status !== 'in_progress') {
                abort(422, 'Only requests in progress (results entered) can be validated.');
            }

            // Mark all associated results as validated (etat = 3)
            DB::table('labo_result')
                ->where('labo_demande_id', $id)
                ->update(['etat' => 3]);

            $demande->update([
                'status' => 'completed',
            ]);

            return $demande->fresh();
        });
    }

    public function saveResults(int $demandeId, array $results): void
    {
        DB::transaction(function () use ($demandeId, $results) {
            foreach ($results as $resData) {
                DB::table('labo_result')->updateOrInsert(
                    [
                        'labo_demande_id' => $demandeId,
                        'id_s_analy' => $resData['sub_analysis_id'],
                    ],
                    [
                        'res' => $resData['numeric_value'] ?? $resData['value'] ?? null,
                        'observ' => $resData['text_value'] ?? $resData['observation'] ?? null,
                        'date_res' => now(),
                        'etat' => 2, // Saisie
                    ]
                );
            }

            DB::table('labo_demande')->where('id', $demandeId)->update([
                'status' => 'in_progress'
            ]);
        });
    }
}
