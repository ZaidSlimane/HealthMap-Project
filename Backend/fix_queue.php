<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;

// Find HADJ ALI Nadia and BELARBI Yacine
$nadia = DB::table('patients')->where('name', 'HADJ ALI')->first();
$yacine = DB::table('patients')->where('name', 'BELARBI')->first();

echo "Nadia: {$nadia->name} {$nadia->first_name} (ID: {$nadia->id})" . PHP_EOL;
echo "Yacine: {$yacine->name} {$yacine->first_name} (ID: {$yacine->id})" . PHP_EOL;

// Reset their waiting_list entries back to 'waiting' so they appear in the queue
$updated1 = DB::table('waiting_lists')
    ->where('patient_id', $nadia->id)
    ->where('status', 'completed')
    ->update(['status' => 'waiting', 'called_at' => null, 'consultation_at' => null]);

$updated2 = DB::table('waiting_lists')
    ->where('patient_id', $yacine->id)
    ->where('status', 'completed')
    ->update(['status' => 'waiting', 'called_at' => null, 'consultation_at' => null]);

echo "Reset Nadia waiting_list entries: $updated1" . PHP_EOL;
echo "Reset Yacine waiting_list entries: $updated2" . PHP_EOL;

// Delete their completed consultations (they'll get new ones when called)
$del1 = DB::table('consultations')
    ->where('patient_id', $nadia->id)
    ->where('status', 'completed')
    ->delete();

$del2 = DB::table('consultations')
    ->where('patient_id', $yacine->id)
    ->where('status', 'completed')
    ->delete();

echo "Deleted Nadia completed consultations: $del1" . PHP_EOL;
echo "Deleted Yacine completed consultations: $del2" . PHP_EOL;

// Verify
$queue = DB::table('waiting_lists')
    ->whereIn('status', ['waiting', 'called', 'rappele'])
    ->join('patients', 'patients.id', '=', 'waiting_lists.patient_id')
    ->select('waiting_lists.id', 'patients.name', 'patients.first_name', 'waiting_lists.status', 'waiting_lists.priority')
    ->get();

echo PHP_EOL . "Current queue:" . PHP_EOL;
foreach ($queue as $q) {
    echo "  #{$q->id}: {$q->name} {$q->first_name} — {$q->status} ({$q->priority})" . PHP_EOL;
}
