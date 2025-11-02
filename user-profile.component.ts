import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-card">
        <h3>{{ user.name }}</h3>
        <p><strong>ID:</strong> {{ user.id }}</p>
        <p><strong>Username:</strong> {{ user.username }}</p>
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        
        <div *ngIf="user.address" class="address-section">
          <h4>Address</h4>
          <p>{{ user.address.street }}, {{ user.address.suite }}</p>
          <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          <div *ngIf="user.address.geo" class="geo-coordinates">
            <p><strong>Coordinates:</strong> Lat: {{ user.address.geo.lat }}, Lng: {{ user.address.geo.lng }}</p>
          </div>
        </div>
        
        <div *ngIf="user.company" class="company-section">
          <h4>Company</h4>
          <p>{{ user.company.name }}</p>
          <div *ngIf="user.company.catchPhrase">
            <p><em>{{ user.company.catchPhrase }}</em></p>
          </div>
          <div *ngIf="user.company.bs">
            <p>{{ user.company.bs }}</p>
          </div>
        </div>
      </div>
    </div>
    <div *ngIf="!user" class="no-user">
      <p>No user data available</p>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-card h3 {
      margin-top: 0;
      color: #333;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .geo-coordinates {
      font-size: 0.9em;
      color: #666;
    }
    
    .no-user {
      text-align: center;
      padding: 40px;
      color: #666;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}