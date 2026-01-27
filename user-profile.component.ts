import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <img [src]="user.avatarUrl" alt="{{ user.name }}'s avatar" class="user-avatar" />
      <h2 class="user-name">{{ user.name }}</h2>
      <p class="user-email">{{ user.email }}</p>
      <p class="user-role">Role: {{ user.role }}</p>
      <p class="user-bio">{{ user.bio }}</p>
    </div>
  `,
  styles: [`
    .user-profile-container {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      max-width: 300px;
      margin: 16px;
      text-align: center;
    }
    .user-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
    }
    .user-name {
      font-size: 20px;
      margin: 8px 0;
    }
    .user-email {
      color: #666;
      margin: 4px 0;
    }
    .user-role {
      font-weight: bold;
      margin: 4px 0;
      color: #007bff;
    }
    .user-bio {
      font-size: 14px;
      color: #555;
      margin-top: 8px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: {
    name: string;
    email: string;
    role: string;
    bio: string;
    avatarUrl: string;
  };
}