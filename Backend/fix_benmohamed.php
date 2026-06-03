<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;

// Find BENMOHAMED Karim's patient_id
$patient = DB::table('patients')->where('name', 'BENMOHAMED')->first();
echo "Patient: {$patient->name} {$patient->first_name} (ID: {$patient->id})" . PHP_EOL;

// Show all consultations for this patient
$consultations = DB::table('consultations')->where('patient_id', $patient->id)->get(['id', 'status']);
echo "Consultations: " . json_encode($consultations) . PHP_EOL;

// Delete the in_progress one
$deleted = DB::table('consultations')
    ->where('patient_id', $patient->id)
    ->where('status', 'in_progress')
    ->delete();
echo "Deleted in_progress: $deleted" . PHP_EOL;

// Complete the waiting list entry
$updated = DB::table('waiting_lists')
    ->where('patient_id', $patient->id)
    ->where('status', 'en_consultation')
    ->update(['status' => 'completed']);
echo "Completed waiting_list entries: $updated" . PHP_EOL;

// Verify remaining
$remaining = DB::table('consultations')->where('patient_id', $patient->id)->get(['id', 'status']);
echo "Remaining consultations: " . json_encode($remaining) . PHP_EOL;
