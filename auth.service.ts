import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() { }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de autenticación
    return new Observable(observer => {
      // Aquí iría la lógica real de autenticación con backend
      if (username && password) {
        const mockUser: User = {
          id: 1,
          username: username,
          email: `${username}@example.com`
        };
        this.currentUserSubject.next(mockUser);
        localStorage.setItem('currentUser', JSON.stringify(mockUser));
        observer.next(true);
        observer.complete();
      } else {
        observer.next(false);
        observer.complete();
      }
    });
  }

  logout(): void {
    this.currentUserSubject.next(null);
    localStorage.removeItem('currentUser');
  }

  isLoggedIn(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  checkToken(): boolean {
    const user = localStorage.getItem('currentUser');
    if (user) {
      const parsedUser = JSON.parse(user);
      this.currentUserSubject.next(parsedUser);
      return true;
    }
    return false;
  }
}