import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinedDate?: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'assets/default-avatar.png'" 
          [alt]="user.name" 
          class="avatar"
        />
        <h2 class="user-name">{{ user.name }}</h2>
        <p class="user-email">{{ user.email }}</p>
      </div>
      
      <div class="profile-details" *ngIf="user.bio || user.location">
        <p class="user-bio" *ngIf="user.bio">{{ user.bio }}</p>
        <p class="user-location" *ngIf="user.location">
          <span class="icon">📍</span> {{ user.location }}
        </p>
      </div>
      
      <div class="profile-footer" *ngIf="user.joinedDate">
        <small>Joined: {{ user.joinedDate | date:'MMMM yyyy' }}</small>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 0 auto;
      padding: 24px;
      border: 1px solid #e0e0e0;
      border-radius: 12px;
      background-color: #ffffff;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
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
      border: 3px solid #f0f0f0;
      margin-bottom: 12px;
    }

    .user-name {
      font-size: 1.5rem;
      font-weight: 600;
      color: #333;
      margin: 0 0 8px 0;
    }

    .user-email {
      font-size: 0.9rem;
      color: #666;
      margin: 0;
    }

    .profile-details {
      border-top: 1px solid #f0f0f0;
      padding-top: 16px;
      margin-top: 16px;
    }

    .user-bio {
      font-size: 0.95rem;
      color: #444;
      line-height: 1.5;
      margin: 0 0 12px 0;
    }

    .user-location {
      font-size: 0.9rem;
      color: #666;
      margin: 0;
    }

    .profile-footer {
      border-top: 1px solid #f0f0f0;
      padding-top: 12px;
      margin-top: 16px;
      text-align: center;
    }

    .profile-footer small {
      color: #999;
      font-size: 0.8rem;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}
