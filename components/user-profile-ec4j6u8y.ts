import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address?: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar">
        <div class="default-avatar" *ngIf="!user.avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <h2>{{ user.name }}</h2>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.address">
          <label>Address:</label>
          <span>{{ user.address }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.joinDate">
          <label>Member since:</label>
          <span>{{ user.joinDate | date }}</span>
        </div>
        
        <div class="bio" *ngIf="user.bio">
          <label>About:</label>
          <p>{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      font-weight: bold;
      margin: 0 auto 10px;
    }
    
    .profile-header h2 {
      margin: 10px 0 0 0;
      color: #333;
    }
    
    .profile-details {
      text-align: left;
    }
    
    .detail-item {
      margin-bottom: 15px;
      display: flex;
      flex-wrap: wrap;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      margin-right: 10px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
    }
    
    .bio label {
      font-weight: bold;
      color: #555;
    }
    
    .bio p {
      margin: 5px 0 0 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}