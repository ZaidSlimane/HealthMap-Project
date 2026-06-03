<?php

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;

echo "=== Fixing consultation data ===" . PHP_EOL;

// 1. Find all waiting_list entries with status 'en_consultation'
$enConsultation = DB::table('waiting_lists')
    ->where('status', 'en_consultation')
    ->get();

echo "Found " . $enConsultation->count() . " entries with status 'en_consultation'" . PHP_EOL;

// 2. Find all consultations with status 'in_progress'
$inProgress = DB::table('consultations')
    ->where('status', 'in_progress')
    ->get();

echo "Found " . $inProgress->count() . " consultations with status 'in_progress'" . PHP_EOL;

// 3. Keep only the FIRST one as in_progress, complete all others
$kept = false;
foreach ($inProgress as $consultation) {
    if (!$kept) {
        // Keep this one as the active consultation
        $kept = true;
        echo "KEEPING consultation #{$consultation->id} (patient_id: {$consultation->patient_id}) as in_progress" . PHP_EOL;
        continue;
    }

    // Complete this consultation
    DB::table('consultations')
        ->where('id', $consultation->id)
        ->update([
            'status' => 'completed',
            'completed_at' => now(),
        ]);
    echo "COMPLETED consultation #{$consultation->id} (patient_id: {$consultation->patient_id})" . PHP_EOL;

    // Also complete the linked waiting_list entry
    if ($consultation->waiting_list_id) {
        DB::table('waiting_lists')
            ->where('id', $consultation->waiting_list_id)
            ->update(['status' => 'completed']);
        echo "  → Completed waiting_list #{$consultation->waiting_list_id}" . PHP_EOL;
    }
}

// 4. Also fix any waiting_list entries that are 'en_consultation' but have no matching in_progress consultation
$stillEnConsultation = DB::table('waiting_lists')
    ->where('status', 'en_consultation')
    ->get();

foreach ($stillEnConsultation as $entry) {
    $hasActiveConsultation = DB::table('consultations')
        ->where('waiting_list_id', $entry->id)
        ->where('status', 'in_progress')
        ->exists();

    if (!$hasActiveConsultation) {
        DB::table('waiting_lists')
            ->where('id', $entry->id)
            ->update(['status' => 'completed']);
        echo "COMPLETED orphan waiting_list #{$entry->id} (no active consultation)" . PHP_EOL;
    }
}

// 5. Show final state
echo PHP_EOL . "=== Final state ===" . PHP_EOL;

$remaining = DB::table('consultations')->where('status', 'in_progress')->get();
echo "Active consultations (in_progress): " . $remaining->count() . PHP_EOL;
foreach ($remaining as $c) {
    $patient = DB::table('patients')->where('id', $c->patient_id)->first();
    $name = $patient ? "{$patient->name} {$patient->first_name}" : "Patient #{$c->patient_id}";
    echo "  → #{$c->id}: {$name} (box_id: {$c->box_id})" . PHP_EOL;
}

$waitingActive = DB::table('waiting_lists')
    ->whereIn('status', ['waiting', 'called', 'en_consultation', 'rappele'])
    ->get();
echo "Active waiting list entries: " . $waitingActive->count() . PHP_EOL;
foreach ($waitingActive as $w) {
    $patient = DB::table('patients')->where('id', $w->patient_id)->first();
    $name = $patient ? "{$patient->name} {$patient->first_name}" : "Patient #{$w->patient_id}";
    echo "  → #{$w->id}: {$name} (status: {$w->status}, box_id: {$w->box_id})" . PHP_EOL;
}

echo PHP_EOL . "✓ Done! Only 1 patient should now be in consultation." . PHP_EOL;
