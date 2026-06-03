import { Component, signal, inject, ChangeDetectionStrategy, computed } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule, Router } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { MatIconModule } from '@angular/material/icon';
import { AuthService } from '../../core/auth/auth.service';

@Component({
  selector: 'app-profil',
  standalone: true,
  imports: [CommonModule, RouterModule, FormsModule, MatIconModule],
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `
    <div class="profil-page">
      <!-- HERO BANNER -->
      <div class="hero-banner">
        <div class="hero-left">
          <div class="hero-avatar">{{ initials() }}</div>
          <div class="hero-identity">
            <h1 class="hero-name">{{ user()?.name ?? 'Utilisateur' }}</h1>
            <div class="hero-meta">
              <span class="hero-role-badge">{{ roleLabel() }}</span>
              <span class="hero-service">{{ serviceName() }}</span>
            </div>
            <p class="hero-email">{{ user()?.email ?? '' }}</p>
          </div>
        </div>
        <div class="hero-right">
          <span class="hero-last-login">Dernière connexion: aujourd'hui à {{ lastLoginTime }}</span>
        </div>
      </div>

      <!-- BODY 2-COLUMN GRID -->
      <div class="body-grid">
        <!-- LEFT COLUMN -->
        <div class="col-left">
          <!-- Card: Informations professionnelles -->
          <div class="card">
            <div class="card-header">
              <h3 class="card-title">Informations professionnelles</h3>
              <button class="btn-ghost" (click)="editMode.set(!editMode())">
                <mat-icon>{{ editMode() ? 'close' : 'edit' }}</mat-icon>
                {{ editMode() ? 'Annuler' : 'Modifier' }}
              </button>
            </div>
            <div class="fields-grid">
              <div class="field">
                <label class="field-label">NOM COMPLET</label>
                @if (editMode()) {
                  <input class="field-input" [(ngModel)]="editName" />
                } @else {
                  <p class="field-value">{{ user()?.name ?? '—' }}</p>
                }
              </div>
              <div class="field">
                <label class="field-label">MATRICULE</label>
                <p class="field-value mono">{{ user()?.username ?? '—' }}</p>
              </div>
              <div class="field">
                <label class="field-label">RÔLE</label>
                <p class="field-value"><span class="role-chip">{{ roleLabel() }}</span></p>
              </div>
              <div class="field">
                <label class="field-label">SERVICE</label>
                <p class="field-value">{{ serviceName() }}</p>
              </div>
              @if (showMedicalFields()) {
                <div class="field">
                  <label class="field-label">SPÉCIALITÉ</label>
                  @if (editMode()) {
                    <input class="field-input" [(ngModel)]="editSpeciality" />
                  } @else {
                    <p class="field-value">{{ editSpeciality || '—' }}</p>
                  }
                </div>
                <div class="field">
                  <label class="field-label">GRADE</label>
                  @if (editMode()) {
                    <input class="field-input" [(ngModel)]="editGrade" />
                  } @else {
                    <p class="field-value">{{ editGrade || '—' }}</p>
                  }
                </div>
              }
              <div class="field">
                <label class="field-label">EMAIL</label>
                @if (editMode()) {
                  <input class="field-input" [(ngModel)]="editEmail" type="email" />
                } @else {
                  <p class="field-value">{{ user()?.email ?? '—' }}</p>
                }
              </div>
              <div class="field">
                <label class="field-label">TÉLÉPHONE</label>
                @if (editMode()) {
                  <input class="field-input" [(ngModel)]="editPhone" />
                } @else {
                  <p class="field-value">{{ editPhone || '—' }}</p>
                }
              </div>
            </div>
            @if (editMode()) {
              <div class="edit-actions">
                <button class="btn-primary" (click)="saveProfile()">Enregistrer</button>
                <button class="btn-secondary" (click)="editMode.set(false)">Annuler</button>
              </div>
            }
          </div>

          <!-- Card: Préférences -->
          <div class="card">
            <div class="card-header">
              <h3 class="card-title">Préférences</h3>
            </div>
            <div class="pref-row">
              <span class="pref-label">Langue</span>
              <select class="pref-select" [(ngModel)]="selectedLang">
                <option value="fr">Français</option>
                <option value="ar">العربية</option>
                <option value="en">English</option>
              </select>
            </div>
            <div class="pref-row">
              <span class="pref-label">Notifications par email</span>
              <label class="toggle">
                <input type="checkbox" [checked]="notifications()" (change)="notifications.set(!notifications())" />
                <span class="toggle-track"></span>
              </label>
            </div>
            <div class="pref-row">
              <span class="pref-label">Mode sombre <span class="soon-badge">(Bientôt)</span></span>
              <label class="toggle disabled">
                <input type="checkbox" [checked]="darkMode()" disabled />
                <span class="toggle-track"></span>
              </label>
            </div>
          </div>
        </div>

        <!-- RIGHT COLUMN -->
        <div class="col-right">
          <!-- Card: Sécurité du compte -->
          <div class="card">
            <div class="card-header">
              <h3 class="card-title">Sécurité du compte</h3>
            </div>
            <div class="pwd-form">
              <div class="pwd-field">
                <label class="field-label">MOT DE PASSE ACTUEL</label>
                <div class="input-wrapper">
                  <input [type]="showCurrentPwd() ? 'text' : 'password'" [(ngModel)]="currentPwd" class="field-input" placeholder="••••••••" />
                  <button class="eye-btn" (click)="showCurrentPwd.set(!showCurrentPwd())">
                    <mat-icon>{{ showCurrentPwd() ? 'visibility_off' : 'visibility' }}</mat-icon>
                  </button>
                </div>
              </div>
              <div class="pwd-field">
                <label class="field-label">NOUVEAU MOT DE PASSE</label>
                <div class="input-wrapper">
                  <input [type]="showNewPwd() ? 'text' : 'password'" [(ngModel)]="newPwd" class="field-input" placeholder="••••••••" />
                  <button class="eye-btn" (click)="showNewPwd.set(!showNewPwd())">
                    <mat-icon>{{ showNewPwd() ? 'visibility_off' : 'visibility' }}</mat-icon>
                  </button>
                </div>
                <!-- Strength bar -->
                @if (newPwd.length > 0) {
                  <div class="strength-bar">
                    <div class="strength-segment" [class.active]="passwordStrength() >= 1" [class.weak]="passwordStrength() === 1" [class.medium]="passwordStrength() === 2" [class.strong]="passwordStrength() >= 3"></div>
                    <div class="strength-segment" [class.active]="passwordStrength() >= 2" [class.medium]="passwordStrength() === 2" [class.strong]="passwordStrength() >= 3"></div>
                    <div class="strength-segment" [class.active]="passwordStrength() >= 3" [class.strong]="passwordStrength() >= 3"></div>
                    <div class="strength-segment" [class.active]="passwordStrength() >= 4" [class.very-strong]="passwordStrength() >= 4"></div>
                  </div>
                  <span class="strength-label" [class]="'str-' + passwordStrength()">{{ strengthLabel() }}</span>
                }
              </div>
              <div class="pwd-field">
                <label class="field-label">CONFIRMER LE MOT DE PASSE</label>
                <div class="input-wrapper">
                  <input [type]="showConfirmPwd() ? 'text' : 'password'" [(ngModel)]="confirmPwd" class="field-input" placeholder="••••••••" />
                  <button class="eye-btn" (click)="showConfirmPwd.set(!showConfirmPwd())">
                    <mat-icon>{{ showConfirmPwd() ? 'visibility_off' : 'visibility' }}</mat-icon>
                  </button>
                </div>
                @if (confirmPwd.length > 0 && !passwordsMatch()) {
                  <span class="error-text">Les mots de passe ne correspondent pas</span>
                }
              </div>
              <button class="btn-primary full-width" [disabled]="!canUpdatePassword()">
                Mettre à jour le mot de passe
              </button>
            </div>
          </div>

          <!-- Card: Activité récente -->
          <div class="card">
            <div class="card-header">
              <h3 class="card-title">Activité récente</h3>
            </div>
            <div class="activity-list">
              @for (a of activities; track a.time) {
                <div class="activity-item">
                  <div class="activity-icon" [class]="'ai-' + a.type">
                    <mat-icon>{{ a.icon }}</mat-icon>
                  </div>
                  <div class="activity-body">
                    <p class="activity-title">{{ a.description }}</p>
                    <span class="activity-time">{{ a.time }}</span>
                  </div>
                </div>
              }
            </div>
          </div>
        </div>
      </div>

      <!-- DANGER ZONE -->
      <div class="danger-zone">
        <div class="dz-content">
          <div class="dz-text">
            <h4 class="dz-title">Déconnexion</h4>
            <p class="dz-subtitle">Vous serez redirigé vers la page de connexion.</p>
          </div>
          <button class="btn-danger" (click)="logout()">
            <mat-icon>logout</mat-icon>
            Se déconnecter
          </button>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profil-page {
      padding: 24px 32px;
      max-width: 1100px;
      margin: 0 auto;
    }

    /* HERO BANNER */
    .hero-banner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      min-height: 160px;
      background: linear-gradient(135deg, var(--color-primary) 0%, #1a6fa8 100%);
      border-radius: 16px;
      padding: 28px 32px;
      color: #fff;
    }
    .hero-left {
      display: flex;
      align-items: center;
      gap: 20px;
    }
    .hero-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.2);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 28px;
      font-weight: 700;
      color: #fff;
      flex-shrink: 0;
      border: 3px solid rgba(255, 255, 255, 0.3);
    }
    .hero-identity {
      display: flex;
      flex-direction: column;
      gap: 4px;
    }
    .hero-name {
      font-size: 24px;
      font-weight: 700;
      margin: 0;
      color: #fff;
    }
    .hero-meta {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 2px;
    }
    .hero-role-badge {
      background: rgba(255, 255, 255, 0.2);
      padding: 3px 10px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 600;
      color: #fff;
    }
    .hero-service {
      font-size: 14px;
      color: rgba(255, 255, 255, 0.85);
    }
    .hero-email {
      font-size: 13px;
      color: rgba(255, 255, 255, 0.7);
      margin: 2px 0 0;
    }
    .hero-right {
      align-self: flex-start;
    }
    .hero-last-login {
      font-size: 12px;
      color: rgba(255, 255, 255, 0.6);
    }

    /* BODY GRID */
    .body-grid {
      display: grid;
      grid-template-columns: 55% 45%;
      gap: 24px;
      margin-top: 24px;
    }

    /* CARDS */
    .card {
      background: #ffffff;
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
      padding: 24px;
      margin-bottom: 24px;
    }
    .card:last-child {
      margin-bottom: 0;
    }
    .card-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 20px;
      padding-bottom: 14px;
      border-bottom: 1px solid #f1f5f9;
    }
    .card-title {
      font-size: 15px;
      font-weight: 700;
      color: #0f172a;
      margin: 0;
    }

    /* GHOST BUTTON */
    .btn-ghost {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      background: transparent;
      border: 1px solid #e2e8f0;
      border-radius: 8px;
      padding: 6px 12px;
      font-size: 12px;
      font-weight: 600;
      color: #64748b;
      cursor: pointer;
      transition: all 0.2s;
    }
    .btn-ghost mat-icon {
      font-size: 16px;
      width: 16px;
      height: 16px;
    }
    .btn-ghost:hover {
      background: #f8fafc;
      border-color: #cbd5e1;
      color: #334155;
    }

    /* FIELDS GRID */
    .fields-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 18px;
    }
    .field-label {
      font-size: 11px;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      color: #64748b;
      font-weight: 600;
      display: block;
      margin-bottom: 4px;
    }
    .field-value {
      font-size: 14px;
      color: #0f172a;
      margin: 4px 0 0;
      font-weight: 500;
    }
    .field-value.mono {
      font-family: 'JetBrains Mono', 'Fira Code', monospace;
      letter-spacing: 0.02em;
    }
    .field-input {
      width: 100%;
      border: 1px solid #e2e8f0;
      border-radius: 8px;
      padding: 8px 12px;
      font-size: 13px;
      color: #0f172a;
      background: #f8fafc;
      transition: border-color 0.2s;
      box-sizing: border-box;
    }
    .field-input:focus {
      outline: none;
      border-color: var(--color-primary);
      background: #fff;
    }
    .role-chip {
      display: inline-block;
      background: #f0fdf4;
      color: #166534;
      padding: 3px 10px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 600;
    }

    /* EDIT ACTIONS */
    .edit-actions {
      display: flex;
      gap: 10px;
      margin-top: 20px;
      padding-top: 16px;
      border-top: 1px solid #f1f5f9;
    }

    /* BUTTONS */
    .btn-primary {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      background: var(--color-primary);
      color: #fff;
      border: none;
      border-radius: 8px;
      padding: 10px 20px;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      transition: opacity 0.2s;
    }
    .btn-primary:hover:not(:disabled) {
      opacity: 0.9;
    }
    .btn-primary:disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }
    .btn-primary.full-width {
      width: 100%;
      margin-top: 8px;
    }
    .btn-secondary {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: #f8fafc;
      color: #64748b;
      border: 1px solid #e2e8f0;
      border-radius: 8px;
      padding: 10px 20px;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.2s;
    }
    .btn-secondary:hover {
      background: #f1f5f9;
    }

    /* PREFERENCES */
    .pref-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 14px 0;
      border-bottom: 1px solid #f1f5f9;
    }
    .pref-row:last-child {
      border-bottom: none;
      padding-bottom: 0;
    }
    .pref-label {
      font-size: 14px;
      color: #334155;
      font-weight: 500;
    }
    .soon-badge {
      font-size: 11px;
      color: #94a3b8;
      font-weight: 400;
      font-style: italic;
    }
    .pref-select {
      border: 1px solid #e2e8f0;
      border-radius: 8px;
      padding: 6px 12px;
      font-size: 13px;
      color: #334155;
      background: #f8fafc;
      cursor: pointer;
    }
    .pref-select:focus {
      outline: none;
      border-color: var(--color-primary);
    }

    /* TOGGLE */
    .toggle {
      position: relative;
      display: block;
      width: 40px;
      height: 22px;
      cursor: pointer;
    }
    .toggle input {
      opacity: 0;
      width: 0;
      height: 0;
    }
    .toggle-track {
      position: absolute;
      inset: 0;
      background: #cbd5e1;
      border-radius: 11px;
      transition: background 0.3s;
    }
    .toggle-track::after {
      content: '';
      position: absolute;
      width: 16px;
      height: 16px;
      border-radius: 50%;
      background: #fff;
      top: 3px;
      left: 3px;
      transition: transform 0.3s;
      box-shadow: 0 1px 3px rgba(0,0,0,0.1);
    }
    .toggle input:checked ~ .toggle-track {
      background: var(--color-primary);
    }
    .toggle input:checked ~ .toggle-track::after {
      transform: translateX(18px);
    }
    .toggle.disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }

    /* PASSWORD FORM */
    .pwd-form {
      display: flex;
      flex-direction: column;
      gap: 16px;
    }
    .pwd-field {
      display: flex;
      flex-direction: column;
      gap: 6px;
    }
    .input-wrapper {
      position: relative;
      display: flex;
      align-items: center;
    }
    .input-wrapper .field-input {
      padding-right: 40px;
    }
    .eye-btn {
      position: absolute;
      right: 8px;
      background: none;
      border: none;
      cursor: pointer;
      color: #94a3b8;
      display: flex;
      align-items: center;
      padding: 4px;
      border-radius: 4px;
      transition: color 0.2s;
    }
    .eye-btn:hover {
      color: #64748b;
    }
    .eye-btn mat-icon {
      font-size: 18px;
      width: 18px;
      height: 18px;
    }

    /* STRENGTH BAR */
    .strength-bar {
      display: flex;
      gap: 4px;
      margin-top: 4px;
    }
    .strength-segment {
      flex: 1;
      height: 4px;
      border-radius: 2px;
      background: #e2e8f0;
      transition: background 0.3s;
    }
    .strength-segment.active.weak {
      background: #ef4444;
    }
    .strength-segment.active.medium {
      background: #f59e0b;
    }
    .strength-segment.active.strong {
      background: #22c55e;
    }
    .strength-segment.active.very-strong {
      background: #059669;
    }
    .strength-label {
      font-size: 11px;
      font-weight: 600;
      margin-top: 2px;
    }
    .str-1 { color: #ef4444; }
    .str-2 { color: #f59e0b; }
    .str-3 { color: #22c55e; }
    .str-4 { color: #059669; }

    /* ERROR TEXT */
    .error-text {
      font-size: 12px;
      color: #ef4444;
      font-weight: 500;
    }

    /* ACTIVITY */
    .activity-list {
      display: flex;
      flex-direction: column;
      gap: 14px;
    }
    .activity-item {
      display: flex;
      align-items: flex-start;
      gap: 12px;
    }
    .activity-icon {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }
    .activity-icon mat-icon {
      font-size: 16px;
      width: 16px;
      height: 16px;
    }
    .activity-icon.ai-login {
      background: rgba(20, 184, 166, 0.1);
      color: #0d9488;
    }
    .activity-icon.ai-edit {
      background: rgba(249, 115, 22, 0.1);
      color: #ea580c;
    }
    .activity-icon.ai-visibility {
      background: rgba(168, 85, 247, 0.1);
      color: #9333ea;
    }
    .activity-icon.ai-print {
      background: rgba(59, 130, 246, 0.1);
      color: #2563eb;
    }
    .activity-body {
      flex: 1;
      min-width: 0;
    }
    .activity-title {
      font-size: 13px;
      font-weight: 600;
      color: #1e293b;
      margin: 0;
    }
    .activity-time {
      font-size: 11px;
      color: #94a3b8;
      margin-top: 2px;
      display: block;
    }

    /* DANGER ZONE */
    .danger-zone {
      margin-top: 24px;
      background: rgba(239, 68, 68, 0.02);
      border: 1px solid #fecaca;
      border-left: 3px solid #ef4444;
      border-radius: 14px;
      padding: 20px 24px;
    }
    .dz-content {
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .dz-title {
      font-size: 15px;
      font-weight: 700;
      color: #dc2626;
      margin: 0;
    }
    .dz-subtitle {
      font-size: 13px;
      color: #64748b;
      margin: 4px 0 0;
    }
    .btn-danger {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: transparent;
      border: 1px solid #ef4444;
      color: #ef4444;
      border-radius: 8px;
      padding: 10px 18px;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.2s;
      white-space: nowrap;
    }
    .btn-danger mat-icon {
      font-size: 18px;
      width: 18px;
      height: 18px;
    }
    .btn-danger:hover {
      background: #fef2f2;
      border-color: #dc2626;
      color: #dc2626;
    }

    /* RESPONSIVE */
    @media (max-width: 900px) {
      .body-grid {
        grid-template-columns: 1fr;
      }
      .hero-banner {
        flex-direction: column;
        align-items: flex-start;
        gap: 16px;
      }
      .hero-right {
        align-self: flex-start;
      }
    }
  `]
})
export class ProfilComponent {
  private auth = inject(AuthService);
  private router = inject(Router);

