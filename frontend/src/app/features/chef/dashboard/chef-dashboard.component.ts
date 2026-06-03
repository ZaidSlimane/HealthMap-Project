import {
  Component,
  ChangeDetectionStrategy,
  inject,
  signal,
  OnInit,
  OnDestroy,
} from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { BedForecastComponent } from '../bed-forecast/bed-forecast.component';
import { ChefApiService, DashboardKpi, ServicePatient } from '../chef.service';

@Component({
  selector: 'app-chef-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink, BedForecastComponent],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <!-- 1. Blue hero box -->
    <section class="hero-section">
      <div class="hero-panel">
        <div class="hero-copy">
          <p class="eyebrow">Pilotage quotidien</p>
          <h2>{{ serviceName() || 'Tableau de bord chef de service' }}</h2>
          <p class="hero-text">
            Vue d'ensemble des indicateurs, des boxes et des prévisions du service.
          </p>
        </div>
        <div class="hero-right">
          <span class="hero-badge">
            <span class="hero-badge__dot"></span>
            Service actif
          </span>
          <span class="hero-clock">{{ currentTime() }}</span>
        </div>
      </div>
    </section>

    <!-- 2. White KPI row -->
    <section class="kpi-section">
      <div class="kpi-grid">
        <div class="kpi-card kpi-card--warning">
          <div class="kpi-card__header">
            <span class="material-icons kpi-card__icon kpi-card__icon--warning">hotel</span>
            <span class="kpi-card__label">Occupation réelle</span>
          </div>
          <div class="kpi-card__value">{{ todayOccupancy() }}{{ todayOccupancy() !== '--' ? '%' : '' }}</div>
          <div class="kpi-card__sublabel">{{ occupiedBeds() }} / {{ totalBeds() }} lits occupés</div>
        </div>

        <div class="kpi-card kpi-card--primary">
          <div class="kpi-card__header">
            <span class="material-icons kpi-card__icon kpi-card__icon--primary">people</span>
            <span class="kpi-card__label">Patients aujourd'hui</span>
          </div>
          <div class="kpi-card__value">{{ todayPatientCount() }}</div>
          <div class="kpi-card__sublabel">En file d'attente</div>
        </div>

        <div class="kpi-card kpi-card--success">
          <div class="kpi-card__header">
            <span class="material-icons kpi-card__icon kpi-card__icon--success">local_hospital</span>
            <span class="kpi-card__label">Consultations actives</span>
          </div>
          <div class="kpi-card__value">{{ activeConsultationCount() }}</div>
          <div class="kpi-card__sublabel">En cours</div>
        </div>

        <div class="kpi-card kpi-card--danger">
          <div class="kpi-card__header">
            <span class="material-icons kpi-card__icon kpi-card__icon--danger">medical_services</span>
            <span class="kpi-card__label">Médecins</span>
          </div>
          <div class="kpi-card__value">{{ doctorCount() }}</div>
          <div class="kpi-card__sublabel">Équipe du service</div>
        </div>
      </div>
    </section>

    <!-- 3. Patients en service — table section -->
    <section class="patients-section">
      <div class="patients-container">
        <div class="patients-header-bar">
          <div>
            <h3 class="patients-title">PATIENTS EN SERVICE</h3>
            <p class="patients-description">Liste des patients actuellement hospitalisés dans le service</p>
          </div>
        </div>
        <div class="patients-table-wrapper">
          <div class="patients-table-header">
            <span>N° Lit</span>
            <span>Patient</span>
            <span>Âge</span>
            <span>Admission</span>
            <span>DMS</span>
            <span>Motif</span>
            <span>Statut</span>
          </div>
          @if (patients().length === 0) {
            <div class="patients-empty">
              <span class="material-icons patients-empty__icon">inbox</span>
              <p>Aucune donnée patient disponible</p>
            </div>
          } @else {
            <div class="patients-table-rows">
              @for (p of patients(); track p.id) {
                <div class="patients-table-row">
                  <span>{{ p.bed_number }}</span>
                  <span>{{ p.patient_name }}</span>
                  <span>{{ p.age ?? '—' }}</span>
                  <span>{{ p.date_admission }}</span>
                  <span>{{ p.dms }}j</span>
                  <span>{{ p.motif }}</span>
                  <span>
                    <span class="status-chip status-chip--active">{{ patientStatusLabel(p.status) }}</span>
                  </span>
                </div>
              }
            </div>
          }
        </div>
      </div>
    </section>

    <!-- 4. Prévision des lits -->
    <section class="forecast-section">
      <app-bed-forecast></app-bed-forecast>
    </section>

    <!-- 5. Accès rapides -->
    <section class="nav-section">
      <div class="section-head">
        <div>
          <p class="eyebrow eyebrow--dark">Accès rapides</p>
          <h3>Opérations du service</h3>
        </div>
      </div>
      <nav class="nav-tabs">
        <a routerLink="/chef/boxes" class="nav-tab">
          <span class="material-icons">meeting_room</span>
          <span>
            <strong>Boxes</strong>
            <small>Gestion des affectations</small>
          </span>
        </a>
        <a routerLink="/chef/medecins" class="nav-tab">
          <span class="material-icons">medical_services</span>
          <span>
            <strong>Médecins</strong>
            <small>Équipe et planning</small>
          </span>
        </a>
        <a routerLink="/chef/planning" class="nav-tab">
          <span class="material-icons">calendar_month</span>
          <span>
            <strong>Planning</strong>
            <small>Organisation de service</small>
          </span>
        </a>
        <a routerLink="/chef/statistiques" class="nav-tab">
          <span class="material-icons">bar_chart</span>
          <span>
            <strong>Statistiques</strong>
            <small>Analyse des flux</small>
          </span>
        </a>
      </nav>
    </section>
  `,
  styles: [`
    :host {
      display: block;
    }

    .hero-section,
    .kpi-section,
    .patients-section,
    .forecast-section,
    .nav-section {
      margin-bottom: 24px;
    }

    /* ===== 1. Hero Panel ===== */
    .hero-panel {
      position: relative;
      overflow: hidden;
      display: flex;
      align-items: flex-start;
      justify-content: space-between;
      gap: 20px;
      padding: 28px 28px 24px;
      border-radius: 24px;
      background:
        radial-gradient(circle at top right, rgba(59, 130, 246, 0.18), transparent 34%),
        linear-gradient(135deg, #081120 0%, #0f172a 46%, #111827 100%);
      color: #e2e8f0;
      box-shadow: 0 24px 60px rgba(15, 23, 42, 0.24);
    }

    .hero-panel::after {
      content: '';
      position: absolute;
      inset: auto -10% -35% auto;
      width: 280px;
      height: 280px;
      border-radius: 50%;
      background: rgba(14, 165, 233, 0.18);
      filter: blur(12px);
      pointer-events: none;
    }

    .hero-copy {
      position: relative;
      z-index: 1;
      max-width: 720px;
    }

    .eyebrow {
      margin: 0 0 10px;
      text-transform: uppercase;
      letter-spacing: 0.12em;
      font-size: 11px;
      font-weight: 700;
      color: #93c5fd;
    }

    .eyebrow--dark {
      color: #0ea5e9;
    }

    .hero-copy h2 {
      margin: 0;
      font-size: clamp(24px, 3vw, 36px);
      line-height: 1.1;
      color: #f8fafc;
    }

    .hero-text {
      margin: 12px 0 0;
      max-width: 58ch;
      color: rgba(226, 232, 240, 0.8);
      font-size: 14px;
      line-height: 1.7;
    }

    .hero-right {
      position: relative;
      z-index: 1;
      display: flex;
      flex-direction: column;
      align-items: flex-end;
      gap: 12px;
    }

    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 10px 14px;
      border-radius: 999px;
      border: 1px solid rgba(148, 163, 184, 0.24);
      background: rgba(255, 255, 255, 0.06);
      color: #e2e8f0;
      font-size: 13px;
      font-weight: 600;
      backdrop-filter: blur(12px);
    }

    .hero-badge__dot {
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background: #22c55e;
      box-shadow: 0 0 0 6px rgba(34, 197, 94, 0.15);
    }

    .hero-clock {
      font-size: 14px;
      font-weight: 600;
      color: #cbd5e1;
      font-variant-numeric: tabular-nums;
    }

    /* ===== 2. KPI Cards ===== */
    .kpi-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 16px;
    }

    .kpi-card {
      padding: 16px;
      border-radius: 14px;
      border: 1px solid rgba(0, 0, 0, 0.1);
      border-left: 3px solid #ccc;
      box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
      background: #ffffff;
    }

    .kpi-card--warning {
      background: linear-gradient(135deg, rgba(245, 158, 11, 0.06) 0%, #ffffff 60%);
      border-color: rgba(245, 158, 11, 0.15);
      border-left-color: #f59e0b;
    }

    .kpi-card--primary {
      background: linear-gradient(135deg, rgba(14, 165, 233, 0.06) 0%, #ffffff 60%);
      border-color: rgba(14, 165, 233, 0.15);
      border-left-color: #0ea5e9;
    }

    .kpi-card--success {
      background: linear-gradient(135deg, rgba(34, 197, 94, 0.06) 0%, #ffffff 60%);
      border-color: rgba(34, 197, 94, 0.15);
      border-left-color: #22c55e;
    }

    .kpi-card--danger {
      background: linear-gradient(135deg, rgba(239, 68, 68, 0.06) 0%, #ffffff 60%);
      border-color: rgba(239, 68, 68, 0.15);
      border-left-color: #ef4444;
    }

    .kpi-card__header {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 10px;
    }

    .kpi-card__icon {
      font-size: 20px;
    }

    .kpi-card__icon--warning { color: #f59e0b; }
    .kpi-card__icon--primary { color: #0ea5e9; }
    .kpi-card__icon--success { color: #22c55e; }
    .kpi-card__icon--danger { color: #ef4444; }

    .kpi-card__label {
      font-size: 13px;
      color: #64748b;
      font-weight: 500;
    }

    .kpi-card__value {
      font-size: 28px;
      font-weight: 700;
      color: #0f172a;
      line-height: 1.2;
      margin-bottom: 4px;
    }

    .kpi-card__sublabel {
      font-size: 12px;
      color: #94a3b8;
    }

    /* ===== 3. Patients Table ===== */
    .patients-container {
      background: #ffffff;
      border: 1px solid #e2e8f0;
      border-radius: 16px;
      overflow: hidden;
    }

    .patients-header-bar {
      padding: 18px 20px;
    }

    .patients-title {
      margin: 0;
      font-size: 14px;
      font-weight: 700;
      color: #0f172a;
      letter-spacing: 0.03em;
    }

    .patients-description {
      margin: 4px 0 0;
      font-size: 13px;
      color: #64748b;
    }

    .patients-table-wrapper {
      border-top: 1px solid #e2e8f0;
    }

    .patients-table-header {
      display: grid;
      grid-template-columns: 0.7fr 1.5fr 0.6fr 1fr 0.7fr 1.2fr 0.9fr;
      gap: 8px;
      padding: 12px 20px;
      background: #f8fafc;
      font-size: 12px;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      color: #64748b;
      font-weight: 600;
      border-bottom: 1px solid #e2e8f0;
    }

    .patients-empty {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 48px 20px;
      gap: 12px;
    }

    .patients-empty__icon {
      font-size: 40px;
      color: #cbd5e1;
    }

    .patients-empty p {
      margin: 0;
      font-size: 14px;
      color: #94a3b8;
    }

    .patients-table-rows {
      display: flex;
      flex-direction: column;
    }

    .patients-table-row {
      display: grid;
      grid-template-columns: 0.7fr 1.5fr 0.6fr 1fr 0.7fr 1.2fr 0.9fr;
      gap: 8px;
      padding: 12px 20px;
      font-size: 13px;
      color: #0f172a;
      border-bottom: 1px solid #f1f5f9;
      align-items: center;
      transition: background 0.15s ease;
    }

    .patients-table-row:hover {
      background: #f8fafc;
    }

    .patients-table-row:last-child {
      border-bottom: none;
    }

    .status-chip {
      display: inline-flex;
      align-items: center;
      padding: 4px 10px;
      border-radius: 12px;
      font-size: 11px;
      font-weight: 600;
      letter-spacing: 0.02em;
    }

    .status-chip--active {
      background: #dcfce7;
      color: #15803d;
    }

    /* ===== 4. Forecast Section ===== */
    .forecast-section {
      /* BedForecastComponent handles its own styling */
    }

    /* ===== 5. Nav Section ===== */
    .section-head {
      display: flex;
      align-items: flex-start;
      justify-content: space-between;
      gap: 16px;
      margin-bottom: 14px;
    }

    .section-head h3 {
      margin: 0;
      font-size: 20px;
      color: #0f172a;
    }

    .nav-tabs {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 12px;
    }

    .nav-tab {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 16px 18px;
      border-radius: 18px;
      background: #ffffff;
      border: 1px solid #e2e8f0;
      color: #0f172a;
      text-decoration: none;
      transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
      box-shadow: 0 10px 26px rgba(15, 23, 42, 0.04);
    }

    .nav-tab:hover {
      transform: translateY(-2px);
      border-color: #0ea5e9;
      box-shadow: 0 16px 36px rgba(14, 165, 233, 0.12);
    }

    .nav-tab .material-icons {
      font-size: 22px;
      color: #0ea5e9;
    }

    .nav-tab span:last-child {
      display: flex;
      flex-direction: column;
      gap: 4px;
    }

    .nav-tab strong {
      font-size: 14px;
      font-weight: 700;
    }

    .nav-tab small {
      font-size: 12px;
      color: #64748b;
    }

    /* ===== Responsive ===== */
    @media (max-width: 920px) {
      .hero-panel {
        flex-direction: column;
      }

      .hero-right {
        align-items: flex-start;
      }
    }

    @media (max-width: 640px) {
      .hero-panel {
        padding: 18px;
        border-radius: 20px;
      }

      .kpi-grid {
        grid-template-columns: 1fr;
      }

      .patients-table-header {
        display: none;
      }

      .section-head {
        flex-direction: column;
      }

      .nav-tabs {
        grid-template-columns: 1fr;
      }
    }
  `]
})
export class ChefDashboardComponent implements OnInit, OnDestroy {
  private readonly chefApi = inject(ChefApiService);
  private clockInterval: ReturnType<typeof setInterval> | null = null;

  readonly serviceName = signal('');
  readonly boxCount = signal(0);
  readonly doctorCount = signal(0);
  readonly todayPatientCount = signal(0);
  readonly activeConsultationCount = signal(0);
  readonly totalBeds = signal(0);
  readonly occupiedBeds = signal(0);
  readonly todayOccupancy = signal<string>('--');
  readonly currentTime = signal(this.formatTime());
  readonly patients = signal<ServicePatient[]>([]);

  ngOnInit(): void {
    // Fetch dashboard KPIs
    this.chefApi.getDashboard().subscribe((data: DashboardKpi) => {
      this.serviceName.set(data.service_name);
      this.boxCount.set(data.box_count);
      this.doctorCount.set(data.doctor_count);
      this.totalBeds.set(data.total_beds);
      this.occupiedBeds.set(data.occupied_beds);
      this.todayOccupancy.set(String(data.occupancy_pct));
      this.todayPatientCount.set(data.today_patient_count);
      this.activeConsultationCount.set(data.active_consultation_count);
    });

    // Fetch admitted patients
    this.chefApi.getServicePatients().subscribe({
      next: (data) => this.patients.set(data),
      error: () => this.patients.set([]),
    });

    // Live clock
    this.clockInterval = setInterval(() => {
      this.currentTime.set(this.formatTime());
    }, 1000);
  }

  ngOnDestroy(): void {
    if (this.clockInterval) {
      clearInterval(this.clockInterval);
      this.clockInterval = null;
    }
  }

  private formatTime(): string {
    const now = new Date();
    return now.toLocaleTimeString('fr-FR', {
      hour: '2-digit',
      minute: '2-digit',
      second: '2-digit',
    });
  }

  patientStatusLabel(status: string): string {
    const map: Record<string, string> = {
      active: 'Hospitalisé',
      pending: 'En attente',
      discharged: 'Sorti',
    };
    return map[status] ?? status;
  }
}
