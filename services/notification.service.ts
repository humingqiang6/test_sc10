import { Injectable } from '@angular/core';

export interface Notification {
  id: number;
  title: string;
  message: string;
  type: 'info' | 'success' | 'warning' | 'error';
  timestamp: Date;
}

@Injectable({
  providedIn: 'root'
})
export class NotificationService {
  private notifications: Notification[] = [];

  constructor() { }

  showNotification(title: string, message: string, type: 'info' | 'success' | 'warning' | 'error' = 'info'): void {
    const notification: Notification = {
      id: this.notifications.length + 1,
      title,
      message,
      type,
      timestamp: new Date()
    };
    this.notifications.push(notification);
    
    // Exibe a notificação no console (em um app real, exibiria em uma UI)
    console.log(`${type.toUpperCase()}: ${title} - ${message}`);
  }

  getNotifications(): Notification[] {
    return this.notifications;
  }

  clearNotifications(): void {
    this.notifications = [];
  }

  removeNotification(id: number): boolean {
    const initialLength = this.notifications.length;
    this.notifications = this.notifications.filter(notification => notification.id !== id);
    return this.notifications.length < initialLength;
  }
}