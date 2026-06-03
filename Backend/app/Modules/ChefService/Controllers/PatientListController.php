<?php

namespace App\Modules\ChefService\Controllers;

use App\Http\Controllers\Controller;
use App\Modules\ChefService\Traits\ServiceScopeTrait;
use App\Modules\ClinicalCore\Models\Admission;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PatientListController extends Controller
{
    use ServiceScopeTrait;

    public function index(Request $request): JsonResponse
    {
        $serviceId = $this->chefServiceId();

        $admissions = Admission::where('service_id', $serviceId)
            ->where('status', 'active')
            ->with(['patient:id,name,first_name,date_of_birth,gender', 'bed:id,bed_number'])
            ->orderBy('date_admission', 'desc')
            ->get()
            ->map(function ($admission) {
                $patient = $admission->patient;
                $bed = $admission->bed;
                $dms = $admission->date_admission 
                    ? round(abs(now()->floatDiffInDays($admission->date_admission)), 1)
                    : 0;

                return [
                    'id' => $admission->id,
                    'patient_id' => $admission->patient_id,
                    'patient_name' => $patient ? "{$patient->name} {$patient->first_name}" : '—',
                    'age' => $patient && $patient->date_of_birth 
                        ? \Carbon\Carbon::parse($patient->date_of_birth)->age 
                        : null,
                    'gender' => $patient->gender ?? '—',
                    'bed_number' => $bed->bed_number ?? '—',
                    'date_admission' => $admission->date_admission?->format('d/m/Y'),
                    'dms' => $dms,
                    'motif' => $admission->motif_admission ?? '—',
                    'status' => $admission->status,
                ];
            });

        return response()->json($admissions);
    }
}
