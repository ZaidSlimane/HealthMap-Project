<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$tables = ['labo_groupe','labo_tube','labo_reactif','labo_bilan','labo_test','labo_bilan_analyse','labo_result'];
foreach ($tables as $t) {
    $exists = \Illuminate\Support\Facades\Schema::hasTable($t) ? 'EXISTS' : 'MISSING';
    echo "$t: $exists" . PHP_EOL;
    if ($exists === 'EXISTS') {
        echo "  columns: " . implode(', ', \Illuminate\Support\Facades\Schema::getColumnListing($t)) . PHP_EOL;
    }
}