  // State
  user = this.auth.currentUser;
  editMode = signal(false);
  showCurrentPwd = signal(false);
  showNewPwd = signal(false);
  showConfirmPwd = signal(false);
  notifications = signal(true);
  darkMode = signal(false);

  // Password fields
  currentPwd = '';
  newPwd = '';
  confirmPwd = '';

  // Edit fields
  editName = '';
  editEmail = '';
  editPhone = '';
  editSpeciality = '';
  editGrade = '';
  selectedLang = 'fr';

  // Last login time
  lastLoginTime = new Date().toLocaleTimeString('fr-FR', { hour: '2-digit', minute: '2-digit' });

  // Activities
  activities = [
    { icon: 'login', type: 'login', description: 'Connexion au système', time: "Aujourd'hui à " + new Date().toLocaleTimeString('fr-FR', { hour: '2-digit', minute: '2-digit' }) },
    { icon: 'edit', type: 'edit', description: 'Profil mis à jour', time: 'Hier à 16:42' },
    { icon: 'visibility', type: 'visibility', description: 'Dossier patient consulté', time: 'Hier à 14:15' },
    { icon: 'print', type: 'print', description: 'Ordonnance imprimée', time: '12/06/2025 à 09:30' },
    { icon: 'login', type: 'login', description: 'Connexion depuis un nouvel appareil', time: '11/06/2025 à 08:00' },
  ];

