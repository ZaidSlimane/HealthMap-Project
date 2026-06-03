import { Component, ChangeDetectionStrategy, signal, computed, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';

interface LabRequest {
  admissionId: number;
  admissionNumber: string;
  patientName: string;
  service: string;
  medecin: string;
  dateRequest: string;
}

@Component({
  selector: 'app-labo-results',
  standalone: true,
  imports: [CommonModule, FormsModule],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <div class="page-content">
      <!-- Page header -->
      <div class="page-header">
        <div>
          <h1 class="page-title">Résultat biologique</h1>
          <p class="page-subtitle">Liste des demandes d'analyse en attente de saisie</p>
        </div>
      </div>

      <!-- Content card -->
      <div class="content-card">
        <div class="card-toolbar">
          <div class="search-input">
            <span class="material-icons">search</span>
            <input
              type="search"
              placeholder="Rechercher un patient..."
              [ngModel]="searchTerm()"
              (ngModelChange)="searchTerm.set($event)"
            />
          </div>
        </div>

        @if (filteredRequests().length === 0) {
          <div class="empty-state">
            <span class="material-icons empty-icon">science</span>
            <h3 class="empty-title">Aucune demande trouvée</h3>
            <p class="empty-subtitle">Il n'y a pas de demandes d'analyse en attente.</p>
          </div>
        } @else {
          <table class="data-table">
            <thead>
              <tr>
                <th>N° Admission</th>
                <th>Patient</th>
                <th>Service</th>
                <th>Médecin</th>
                <th>Date de la demande</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              @for (row of filteredRequests(); track row.admissionId) {
                <tr>
                  <td class="cell-mono">{{ row.admissionNumber }}</td>
                  <td class="cell-name">{{ row.patientName }}</td>
                  <td>{{ row.service }}</td>
                  <td>{{ row.medecin }}</td>
                  <td class="cell-date">{{ row.dateRequest }}</td>
                  <td>
                    <button class="btn-saisie" (click)="goToSaisie(row.admissionId)">
                      <span class="material-icons">edit</span>
                      Saisie
                    </button>
                  </td>
                </tr>
              }
            </tbody>
          </table>
        }
      </div>
    </div>
  `,
  styles: [`
    .page-content {
      padding: 0;
    }

    .page-header {
      display: flex;
      align-items: flex-start;
      justify-content: space-between;
      margin-bottom: 24px;
    }

    .page-title {
      font-size: 24px;
      font-weight: 700;
      color: #0f172a;
      margin: 0 0 4px 0;
    }

    .page-subtitle {
      font-size: 14px;
      color: #64748b;
      margin: 0;
    }

    .content-card {
      background: #ffffff;
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
      overflow: hidden;
    }

    .card-toolbar {
      padding: 14px 20px;
      border-bottom: 1px solid #e2e8f0;
      display: flex;
      justify-content: flex-end;
    }

    .search-input {
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 8px 14px;
      border: 1px solid #e2e8f0;
      border-radius: 8px;
      background: #f8fafc;
    }

    .search-input .material-icons {
      color: #94a3b8;
      font-size: 18px;
    }

    .search-input input {
      border: none;
      background: transparent;
      outline: none;
      font-size: 14px;
      width: 220px;
      color: #0f172a;
    }

    .search-input input::placeholder {
      color: #94a3b8;
    }

    .data-table {
      width: 100%;
      border-collapse: collapse;
    }

    .data-table th {
      text-align: left;
      padding: 10px 16px;
      font-size: 12px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      color: #64748b;
      background: #f8fafc;
      border-bottom: 1px solid #e2e8f0;
    }

    .data-table td {
      padding: 14px 16px;
      font-size: 14px;
      color: #0f172a;
      border-bottom: 1px solid #e2e8f0;
      vertical-align: middle;
    }

    .data-table tbody tr:last-child td {
      border-bottom: none;
    }

    .data-table tbody tr:hover {
      background: rgba(0, 0, 0, 0.02);
    }

    .cell-name {
      font-weight: 500;
    }

    .cell-mono {
      font-family: monospace;
      font-size: 13px;
      color: #475569;
    }

    .cell-date {
      font-size: 13px;
      color: #64748b;
    }

    .btn-saisie {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: var(--color-primary, #00BCD4);
      color: #fff;
      border: none;
      border-radius: var(--radius-sm, 6px);
      padding: 6px 14px;
      font-size: 13px;
      font-weight: 500;
      cursor: pointer;
      transition: opacity 0.2s;
    }

    .btn-saisie .material-icons {
      font-size: 16px;
    }

    .btn-saisie:hover {
      opacity: 0.88;
    }

    .empty-state {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 60px 20px;
      text-align: center;
    }

    .empty-icon {
      font-size: 48px;
      color: #cbd5e1;
      margin-bottom: 16px;
    }

    .empty-title {
      font-size: 16px;
      font-weight: 600;
      color: #0f172a;
      margin: 0 0 6px 0;
    }

    .empty-subtitle {
      font-size: 14px;
      color: #64748b;
      margin: 0;
    }
  `]
})
export class LaboResultsComponent {
  private readonly router = inject(Router);

  readonly searchTerm = signal('');

  readonly allRequests: LabRequest[] = [
    {
      admissionId: 638,
      admissionNumber: '638',
      patientName: 'TTT TTT',
      service: 'malade externe',
      medecin: 'Service laboratoir',
      dateRequest: '2023-12-01 03:17:45',
    },
  ];

  readonly filteredRequests = computed(() => {
    const term = this.searchTerm().toLowerCase().trim();
    if (!term) return this.allRequests;
    return this.allRequests.filter(r =>
      r.patientName.toLowerCase().includes(term) ||
      r.admissionNumber.includes(term) ||
      r.service.toLowerCase().includes(term)
    );
  });

  goToSaisie(admissionId: number): void {
    this.router.navigate(['/labo/saisie', admissionId]);
  }
}
