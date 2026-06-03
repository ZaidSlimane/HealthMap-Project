<?php

namespace App\Modules\Laboratory\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use App\Modules\Auth\Models\User;
use App\Modules\ClinicalCore\Models\Admission;

class LaboResult extends Model
{
    protected $table = 'labo_result';

    protected $fillable = [
        'labo_demande_id',
        'labo_demande_item_id',
        'analyse_id',
        'admission_id',
        'sub_analysis_name',
        'numeric_value', // Alias for 'res' (backward compat)
        'res',
        'text_value',    // Alias for 'observ' (backward compat)
        'observ',
        'unit',          // Alias for 'unite' (backward compat)
        'unite',
        'reference_range',
        'date_res',
        'etat',
        'performed_by',
        'per_recep',
    ];

    protected function casts(): array
    {
        return [
            'numeric_value' => 'decimal:4',
            'res' => 'decimal:4',
            'date_res' => 'datetime',
            'etat' => 'integer',
        ];
    }

    public function demande(): BelongsTo
    {
        return $this->belongsTo(LaboDemande::class, 'labo_demande_id');
    }

    public function item(): BelongsTo
    {
        return $this->belongsTo(LaboDemandeItem::class, 'labo_demande_item_id');
    }

    public function admission(): BelongsTo
    {
        return $this->belongsTo(Admission::class, 'admission_id');
    }

    public function performedBy(): BelongsTo
    {
        return $this->belongsTo(User::class, 'performed_by');
    }

    public function receivedBy(): BelongsTo
    {
        return $this->belongsTo(User::class, 'per_recep');
    }

    /**
     * Get the numeric result value (uses 'res' column if available, falls back to 'numeric_value')
     */
    public function getNumericValueAttribute(): ?string
    {
        return $this->attributes['res'] ?? $this->attributes['numeric_value'] ?? null;
    }

    /**
     * Get the text observation value (uses 'observ' if available, falls back to 'text_value')
     */
    public function getObservationAttribute(): ?string
    {
        return $this->attributes['observ'] ?? $this->attributes['text_value'] ?? null;
    }

    /**
     * Get the unit value (uses 'unite' if available, falls back to 'unit')
     */
    public function getUnitAttribute(): ?string
    {
        return $this->attributes['unite'] ?? $this->attributes['unit'] ?? null;
    }
}
