import { CommonModule } from '@angular/common';
import { Component, ChangeDetectionStrategy, OnInit, inject, signal } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { PageHeaderComponent } from '../../../shared/ui/page-header/page-header.component';
import { SpinnerComponent } from '../../../shared/ui/spinner/spinner.component';
import { LaboService } from '../services/labo.service';

interface SubAnalysisEntry {
  index: number;
  sub_analysis_id: number;
  name: string;
  unit: string;
  ref_min: number | null;
  ref_max: number | null;
  numeric_value: string | number | null;
  observation: string;
}

interface AnalysisGroup {
  name: string;
  sub_analyses: SubAnalysisEntry[];
}

@Component({
  selector: 'app-labo-request-detail',
  standalone: true,
  imports: [CommonModule, FormsModule, PageHeaderComponent, SpinnerComponent],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <hm-page-header title="Résultat biologique" subtitle="Saisie des résultats" icon="science">
      <button class="btn-back" type="button" (click)="goBack()">
        <span class="material-icons">folder_open</span>
        Revenir à la liste
      </button>
    </hm-page-header>

    @if (loading()) {
      <hm-spinner label="Chargement de la demande..." />
    } @else if (errorMessage()) {
      <div class="error-banner">
        <span class="material-icons">error</span>
        {{ errorMessage() }}
      </div>
    } @else {
      <div class="page-shell">
        <div class="patient-banner">
          <div>
            <div class="patient-line"><strong>Nom Prenom :</strong> {{ patientDisplayName() }}</div>
            <div class="patient-line"><strong>Date de naissance :</strong> {{ patientBirthDate() }}</div>
          </div>
        </div>

        <div class="table-card">
          <table class="results-table">
            <thead>
              <tr>
                <th>No</th>
                <th>Sous Analyse</th>
                <th>Resultat</th>
                <th>Valeurs normal</th>
                <th>Observation</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              @if (analysisGroups().length === 0) {
                <tr>
                  <td colspan="6" class="empty-row">
                    Aucune analyse à afficher pour cette demande.
                  </td>
                </tr>
              } @else {
              @for (group of analysisGroups(); track group.name) {
                <tr class="group-row">
                  <td colspan="6">{{ group.name }}</td>
                </tr>
                @for (sub of group.sub_analyses; track sub.sub_analysis_id) {
                  <tr>
                    <td class="cell-center">{{ sub.index }}</td>
                    <td>{{ sub.name }}</td>
                    <td>
                      <div class="result-input-group">
                        <input
                          type="text"
                          class="result-input"
                          [(ngModel)]="sub.numeric_value" />
                        <span class="unit-label">{{ sub.unit || '' }}</span>
                      </div>
                    </td>
                    <td>
                      <input class="normal-input" [value]="getRefPlaceholder(sub)" readonly />
                    </td>
                    <td>
                      <input
                        type="text"
                        class="observation-input"
                        [(ngModel)]="sub.observation" />
                    </td>
                    <td class="cell-center">
                      <button type="button" class="delete-btn" (click)="clearRow(sub)">
                        <span class="material-icons">delete</span>
                      </button>
                    </td>
                  </tr>
                }
              }
              }
            </tbody>
          </table>
        </div>

        @if (submitError()) {
          <div class="error-banner">
            <span class="material-icons">error</span>
            {{ submitError() }}
          </div>
        }

        <div class="form-footer">
          <button class="btn-back-secondary" type="button" (click)="goBack()">Retour</button>
          <button class="btn-submit" type="button" [disabled]="submitting()" (click)="onSubmit()">
            @if (submitting()) {
              <hm-spinner [size]="16" [inline]="true" />
            }
            <span class="material-icons">save</span>
            Enregistrer
          </button>
        </div>
      </div>
    }
  `,
  styles: [`
    .btn-back {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 8px 16px;
      border-radius: 6px;
      border: 1px solid #e2e8f0;
      background: #fff;
      color: #0f172a;
      font-size: 13px;
      font-weight: 500;
      cursor: pointer;
    }

    .page-shell {
      display: flex;
      flex-direction: column;
      gap: 14px;
    }

    .patient-banner {
      background: #fff;
      border: 1px solid #e2e8f0;
      border-radius: 10px;
      padding: 14px 16px;
    }

    .patient-line {
      font-size: 14px;
      color: #0f172a;
      margin: 2px 0;
    }

    .table-card {
      border: 1px solid #d8e3ea;
      overflow: auto;
      background: #fff;
    }

    .results-table {
      width: 100%;
      min-width: 980px;
      border-collapse: collapse;
    }

    .results-table th {
      background: #1298cd;
      color: #fff;
      padding: 12px 10px;
      text-align: left;
      font-size: 13px;
      border-right: 1px solid rgba(255,255,255,0.35);
    }

    .results-table td {
      padding: 10px;
      border-bottom: 1px solid #e5edf3;
      vertical-align: middle;
    }

    .group-row td {
      background: #1aace2;
      color: #fff;
      font-weight: 700;
      text-align: center;
      text-transform: uppercase;
      border-bottom: none;
    }

    .empty-row {
      text-align: center;
      padding: 22px 12px;
      color: #64748b;
      background: #fff;
    }

    .cell-center { text-align: center; }

    .result-input-group {
      display: flex;
      align-items: stretch;
      max-width: 220px;
    }

    .result-input {
      flex: 1;
      min-width: 90px;
      padding: 8px 10px;
      border: 1px solid #d1e6d6;
      border-right: none;
      background: #15995f;
      color: #fff;
      font-weight: 700;
      outline: none;
    }

    .unit-label {
      display: inline-flex;
      align-items: center;
      padding: 0 10px;
      border: 1px solid #d1d5db;
      background: #fff;
      color: #475569;
      font-size: 13px;
    }

    .normal-input,
    .observation-input {
      width: 100%;
      padding: 8px 10px;
      border: 1px solid #e2e8f0;
      font-size: 13px;
      color: #334155;
      background: #fff;
    }

    .normal-input {
      background: #fafafa;
    }

    .delete-btn {
      width: 34px;
      height: 34px;
      border: none;
      border-radius: 4px;
      background: #ff6b3d;
      color: #fff;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    .error-banner {
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 12px 16px;
      border-radius: 10px;
      background: #fef2f2;
      border: 1px solid #fecaca;
      color: #dc2626;
    }

    .form-footer {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .btn-back-secondary {
      padding: 10px 18px;
      border: 1px solid #d1d5db;
      background: #fff;
      color: #334155;
      border-radius: 6px;
      cursor: pointer;
    }

    .btn-submit {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 10px 18px;
      border: none;
      border-radius: 6px;
      background: #16a34a;
      color: #fff;
      font-weight: 600;
      cursor: pointer;
    }

    .btn-submit:disabled {
      opacity: 0.6;
      cursor: not-allowed;
    }
  `]
})
export class LaboRequestDetailComponent implements OnInit {
  private readonly route = inject(ActivatedRoute);
  private readonly router = inject(Router);
  private readonly laboService = inject(LaboService);

  readonly request = signal<any>(null);
  readonly analysisGroups = signal<AnalysisGroup[]>([]);
  readonly catalog = signal<any[]>([]);
  readonly loading = signal(true);
  readonly errorMessage = signal('');
  readonly submitError = signal('');
  readonly submitting = signal(false);

  ngOnInit(): void {
    this.laboService.getCatalog().subscribe({
      next: (catalog) => {
        this.catalog.set(Array.isArray(catalog) ? catalog : []);
        if (this.request()) {
          this.buildAnalysisGroups(this.request());
        }
      },
      error: () => this.catalog.set([])
    });
    const idParam = this.route.snapshot.paramMap.get('id') ?? this.route.snapshot.paramMap.get('admissionId');
    this.loadRequest(Number(idParam));
  }

  goBack(): void {
    this.router.navigate(['/laboratory']);
  }

  patientDisplayName(): string {
    const p = this.request()?.patient;
    if (!p) return '—';
    return [p.nom ?? p.name, p.prenom ?? p.first_name].filter(Boolean).join(' ') || '—';
  }

  patientBirthDate(): string {
    const dob = this.request()?.patient?.date_of_birth;
    return dob ? new Date(dob).toLocaleString('fr-FR') : '—';
  }

  getRefPlaceholder(sub: SubAnalysisEntry): string {
    if (sub.ref_min !== null && sub.ref_max !== null) {
      return `${sub.ref_min} - ${sub.ref_max}`;
    }
    return 'Valeur';
  }

  clearRow(sub: SubAnalysisEntry): void {
    sub.numeric_value = null;
    sub.observation = '';
  }

  onSubmit(): void {
    const results = this.analysisGroups().flatMap(group =>
      group.sub_analyses.map(sub => ({
        sub_analysis_name: sub.name,
        numeric_value: sub.numeric_value !== null && sub.numeric_value !== '' ? Number(sub.numeric_value) : null,
        text_value: sub.observation || null,
        unit: sub.unit || null,
        reference_range: this.getRefPlaceholder(sub),
        labo_demande_item_id: sub.sub_analysis_id,
      }))
    );

    this.submitError.set('');
    this.submitting.set(true);

    this.laboService.enterResults(this.request()?.id, results).subscribe({
      next: () => {
        this.submitting.set(false);
        this.router.navigate(['/laboratory']);
      },
      error: (err) => {
        this.submitting.set(false);
        this.submitError.set(err.error?.message || 'Erreur lors de la soumission des résultats.');
      }
    });
  }

  private loadRequest(id: number): void {
    this.loading.set(true);
    this.laboService.getRequestDetail(id).subscribe({
      next: (response: any) => {
        const data = response.data || response;
        this.request.set(data);
        this.buildAnalysisGroups(data);
        this.loading.set(false);
      },
      error: () => {
        this.errorMessage.set('Erreur lors du chargement de la demande.');
        this.loading.set(false);
      }
    });
  }

  private buildAnalysisGroups(data: any): void {
    if (!data) {
      this.analysisGroups.set([]);
      return;
    }

    const groups: AnalysisGroup[] = [];
    let rowIndex = 1;
    const catalog = this.catalog();

    for (const item of (data?.items ?? [])) {
      const analysis = item.analysis || this.resolveCatalogEntry(item, catalog);
      const groupName = analysis?.name || analysis?.designation || analysis?.libel_analyse || 'Analyse';
      const subAnalysesRaw = analysis?.analyses?.length ? analysis.analyses : [analysis ?? item];

      const sub_analyses = subAnalysesRaw.map((sa: any, idx: number) => ({
        index: rowIndex + idx,
        sub_analysis_id: sa.id ?? sa.sub_analysis_id ?? analysis?.id ?? item.id,
        name: sa.name || sa.designation || sa.libel_analyse || groupName,
        unit: sa.unit || sa.unite || '',
        ref_min: sa.ref_min ?? sa.valeur_min ?? null,
        ref_max: sa.ref_max ?? sa.valeur_max ?? null,
        numeric_value: null,
        observation: '',
      }));

      rowIndex += sub_analyses.length;
      groups.push({ name: groupName, sub_analyses });
    }

    this.analysisGroups.set(groups);
  }

  private resolveCatalogEntry(item: any, catalog: any[]): any | null {
    if (!catalog.length) return item;
    if (item.item_type === 'panel') {
      return catalog.find(c => c.type === 'panel' && Number(c.id) === Number(item.item_id)) ?? null;
    }
    return catalog.find(c => c.type === 'analysis' && Number(c.id) === Number(item.item_id)) ?? null;
  }
}