  // Computed
  initials = computed(() => {
    const u = this.user();
    const name = u?.name ?? u?.first_name ?? 'U';
    return name.split(' ').map((w: string) => w[0]).join('').toUpperCase().slice(0, 2);
  });

  serviceName = computed(() => {
    const u = this.user();
    return (u as any)?.service?.name ?? (u as any)?.services?.[0]?.name ?? '—';
  });

  showMedicalFields = computed(() => {
    const role = this.auth.getUserRole();
    const r = role.toLowerCase();
    return r === 'doctor' || r === 'chefservice';
  });

  passwordStrength = computed(() => {
    const pwd = this.newPwd;
    if (!pwd) return 0;
    let score = 0;
    if (pwd.length >= 6) score++;
    if (pwd.length >= 10) score++;
    if (/[A-Z]/.test(pwd) && /[a-z]/.test(pwd)) score++;
    if (/[0-9]/.test(pwd) && /[^A-Za-z0-9]/.test(pwd)) score++;
    return Math.min(score, 4);
  });

  passwordsMatch = computed(() => {
    return this.newPwd === this.confirmPwd;
  });

  canUpdatePassword = computed(() => {
    return this.currentPwd.length > 0
      && this.newPwd.length >= 6
      && this.confirmPwd.length > 0
      && this.passwordsMatch();
  });

  roleLabel(): string {
    const roleMap: Record<string, string> = {
      ChefService: 'Chef de Service',
      Doctor: 'Médecin',
      Admin: 'Administrateur',
      Pharmacy: 'Pharmacien',
      BDE: 'Bureau des entrées',
      Reception: 'Réception',
      LabTechnician: 'Laborantin',
      RadioTechnician: 'Radiologue',
    };
    const role = this.auth.getUserRole();
    return roleMap[role] ?? role ?? '—';
  }

  strengthLabel(): string {
    const labels = ['', 'Faible', 'Moyen', 'Fort', 'Très fort'];
    return labels[this.passwordStrength()] ?? '';
  }

  saveProfile(): void {
    // TODO: call API to save profile
    this.editMode.set(false);
  }

  logout(): void {
    this.auth.logout().subscribe(() => {
      this.router.navigate(['/login']);
    });
  }
}
