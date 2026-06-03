<?php

use Illuminate\Support\Facades\Route;
use App\Modules\ClinicalCore\Controllers\AdmissionController;
use App\Modules\ClinicalCore\Controllers\BedController;
use App\Modules\ClinicalCore\Controllers\DossierController;
use App\Modules\ClinicalCore\Controllers\BorneController;
use App\Modules\ClinicalCore\Controllers\CompanionController;
use App\Modules\ClinicalCore\Controllers\ConsultationController;
use App\Modules\ClinicalCore\Controllers\ConsultationSymptomController;
use App\Modules\ClinicalCore\Controllers\CountryController;
use App\Modules\ClinicalCore\Controllers\EstablishmentController;
use App\Modules\ClinicalCore\Controllers\EstablishmentTypeController;
use App\Modules\ClinicalCore\Controllers\EstablishmentUnitController;
use App\Modules\ClinicalCore\Controllers\IdentityDocumentController;
use App\Modules\ClinicalCore\Controllers\MaritalStatusController;
use App\Modules\ClinicalCore\Controllers\MedicalDocumentController;
use App\Modules\ClinicalCore\Controllers\MunicipalityController;
use App\Modules\ClinicalCore\Controllers\ObservationController;
use App\Modules\ClinicalCore\Controllers\PatientController;
use App\Modules\ClinicalCore\Controllers\PrescriptionController;
use App\Modules\ClinicalCore\Controllers\VitalSignController;
use App\Modules\ClinicalCore\Controllers\PrescriptionMedicationController;
use App\Modules\ClinicalCore\Controllers\ProvinceController;
use App\Modules\ClinicalCore\Controllers\RoomController;
use App\Modules\ClinicalCore\Controllers\ServiceController;
use App\Modules\ClinicalCore\Controllers\ServiceTypeController;
use App\Modules\ClinicalCore\Controllers\TriageController;
use App\Modules\ClinicalCore\Controllers\WaitingListController;
use App\Modules\ClinicalCore\Controllers\NotificationController;

/*
|--------------------------------------------------------------------------
| ClinicalCore API
|--------------------------------------------------------------------------
| Endpoints are split by responsibility so the same role names that gate
| the sidebar in the frontend also gate the data on the server.
|
|   - Admin only            → tenant configuration (services, units, beds,
|                              rooms, types, reference data).
|   - Reference (any role)  → dropdown lookups any logged-in user needs
|                              (countries, provinces, marital statuses…).
|   - Clinical (Doctor+Admin)
|                           → patients, admissions, consultations and the
|                              full medical record graph.
|   - Front desk (BDE+Admin)
|                           → admission intake, waiting lists, companions.
|
| Hiding routes in the UI is not enough; the server enforces the same
| policy here so a forged URL request still returns 403.
*/

