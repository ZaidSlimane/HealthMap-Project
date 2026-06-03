import { Component, ChangeDetectionStrategy, signal, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterModule, ActivatedRoute } from '@angular/router';
import { LaboService } from './services/labo.service';

interface LabRow {
  id?: number;
  subAnalysis: string;
  result: string;
  unit: string;
  normal: string;
  observation: string;
}

interface LabGroup {
  name: string;
  rows: LabRow[];
}

@Component({
  selector: 'app-labo-saisie',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterModule],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <!-- Success Toast -->
    @if (showSuccess()) {
      <div class="success-toast">
        <span class="material-icons toast-icon">check_circle</span>
        Les résultats ont été enregistrés avec succès!
      </div>
    }

    <!-- Patient Banner -->
    <div class="patient-banner">
      <a routerLink="/labo/results" class="back-link">
        <span class="material-icons">folder</span>
        Revenir à la liste
      </a>
      <div class="patient-info">
        <span><strong>Nom Prénom :</strong> {{ patientInfo().name }}</span>
        <span style="margin-left: 24px;"><strong>Date de naissance :</strong> {{ patientInfo().dob }}</span>
      </div>
    </div>

    <!-- Results Table -->
    <table class="results-table">
      <thead>
        <tr>
          <th>No</th>
          <th>Sous Analyse</th>
          <th>Résultat</th>
          <th>Valeurs normales</th>
          <th>Observation</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        @for (group of groups; track group.name) {
          <tr class="group-header-row">
            <td colspan="6" class="group-header">{{ group.name }}</td>
          </tr>
          @for (row of group.rows; track row.subAnalysis; let i = $index; let last = $last) {
            <tr [class.last-in-group]="last">
              <td>{{ i + 1 }}</td>
              <td>{{ row.subAnalysis }}</td>
              <td>
                <input
                  type="text"
                  class="result-input"
                  [(ngModel)]="row.result"
                />
                <span class="unit-label">{{ row.unit }}</span>
              </td>
              <td>
                <input
                  type="text"
                  class="normal-input"
                  [value]="row.normal"
                  readonly
                />
              </td>
              <td>
                <input
                  type="text"
                  class="observation-input"
                  [(ngModel)]="row.observation"
                />
              </td>
              <td>
                <button class="delete-btn" (click)="deleteRow(group, i)">
                  <span class="material-icons">delete</span>
                </button>
              </td>
            </tr>
          }
        }
      </tbody>
    </table>

    <!-- Form Footer -->
    <div class="form-footer">
      <button class="btn-retour" (click)="goBack()">Retour</button>
      <button class="btn-enregistrer" (click)="save()">Enregistrer</button>
    </div>
  `,
  styles: [`
    :host {
      display: block;
      padding: 24px;
    }

    .success-toast {
      background: #22c55e;
      color: white;
      padding: 12px 20px;
      border-radius: 8px;
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 16px;
      font-weight: 500;
    }

    .toast-icon {
      font-size: 20px;
    }

    .patient-banner {
      background: white;
      border: 1px solid #e2e8f0;
      border-radius: 12px;
      padding: 16px 20px;
      margin-bottom: 24px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .back-link {
      display: flex;
      align-items: center;
      gap: 8px;
      text-decoration: none;
      color: inherit;
      font-weight: 500;
    }

    .back-link .material-icons {
      font-size: 20px;
    }

    .patient-info {
      font-size: 14px;
      color: #334155;
    }

    .results-table {
      width: 100%;
      border-collapse: collapse;
      margin-bottom: 24px;
    }

    .results-table th {
      background: #f8fafc;
      padding: 10px 16px;
      font-size: 12px;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      color: #64748b;
      border-bottom: 1px solid #e2e8f0;
      text-align: left;
    }

    .results-table td {
      padding: 12px 16px;
      border-bottom: 1px solid #e2e8f0;
      vertical-align: middle;
    }

    .results-table tr.last-in-group td {
      border-bottom: none;
    }

    .group-header {
      background: var(--color-primary, #00BCD4);
      color: white;
      text-align: center;
      font-weight: 600;
      font-size: 14px;
      padding: 10px;
    }

    .group-header-row td {
      padding: 0;
    }

    .result-input {
      background: #2ecc71;
      color: white;
      font-weight: bold;
      border: none;
      border-radius: 6px;
      padding: 6px 10px;
      width: 100px;
      outline: none;
    }

    .unit-label {
      margin-left: 8px;
      font-size: 13px;
      color: #64748b;
    }

    .normal-input {
      background: #f1f5f9;
      border: none;
      padding: 6px 10px;
      border-radius: 4px;
      color: #475569;
      width: 160px;
    }

    .observation-input {
      border: 1px solid #e2e8f0;
      padding: 6px 10px;
      border-radius: 4px;
      outline: none;
      width: 140px;
    }

    .observation-input:focus {
      border-color: #94a3b8;
    }

    .delete-btn {
      background: #ef4444;
      color: white;
      border: none;
      border-radius: 6px;
      padding: 6px 8px;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    .delete-btn .material-icons {
      font-size: 18px;
    }

    .delete-btn:hover {
      background: #dc2626;
    }

    .form-footer {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-top: 16px;
    }

    .btn-retour {
      background: transparent;
      border: 1px solid #e2e8f0;
      padding: 10px 28px;
      border-radius: 6px;
      font-weight: 500;
      cursor: pointer;
      color: #334155;
    }

    .btn-retour:hover {
      background: #f8fafc;
    }

    .btn-enregistrer {
      background: var(--color-primary, #00BCD4);
      color: white;
      border: none;
      padding: 10px 28px;
      border-radius: 6px;
      font-weight: 600;
      cursor: pointer;
    }

    .btn-enregistrer:hover {
      opacity: 0.9;
    }
  `]
})
export class LaboSaisieComponent implements OnInit {
  private readonly laboService = inject(LaboService);
  private readonly route = inject(ActivatedRoute);

  showSuccess = signal(false);
  isLoading = signal(false);
  groups = signal<LabGroup[]>([]);
  patientInfo = signal({ name: 'TTT TTT', dob: '2011-10-01' });

  ngOnInit(): void {
    // Get admission ID from route params
    this.route.params.subscribe(params => {
      const admissionId = params['admissionId'] || 1; // Default to 1 for demo
      this.loadSaisieForm(admissionId);
    });
  }

  private loadSaisieForm(admissionId: number): void {
    this.isLoading.set(true);
    this.laboService.getSaisieFormHydrated(admissionId).subscribe({
      next: (data) => {
        // Transform API response into UI format
        if (data.groups) {
          this.groups.set(data.groups);
        } else {
          // Use demo data if API returns empty
          this.groups.set(this.getDemoData());
        }
        if (data.patient) {
          this.patientInfo.set({
            name: `${data.patient.first_name} ${data.patient.name}`,
            dob: data.patient.date_of_birth
          });
        }
        this.isLoading.set(false);
      },
      error: (err) => {
        console.error('Failed to load saisie form:', err);
        // Fallback to demo data on error
        this.groups.set(this.getDemoData());
        this.isLoading.set(false);
      }
    });
  }

  private getDemoData(): LabGroup[] {
    return [
      {
        name: 'VITESSE DE SEDIMENTATION',
        rows: [
          { id: 1, subAnalysis: 'VS apre 1 heure', result: '12', unit: 'mm', normal: '1er heur: 3_10 mm', observation: '' },
          { id: 2, subAnalysis: 'VS apre 2 heure', result: '20', unit: 'mm', normal: '2 eme heur: :8_15 mm', observation: '' },
        ]
      },
      {
        name: 'GLYCEMIE',
        rows: [
          { id: 3, subAnalysis: 'GLYCEMIE A JEUN', result: '0.99', unit: 'g/l', normal: '0.60-0.80 g/l', observation: '' },
        ]
      },
      {
        name: 'BILIRUBINE T/D',
        rows: [
          { id: 4, subAnalysis: 'BILIRUBINE TOTALE', result: '4.51', unit: 'mg/l', normal: '1.9-166 ( mg/l )', observation: '' },
          { id: 5, subAnalysis: 'BILIRUBINE DIRECTE', result: '0.9', unit: 'mg/l', normal: '0-2 mg/l', observation: '' },
        ]
      },
    ];
  }

  deleteRow(group: LabGroup, index: number): void {
    group.rows.splice(index, 1);
  }

  save(): void {
    const admissionId = this.route.snapshot.params['admissionId'] || 1;
    const results = this.groups().flatMap(g => 
      g.rows.map(row => ({
        id: row.id,
        result: row.result,
        observation: row.observation
      }))
    );

    this.laboService.saveSaisieResults(admissionId, results).subscribe({
      next: (response) => {
        this.showSuccess.set(true);
        setTimeout(() => this.showSuccess.set(false), 4000);
      },
      error: (err) => {
        console.error('Failed to save results:', err);
        alert('Erreur lors de l\'enregistrement des résultats');
      }
    });
  }

  goBack(): void {
    history.back();
  }
}
