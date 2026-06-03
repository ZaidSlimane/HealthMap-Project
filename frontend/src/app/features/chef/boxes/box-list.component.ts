import { Component, ChangeDetectionStrategy, inject, signal, computed, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterLink } from '@angular/router';
import { SpinnerComponent } from '../../../shared/ui/spinner/spinner.component';
import { ChefApiService, Box } from '../chef.service';
import { HttpErrorResponse } from '@angular/common/http';

@Component({
  selector: 'app-box-list',
  standalone: true,
  imports: [CommonModule, RouterLink, SpinnerComponent],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <div class="page-content">
      <!-- Page header -->
      <div class="page-header">
        <div>
          <h1 class="page-title">Gestion des Boxes</h1>
          <p class="page-subtitle">Liste des boxes de consultation du service</p>
        </div>
        <a routerLink="/chef/boxes/new" class="btn-primary">
          <span class="material-icons">add</span>
          Créer une box
        </a>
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
        <hm-spinner label="Chargement des boxes..." />
      } @else {
        <!-- Content card -->
        <div class="content-card">
          <div class="card-toolbar">
            <div class="search-input">
              <span class="material-icons">search</span>
              <input type="search" placeholder="Rechercher une box..." (input)="onSearch($event)" />
            </div>
          </div>

          @if (filteredBoxes().length === 0) {
            <!-- Empty state -->
            <div class="empty-state">
              <span class="material-icons empty-icon">meeting_room</span>
              <h3 class="empty-title">Aucune box configurée</h3>
              <p class="empty-subtitle">Cliquez sur le bouton pour en créer une.</p>
              <a routerLink="/chef/boxes/new" class="btn-primary">
                <span class="material-icons">add</span>
                Créer une box
              </a>
            </div>
          } @else {
            <!-- Table -->
            <table class="data-table">
              <thead>
                <tr>
                  <th>Nom</th>
                  <th>Médecin assigné</th>
                  <th>Statut</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                @for (box of filteredBoxes(); track box.id) {
                  <tr>
                    <td class="cell-name">{{ box.label_fr || box.label_ar || box.name }}</td>
                    <td>{{ box.assigned_doctor?.name || '—' }}</td>
                    <td>
                      <span class="badge" [class.badge-active]="box.is_active" [class.badge-inactive]="!box.is_active">
                        {{ box.is_active ? 'Actif' : 'Inactif' }}
                      </span>
                    </td>
                    <td>
                      <div class="cell-actions">
                        <a [routerLink]="'/chef/boxes/' + box.id + '/edit'" class="btn-action btn-edit" title="Modifier">
                          <span class="material-icons">edit</span>
                        </a>
                        <button (click)="onDelete(box)" class="btn-action btn-delete" title="Supprimer">
                          <span class="material-icons">delete</span>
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

    .btn-primary {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 10px 18px;
      border-radius: 10px;
      background: #0ea5e9;
      color: #fff;
      text-decoration: none;
      font-weight: 500;
      font-size: 14px;
      border: none;
      cursor: pointer;
      transition: background 0.2s ease;
    }

    .btn-primary:hover {
      background: #0284c7;
    }

    .btn-primary .material-icons {
      font-size: 18px;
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

    .cell-name {
      font-weight: 500;
    }

    .badge {
      display: inline-block;
      padding: 2px 10px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 600;
    }

    .badge-active {
      background: rgba(34, 197, 94, 0.1);
      color: #16a34a;
    }

    .badge-inactive {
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
      text-decoration: none;
    }

    .btn-action .material-icons {
      font-size: 18px;
    }

    .btn-edit {
      color: #0ea5e9;
    }

    .btn-edit:hover {
      background: rgba(14, 165, 233, 0.08);
    }

    .btn-delete {
      color: #ef4444;
    }

    .btn-delete:hover {
      background: rgba(239, 68, 68, 0.08);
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
      margin: 0 0 20px 0;
    }
  `]
})
export class BoxListComponent implements OnInit {
  private readonly chefApi = inject(ChefApiService);
  private readonly router = inject(Router);

  readonly boxes = signal<Box[]>([]);
  readonly loading = signal(true);
  readonly errorMessage = signal('');
  readonly searchTerm = signal('');

  readonly filteredBoxes = computed(() => {
    const term = this.searchTerm().toLowerCase().trim();
    const allBoxes = this.boxes();
    if (!term) return allBoxes;
    return allBoxes.filter(box =>
      (box.label_fr?.toLowerCase().includes(term)) ||
      (box.label_ar?.toLowerCase().includes(term)) ||
      (box.name?.toLowerCase().includes(term))
    );
  });

  ngOnInit(): void {
    this.loadBoxes();
  }

  onSearch(event: Event): void {
    const input = event.target as HTMLInputElement;
    this.searchTerm.set(input.value);
  }

  onDelete(box: Box): void {
    const confirmed = window.confirm(`Supprimer la box "${box.label_fr || box.label_ar}" ?`);
    if (!confirmed) return;

    this.errorMessage.set('');
    this.chefApi.deleteBox(box.id).subscribe({
      next: () => {
        this.boxes.update(current => current.filter(b => b.id !== box.id));
      },
      error: (err: HttpErrorResponse) => {
        if (err.status === 422) {
          this.errorMessage.set(err.error?.message || 'Impossible de supprimer : la box a des affectations actives.');
        } else {
          this.errorMessage.set('Une erreur est survenue lors de la suppression.');
        }
      }
    });
  }

  private loadBoxes(): void {
    this.loading.set(true);
    this.chefApi.getBoxes().subscribe({
      next: (response) => {
        this.boxes.set(response.data);
        this.loading.set(false);
      },
      error: () => {
        this.errorMessage.set('Erreur lors du chargement des boxes.');
        this.loading.set(false);
      }
    });
  }
}
