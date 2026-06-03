<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$controller = new \App\Modules\Laboratory\Controllers\LaboCatalogController();
$response = $controller->index(new \Illuminate\Http\Request());
$data = json_decode($response->getContent(), true);

echo "Total catalog items: " . count($data) . PHP_EOL;

$panels = array_filter($data, fn($i) => $i['type'] === 'panel');
$analyses = array_filter($data, fn($i) => $i['type'] === 'analysis');

echo "Panels (bilans): " . count($panels) . PHP_EOL;
echo "Individual analyses: " . count($analyses) . PHP_EOL;

echo PHP_EOL . "First 3 panels:" . PHP_EOL;
foreach (array_slice($panels, 0, 3) as $p) {
    echo "  - {$p['name']} (contains " . count($p['analyses'] ?? []) . " tests)" . PHP_EOL;
}

echo PHP_EOL . "First 5 analyses:" . PHP_EOL;
foreach (array_slice(array_values($analyses), 0, 5) as $a) {
    echo "  - {$a['name']} [{$a['code']}] ({$a['groupe']})" . PHP_EOL;
}
