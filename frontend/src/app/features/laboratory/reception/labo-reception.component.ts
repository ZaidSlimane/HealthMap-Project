import { Component, ChangeDetectionStrategy, OnDestroy, OnInit, inject, signal } from '@angular/core';
import { CommonModule, DatePipe } from '@angular/common';
import { HttpClient } from '@angular/common/http';
import { FormsModule } from '@angular/forms';
import { interval, Subscription } from 'rxjs';
import { startWith, switchMap } from 'rxjs/operators';
import { environment } from '../../../../environments/environment';
import { PageHeaderComponent } from '../../../shared/ui/page-header/page-header.component';
import { SpinnerComponent } from '../../../shared/ui/spinner/spinner.component';

interface ReceptionRequest {
  id: number;
  admission_number: number | null;
  admission_id?: number | null;
  patient: { nom?: string; prenom?: string; name?: string; first_name?: string } | null;
  service: string | null;
  doctor: { name: string } | null;
  requested_at: string;
  requested_by: { name: string } | null;
  nurse?: { name: string } | null;
  collection_date?: string | null;
  urgency: string;
  status: string;
  notes: string | null;
}

@Component({
  selector: 'app-labo-reception',
  standalone: true,
  imports: [CommonModule, FormsModule, PageHeaderComponent, SpinnerComponent, DatePipe],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <hm-page-header
      title="Tableau de bord Réceptionniste"
      subtitle="Réception des prélèvements biologiques"
      icon="science">
    </hm-page-header>

    <div class="toolbar">
      <button class="tab-btn active" type="button">
        <span class="material-icons">inbox</span>
        Réception des tubes
      </button>
    </div>

    @if (loading()) {
      <hm-spinner label="Chargement des demandes..." />
    } @else if (error()) {
      <div class="error-banner">
        <span class="material-icons">error</span>
        {{ error() }}
      </div>
    } @else {
      <div class="table-shell">
        <table class="data-table">
          <thead>
            <tr>
              <th>N° Admission</th>
              <th>Patient</th>
              <th>Service</th>
              <th>Médecin</th>
              <th>Date de la demande</th>
              <th>Infirmier</th>
              <th>Date du prélèvement</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            @for (item of requests(); track item.id) {
              <tr [class.row-success]="item.id === successId()">
                <td>{{ item.admission_number ?? '—' }}</td>
                <td class="cell-name">{{ patientName(item) }}</td>
                <td>{{ item.service ?? '—' }}</td>
                <td>{{ item.doctor?.name ?? '—' }}</td>
                <td>{{ item.requested_at | date:'dd/MM/yyyy HH:mm' }}</td>
                <td>{{ item.nurse?.name ?? item.requested_by?.name ?? '—' }}</td>
                <td>{{ item.collection_date ? (item.collection_date | date:'dd/MM/yyyy HH:mm') : '—' }}</td>
                <td>
                  <button
                    class="btn-start"
                    type="button"
                    [disabled]="busyId() === item.id"
                    (click)="startReception(item.id)">
                    @if (busyId() === item.id) {
                      <span class="material-icons spin">sync</span>
                    } @else {
                      <span class="material-icons">play_arrow</span>
                    }
                    Démarrer
                  </button>
                </td>
              </tr>
            } @empty {
              <tr>
                <td colspan="8" class="empty-state">
                  <span class="material-icons empty-icon">science</span>
                  <p>Aucune demande en attente de réception</p>
                </td>
              </tr>
            }
          </tbody>
        </table>
      </div>
    }
  `,
  styles: [`
    .toolbar {
      display: flex;
      gap: 8px;
      margin-bottom: 16px;
    }

    .tab-btn {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 10px 16px;
      border: 1px solid #d7e3ea;
      border-radius: 10px;
      background: #fff;
      color: #52616b;
      font-size: 13px;
      font-weight: 600;
    }

    .tab-btn.active {
      border-color: #16a34a;
      background: #16a34a;
      color: #fff;
    }

    .error-banner {
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 12px 16px;
      margin-bottom: 16px;
      border-radius: 10px;
      background: #fef2f2;
      border: 1px solid #fecaca;
      color: #dc2626;
    }

    .table-shell {
      background: #fff;
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      overflow: hidden;
    }

    .data-table {
      width: 100%;
      border-collapse: collapse;
    }

    .data-table th,
    .data-table td {
      padding: 12px 16px;
      border-bottom: 1px solid #e2e8f0;
      text-align: left;
      font-size: 14px;
    }

    .data-table th {
      background: #f8fafc;
      font-size: 12px;
      text-transform: uppercase;
      letter-spacing: .05em;
      color: #64748b;
    }

    .row-success {
      background: #f0fdf4;
    }

    .btn-start {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      padding: 6px 12px;
      border: 1px solid #16a34a;
      border-radius: 8px;
      background: rgba(22, 163, 74, 0.08);
      color: #16a34a;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
    }

    .btn-start:disabled {
      opacity: .6;
      cursor: not-allowed;
    }

    .cell-name { font-weight: 600; }
    .empty-state { text-align: center; padding: 48px 16px; color: #64748b; }
    .empty-icon { display: block; margin-bottom: 10px; font-size: 42px; opacity: .35; }
    .spin { animation: spin 1s linear infinite; }
    @keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }
  `]
})
export class LaboReceptionComponent implements OnInit, OnDestroy {
  private readonly http = inject(HttpClient);
  private readonly API = environment.baseUrl;

  readonly requests = signal<ReceptionRequest[]>([]);
  readonly loading = signal(true);
  readonly error = signal('');
  readonly busyId = signal<number | null>(null);
  readonly successId = signal<number | null>(null);

  private readonly refresh$ = interval(3000).pipe(startWith(0), switchMap(() => this.http.get<ReceptionRequest[]>(`${this.API}/laboratory/reception`)));
  private sub?: Subscription;
  private successTimeout?: ReturnType<typeof setTimeout>;

  ngOnInit(): void {
    this.sub = this.refresh$.subscribe({
      next: (data) => {
        this.requests.set(data ?? []);
        this.loading.set(false);
        this.error.set('');
      },
      error: () => {
        this.loading.set(false);
        this.error.set('Impossible de charger la liste de réception.');
      }
    });
  }

  ngOnDestroy(): void {
    this.sub?.unsubscribe();
    if (this.successTimeout) clearTimeout(this.successTimeout);
  }

  patientName(item: ReceptionRequest): string {
    const p = item.patient;
    if (!p) return '—';
    return [p.nom ?? p.name, p.prenom ?? p.first_name].filter(Boolean).join(' ');
  }

  startReception(id: number): void {
    this.busyId.set(id);
    this.http.post(`${this.API}/laboratory/reception/${id}/start`, {}).subscribe({
      next: () => {
        this.busyId.set(null);
        this.successId.set(id);
        this.successTimeout = setTimeout(() => this.successId.set(null), 2500);
      },
      error: () => {
        this.busyId.set(null);
        this.error.set('Impossible de démarrer la réception.');
      }
    });
  }
}
