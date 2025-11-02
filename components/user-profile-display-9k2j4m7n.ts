import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  username: string;
  website: string;
  company: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile-display',
  template: `
    <div class="profile-card">
      <div class="profile-header">
        <div class="profile-icon">
          {{ user.name.charAt(0) }}
        </div>
        <h1>{{ user.name }}</h1>
        <p class="username">@{{ user.username }}</p>
      </div>
      
      <div class="profile-content">
        <section class="contact-info">
          <h3>Contact Information</h3>
          <div class="info-item">
            <span class="label">Email:</span>
            <span class="value">{{ user.email }}</span>
          </div>
          <div class="info-item">
            <span class="label">Phone:</span>
            <span class="value">{{ user.phone }}</span>
          </div>
          <div class="info-item">
            <span class="label">Website:</span>
            <span class="value">{{ user.website }}</span>
          </div>
        </section>
        
        <section class="address-info">
          <h3>Address</h3>
          <div class="info-item">
            <span class="label">Street:</span>
            <span class="value">{{ user.address.street }}, {{ user.address.suite }}</span>
          </div>
          <div class="info-item">
            <span class="label">City:</span>
            <span class="value">{{ user.address.city }} {{ user.address.zipcode }}</span>
          </div>
          <div class="info-item">
            <span class="label">Coordinates:</span>
            <span class="value">Lat: {{ user.address.geo.lat }}, Lng: {{ user.address.geo.lng }}</span>
          </div>
        </section>
        
        <section class="company-info">
          <h3>Company</h3>
          <div class="info-item">
            <span class="label">Name:</span>
            <span class="value">{{ user.company.name }}</span>
          </div>
          <div class="info-item">
            <span class="label">Catchphrase:</span>
            <span class="value">{{ user.company.catchPhrase }}</span>
          </div>
          <div class="info-item">
            <span class="label">Business:</span>
            <span class="value">{{ user.company.bs }}</span>
          </div>
        </section>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      max-width: 600px;
      margin: 20px auto;
      background: white;
      border-radius: 12px;
      box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
      overflow: hidden;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      padding: 30px 20px;
      text-align: center;
    }
    
    .profile-icon {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.2);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      margin: 0 auto 15px;
    }
    
    .profile-header h1 {
      margin: 10px 0 5px 0;
      font-size: 24px;
    }
    
    .username {
      opacity: 0.9;
      font-style: italic;
      margin: 0;
    }
    
    .profile-content {
      padding: 25px;
    }
    
    h3 {
      color: #333;
      border-bottom: 2px solid #f0f0f0;
      padding-bottom: 8px;
      margin-top: 25px;
    }
    
    h3:first-child {
      margin-top: 0;
    }
    
    .info-item {
      display: flex;
      padding: 10px 0;
      border-bottom: 1px solid #f5f5f5;
    }
    
    .label {
      font-weight: bold;
      color: #555;
      min-width: 120px;
      flex-shrink: 0;
    }
    
    .value {
      color: #333;
      flex: 1;
    }
  `]
})
export class UserProfileDisplayComponent {
  @Input() user!: UserProfile;
}