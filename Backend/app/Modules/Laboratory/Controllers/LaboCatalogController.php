<?php

namespace App\Modules\Laboratory\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class LaboCatalogController extends Controller
{
    /**
     * List laboratory catalog: bilans (bundles) and individual analyses.
     *
     * Returns a flat list where:
     * - Bilans have type='panel' and include their expanded analyses
     * - Individual analyses have type='analysis'
     *
     * The doctor sees both in the modal and can select either.
     */
    public function index(Request $request): JsonResponse
    {
        // 1. Get all active bundles with their analyses
        $bilans = DB::table('labo_billon')
            ->where('is_active', 1)
            ->orderBy('label')
            ->get()
            ->map(function ($bilan) {
                // Get the analyses in this bundle via the junction table
                $analyses = DB::table('labo_bilan_analyse')
                    ->join('labo_test', 'labo_test.id_analyse', '=', 'labo_bilan_analyse.analyse_id')
                    ->where('labo_bilan_analyse.bilan_id', $bilan->id)
                    ->where('labo_test.active', 1)
                    ->orderBy('labo_billon_analyse.order_aff')
                    ->select(
                        'labo_test.id_analyse as id',
                        'labo_test.libel_analyse as name',
                        'labo_test.libel_pseudo as code'
                    )
                    ->get();

                return [
                    'id' => $bilan->id,
                    'name' => $bilan->label,
                    'type' => 'panel',
                    'analyses' => $analyses,
                ];
            });

        // 2. Get all active individual analyses
        $analyses = DB::table('labo_test')
            ->leftJoin('labo_groupe', 'labo_groupe.id_groupe', '=', 'labo_test.id_groupe')
            ->where('labo_test.active', 1)
            ->orderBy('labo_test.libel_analyse')
            ->select(
                'labo_test.id_analyse as id',
                'labo_test.libel_analyse as name',
                'labo_test.libel_pseudo as code',
                'labo_groupe.libel_groupe as groupe'
            )
            ->get()
            ->map(fn($a) => [
                'id' => $a->id,
                'name' => $a->name,
                'code' => $a->code,
                'type' => 'analysis',
                'groupe' => $a->groupe,
            ]);

        // 3. Return bilans first, then individual analyses
        $catalog = $bilans->merge($analyses);

        return response()->json($catalog->values());
    }
}
