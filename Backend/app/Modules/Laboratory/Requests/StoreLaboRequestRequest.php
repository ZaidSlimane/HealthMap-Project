<?php

namespace App\Modules\Laboratory\Requests;

use Illuminate\Foundation\Http\FormRequest;

class StoreLaboRequestRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'consultation_id' => ['nullable', 'integer', 'exists:consultations,id', 'required_without:admission_id'],
            'admission_id' => ['nullable', 'integer', 'exists:admissions,id', 'required_without:consultation_id'],
            'patient' => ['nullable', 'array'],
            'patient.name' => ['nullable', 'string', 'max:120'],
            'patient.first_name' => ['nullable', 'string', 'max:120'],
            'patient.name_ar' => ['nullable', 'string', 'max:120'],
            'patient.first_name_ar' => ['nullable', 'string', 'max:120'],
            'patient.gender' => ['nullable', 'in:M,F'],
            'patient.date_of_birth' => ['nullable', 'date'],
            'patient.birth_place_id' => ['nullable', 'integer', 'exists:municipalities,id'],
            'patient.nin' => ['nullable', 'string', 'max:32'],
            'patient.ins' => ['nullable', 'string', 'max:64'],
            'patient.marital_status_id' => ['nullable', 'integer', 'exists:marital_statuses,id'],
            'items' => ['required', 'array', 'min:1'],
            'items.*.item_type' => ['required', 'in:panel,analysis'],
            'items.*.item_id' => ['required', 'integer'],
            'urgency' => ['sometimes', 'in:normale,urgente'],
            'notes' => ['nullable', 'string', 'max:500'],
        ];
    }

    public function withValidator($validator): void
    {
        $validator->after(function ($validator) {
            if ($this->filled('consultation_id') && $this->filled('admission_id')) {
                $validator->errors()->add('context', 'Cannot set both consultation_id and admission_id. Use one or the other.');
            }

            if (!$this->filled('consultation_id') && !$this->filled('admission_id') && !$this->filled('patient')) {
                $validator->errors()->add('patient', 'Patient data is required for external laboratory requests.');
            }
        });
    }
}
