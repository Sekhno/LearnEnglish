import { Routes } from '@angular/router';
import { authGuard } from './core/guards/auth.guard';

export const routes: Routes = [
  { path: '', redirectTo: '/dashboard', pathMatch: 'full' },
  {
    path: 'login',
    loadComponent: () => import('./features/auth/login/login.component').then(m => m.LoginComponent)
  },
  {
    path: 'register',
    loadComponent: () => import('./features/auth/register/register.component').then(m => m.RegisterComponent)
  },
  {
    path: 'dashboard',
    loadComponent: () => import('./features/dashboard/dashboard.component').then(m => m.DashboardComponent),
    canActivate: [authGuard]
  },
  {
    path: 'lessons/:slug',
    loadComponent: () => import('./features/lesson/lesson.component').then(m => m.LessonComponent),
    canActivate: [authGuard]
  },
  {
    path: 'vocabulary',
    loadComponent: () => import('./features/vocabulary/vocabulary.component').then(m => m.VocabularyComponent),
    canActivate: [authGuard]
  },
  {
    path: 'ai-practice',
    loadComponent: () => import('./features/ai-practice/ai-practice.component').then(m => m.AiPracticeComponent),
    canActivate: [authGuard]
  },
  { path: '**', redirectTo: '/dashboard' }
];