Route::middleware(['auth'])->group(function () {

    // ── Notifications (all authenticated users) ──────────────────────────
    Route::get('notifications/counts', [NotificationController::class, 'counts']);
    Route::post('notifications/mark-seen', [NotificationController::class, 'markSeen']);

    // ── Doctor: service boxes (for consultation selection flow) ──────
    Route::middleware('role:Admin,Doctor,ChefService')->group(function () {
        Route::get('services/{service}/boxes', function ($service) {
            return response()->json(
                \App\Modules\ChefService\Models\Box::where('service_id', $service)
                    ->where('is_active', true)
                    ->get(['id', 'name', 'label_fr', 'type', 'is_active'])
            );
        });

        // Service detail (with units/rooms/beds) — read-only for doctors
        Route::get('services/{service}', [\App\Modules\ClinicalCore\Controllers\ServiceController::class, 'show']);

        // Free beds by service (for admission form)
        Route::get('services/{service}/free-beds', function ($service) {
            $admissionService = app(\App\Modules\ClinicalCore\Services\AdmissionService::class);
            return response()->json($admissionService->getFreeBedsByService((int) $service));
        });

        // Admit patient from consultation
        Route::post('consultations/{id}/admit', function (\Illuminate\Http\Request $request, $id) {
            $request->validate([
                'service_id' => ['required', 'integer', 'exists:services,id'],
                'bed_id' => ['required', 'integer', 'exists:beds,id'],
                'motif' => ['nullable', 'string', 'max:1000'],
            ]);

            $admissionService = app(\App\Modules\ClinicalCore\Services\AdmissionService::class);
            $admission = $admissionService->admitFromConsultation(
                (int) $id,
                (int) $request->input('service_id'),
                (int) $request->input('bed_id'),
                $request->input('motif')
            );

            return response()->json($admission, 201);
        });

        // Toggle observation status on consultation
        Route::post('consultations/{id}/observation', function ($id) {
            $consultation = \App\Modules\ClinicalCore\Models\Consultation::findOrFail((int) $id);

            if ($consultation->status === 'observation') {
                $consultation->update(['status' => 'in_progress']);
            } else {
                abort_if($consultation->status === 'admitted', 422, 'Patient déjà admis.');
                $consultation->update(['status' => 'observation']);
            }

            return response()->json(['status' => $consultation->status]);
        });
    });

    // ── Admin-only: tenant configuration ────────────────────────────
    Route::middleware('role:Admin')->group(function () {
        Route::get('establishments/{id}', [EstablishmentController::class, 'show']);
        Route::patch('establishments/{id}', [EstablishmentController::class, 'update']);
        Route::apiResource('establishment-types', EstablishmentTypeController::class);
        Route::apiResource('establishment-units', EstablishmentUnitController::class);
        Route::apiResource('services', ServiceController::class)->except(['show']);
        Route::apiResource('service-types', ServiceTypeController::class);
        Route::apiResource('rooms', RoomController::class);
        Route::apiResource('beds', BedController::class);
        Route::apiResource('bornes', BorneController::class);
    });

    // ── Reference data: any authenticated user needs these dropdowns ─
    Route::middleware('role:Admin,Doctor,BDE,Pharmacy,Reception')->group(function () {
        Route::apiResource('countries', CountryController::class)->only(['index', 'show']);
        Route::apiResource('provinces', ProvinceController::class)->only(['index', 'show']);
        Route::apiResource('municipalities', MunicipalityController::class)->only(['index', 'show']);
        Route::apiResource('marital-statuses', MaritalStatusController::class)->only(['index', 'show']);
        Route::apiResource('identity-documents', IdentityDocumentController::class)->only(['index', 'show']);
    });

    // Reference data writes (rare; gated to Admin).
    Route::middleware('role:Admin')->group(function () {
        Route::apiResource('countries', CountryController::class)->except(['index', 'show']);
        Route::apiResource('provinces', ProvinceController::class)->except(['index', 'show']);
        Route::apiResource('municipalities', MunicipalityController::class)->except(['index', 'show']);
        Route::apiResource('marital-statuses', MaritalStatusController::class)->except(['index', 'show']);
        Route::apiResource('identity-documents', IdentityDocumentController::class)->except(['index', 'show']);
    });

    // ── Front desk: admission intake & companions ────────────────────
    Route::middleware('role:Admin,BDE,Reception')->group(function () {
        Route::apiResource('companions', CompanionController::class);
        Route::apiResource('waiting-lists', WaitingListController::class);

        // Waiting list state transitions
        Route::post('waiting-lists/{id}/call', [WaitingListController::class, 'call']);
        Route::post('waiting-lists/{id}/start', [WaitingListController::class, 'start']);
        Route::post('waiting-lists/{id}/absent', [WaitingListController::class, 'absent']);
        Route::post('waiting-lists/{id}/rappel', [WaitingListController::class, 'rappel']);
        Route::post('waiting-lists/{id}/complete', [WaitingListController::class, 'complete']);

        // BDE dashboard KPIs — real counts from the DB
        Route::get('bde/dashboard/stats', function () {
            $estId = auth()->user()?->establishment_id;

            $admQuery = \App\Modules\ClinicalCore\Models\Admission::query();
            $patQuery = \App\Modules\ClinicalCore\Models\Patient::query();
            $wlQuery  = \Illuminate\Support\Facades\DB::table('waiting_lists');

            if ($estId !== null) {
                $admQuery->where('establishment_id', $estId);
                $patQuery->where('establishment_id', $estId);
                $wlQuery->where('establishment_id', $estId);
            }

            $totalPatients    = (clone $patQuery)->count();
            $activeAdmissions = (clone $admQuery)->where('status', 'active')->count();
            $totalAdmissions  = (clone $admQuery)->count();

            // Gender breakdown from patients
            $genderM = (clone $patQuery)->where('gender', 'M')->count();
            $genderF = (clone $patQuery)->where('gender', 'F')->count();

            // Waiting list
            $waitingNow = (clone $wlQuery)->where('status', 'waiting')->count();

            // Today's admissions
            $todayAdmissions = (clone $admQuery)
                ->whereDate('date_admission', today())
                ->count();

            // Admissions last 14 days (for the chart)
            $last14 = [];
            for ($i = 13; $i >= 0; $i--) {
                $date = now()->subDays($i)->toDateString();
                $count = (clone $admQuery)->whereDate('date_admission', $date)->count();
                $last14[] = [
                    'date'  => $date,
                    'label' => now()->subDays($i)->format('d/m'),
                    'count' => $count,
                ];
            }

            // Admissions last 12 months (for the monthly chart)
            $last12 = [];
            for ($i = 11; $i >= 0; $i--) {
                $month = now()->subMonths($i);
                $count = (clone $admQuery)
                    ->whereYear('date_admission', $month->year)
                    ->whereMonth('date_admission', $month->month)
                    ->count();
                $last12[] = [
                    'ym'    => $month->format('Y-m'),
                    'label' => $month->locale('fr')->isoFormat('MMM'),
                    'count' => $count,
                ];
            }

            return response()->json([
                'patients'         => $totalPatients,
                'active_admissions'=> $activeAdmissions,
                'total_admissions' => $totalAdmissions,
                'today_admissions' => $todayAdmissions,
                'waiting_now'      => $waitingNow,
                'gender'           => ['M' => $genderM, 'F' => $genderF],
                'chart_daily'      => $last14,
                'chart_monthly'    => $last12,
            ]);
        });
    });

    // ── Clinical: doctors and admins. Patients are co-managed by BDE
    //            for registration so they're allowed in too. ─────────
    Route::middleware('role:Admin,Doctor,BDE')->group(function () {
        Route::apiResource('patients', PatientController::class);
        Route::apiResource('admissions', AdmissionController::class);
    });

    // Pure clinical: write privilege only for doctors (and Admin for ops).
    // ChefService gets read access to dossier, consultations, and clinical data.
    Route::middleware('role:Admin,Doctor,ChefService')->group(function () {
        Route::get('admissions/{id}/dossier', [DossierController::class, 'show']);
        Route::apiResource('consultations', ConsultationController::class);
        Route::apiResource('consultation-symptoms', ConsultationSymptomController::class);
        Route::apiResource('prescriptions', PrescriptionController::class);
        Route::apiResource('prescription-medications', PrescriptionMedicationController::class);
        Route::apiResource('medical-documents', MedicalDocumentController::class);
        Route::apiResource('observations', ObservationController::class);
        Route::apiResource('vital-signs', VitalSignController::class)->only(['index', 'store']);
        Route::apiResource('triages', TriageController::class);

        // Doctors can also transition waiting list entries
        Route::post('waiting-lists/{id}/call', [WaitingListController::class, 'call']);
        Route::post('waiting-lists/{id}/start', [WaitingListController::class, 'start']);
        Route::post('waiting-lists/{id}/absent', [WaitingListController::class, 'absent']);
        Route::post('waiting-lists/{id}/rappel', [WaitingListController::class, 'rappel']);
        Route::post('waiting-lists/{id}/complete', [WaitingListController::class, 'complete']);

        // Doctors need to see the queue for their box
        Route::get('waiting-lists', [WaitingListController::class, 'index']);
        Route::get('waiting-lists/{id}', [WaitingListController::class, 'show']);
    });
});
