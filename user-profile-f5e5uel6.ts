import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          alt="{{user.name}}'s avatar" 
          class="avatar"
          (error)="onImageError($event)"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h2 class="user-name">{{ user.name }}</h2>
          <p class="user-email">{{ user.email }}</p>
          <p class="user-location" *ngIf="user.location">{{ user.location }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="bio-section" *ngIf="user.bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="join-date-section">
          <h3>Member since</h3>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .user-info .user-name {
      margin: 0 0 5px 0;
      font-size: 24px;
      color: #333;
    }
    
    .user-info .user-email {
      margin: 0 0 5px 0;
      color: #666;
      font-size: 16px;
    }
    
    .user-info .user-location {
      margin: 0;
      color: #888;
      font-size: 14px;
    }
    
    .profile-details h3 {
      margin: 10px 0 5px 0;
      color: #555;
      font-size: 18px;
    }
    
    .profile-details p {
      margin: 5px 0;
      color: #666;
      line-height: 1.5;
    }
    
    .bio-section, .join-date-section {
      margin-top: 15px;
    }
  `]
})
export class UserProfileF5e5uel6Component {
  @Input() user!: UserProfile;
  
  onImageError(event: any) {
    // Set a default avatar if the image fails to load
    event.target.src = 'https://via.placeholder.com/80x80/007bff/ffffff?text=U';
  }
}