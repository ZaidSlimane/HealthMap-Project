import { Component, ChangeDetectionStrategy, inject, signal, computed, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { SpinnerComponent } from '../../../shared/ui/spinner/spinner.component';
import { ChefApiService, ServiceDoctor } from '../chef.service';

@Component({
  selector: 'app-chef-medecins',
  standalone: true,
  imports: [CommonModule, SpinnerComponent],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <div class="page-content">
      <!-- Page header -->
      <div class="page-header">
        <div>
          <h1 class="page-title">Médecins du service</h1>
          <p class="page-subtitle">Équipe médicale affectée au service</p>
        </div>
      </div>

      <!-- Error banner -->
      @if (errorMessage()) {
        <div class="error-banner">
          <span class="material-icons">error</span>
          {{ errorMessage() }}
        </div>
      }

      <!-- Loading spinner -->
      @if (loading()) {
        <hm-spinner label="Chargement des médecins..." />
      } @else {
        <!-- Content card -->
        <div class="content-card">
          <div class="card-toolbar">
            <div class="search-input">
              <span class="material-icons">search</span>
              <input type="search" placeholder="Rechercher un médecin..." (input)="onSearch($event)" />
            </div>
          </div>

          @if (filteredDoctors().length === 0) {
            <!-- Empty state -->
            <div class="empty-state">
              <span class="material-icons empty-icon">people</span>
              <h3 class="empty-title">Aucun médecin affecté</h3>
              <p class="empty-subtitle">Les médecins assignés au service apparaîtront ici.</p>
            </div>
          } @else {
            <!-- Table -->
            <table class="data-table">
              <thead>
                <tr>
                  <th>Nom</th>
                  <th>Box assignée</th>
                  <th>Planning</th>
                  <th>Statut</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                @for (doctor of filteredDoctors(); track doctor.id) {
                  <tr>
                    <td>
                      <div class="cell-doctor">
                        <span class="avatar">{{ getInitials(doctor.name) }}</span>
                        <span class="doctor-name">{{ doctor.name }}</span>
                      </div>
                    </td>
                    <td>
                      @if (doctor.assigned_box) {
                        <span class="box-pill">{{ doctor.assigned_box.label_fr || doctor.assigned_box.label_ar || doctor.assigned_box.name }}</span>
                      } @else {
                        <span class="text-muted">—</span>
                      }
                    </td>
                    <td>
                      <span class="cell-schedule">{{ formatSchedule(doctor.schedule_summary) }}</span>
                    </td>
                    <td>
                      <span class="status-chip" [class.status-active]="doctor.is_active" [class.status-inactive]="!doctor.is_active">
                        {{ doctor.is_active ? 'Actif' : 'Inactif' }}
                      </span>
                    </td>
                    <td>
                      <div class="cell-actions">
                        <button class="btn-action btn-view" title="Voir">
                          <span class="material-icons">visibility</span>
                        </button>
                        <button class="btn-action btn-edit" title="Modifier">
                          <span class="material-icons">edit</span>
                        </button>
                      </div>
                    </td>
                  </tr>
                }
              </tbody>
            </table>
          }
        </div>
      }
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
      font-size: 14px;
    }

    .error-banner .material-icons {
      font-size: 20px;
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
      width: 200px;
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
    }

    .data-table tbody tr:last-child td {
      border-bottom: none;
    }

    .data-table tbody tr:hover {
      background: rgba(0, 0, 0, 0.02);
    }

    .cell-doctor {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .avatar {
      display: flex;
      align-items: center;
      justify-content: center;
      width: 36px;
      height: 36px;
      border-radius: 50%;
      background: #0ea5e9;
      color: #ffffff;
      font-size: 13px;
      font-weight: 600;
      flex-shrink: 0;
    }

    .doctor-name {
      font-weight: 600;
      color: #0f172a;
    }

    .box-pill {
      display: inline-block;
      background: rgba(14, 165, 233, 0.08);
      color: #0ea5e9;
      border-radius: 6px;
      padding: 2px 8px;
      font-size: 12px;
      font-weight: 500;
    }

    .text-muted {
      color: #94a3b8;
    }

    .cell-schedule {
      display: inline-block;
      max-width: 240px;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
      font-size: 13px;
      color: #64748b;
    }

    .status-chip {
      display: inline-block;
      padding: 2px 10px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 600;
    }

    .status-active {
      background: rgba(34, 197, 94, 0.1);
      color: #16a34a;
    }

    .status-inactive {
      background: rgba(239, 68, 68, 0.1);
      color: #ef4444;
    }

    .cell-actions {
      display: flex;
      align-items: center;
      gap: 4px;
    }

    .btn-action {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border: none;
      background: transparent;
      padding: 6px;
      border-radius: 6px;
      cursor: pointer;
      transition: background 0.2s ease;
    }

    .btn-action .material-icons {
      font-size: 18px;
    }

    .btn-view {
      color: #0ea5e9;
    }

    .btn-view:hover {
      background: rgba(14, 165, 233, 0.08);
    }

    .btn-edit {
      color: #0ea5e9;
    }

    .btn-edit:hover {
      background: rgba(14, 165, 233, 0.08);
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
export class ChefMedecinsComponent implements OnInit {
  private readonly chefApi = inject(ChefApiService);

  readonly doctors = signal<ServiceDoctor[]>([]);
  readonly loading = signal(true);
  readonly errorMessage = signal('');
  readonly searchTerm = signal('');

  readonly filteredDoctors = computed(() => {
    const term = this.searchTerm().toLowerCase().trim();
    const allDoctors = this.doctors();
    if (!term) return allDoctors;
    return allDoctors.filter(doctor =>
      doctor.name.toLowerCase().includes(term)
    );
  });

  ngOnInit(): void {
    this.loadDoctors();
  }

  onSearch(event: Event): void {
    const input = event.target as HTMLInputElement;
    this.searchTerm.set(input.value);
  }

  getInitials(name: string): string {
    if (!name) return '??';
    return name.substring(0, 2).toUpperCase();
  }

  formatSchedule(schedule: ServiceDoctor['schedule_summary']): string {
    if (!schedule || schedule.length === 0) return '—';

    return schedule.map(s => {
      const days = s.day_of_week.join(', ');
      return `${days} ${s.start_time}–${s.end_time}`;
    }).join(' | ');
  }

  private loadDoctors(): void {
    this.loading.set(true);
    this.chefApi.getDoctors().subscribe({
      next: (doctors) => {
        this.doctors.set(doctors);
        this.loading.set(false);
      },
      error: () => {
        this.errorMessage.set('Erreur lors du chargement des médecins.');
        this.loading.set(false);
      }
    });
  }
}
