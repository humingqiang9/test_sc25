import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" alt="{{userProfile.firstName}} {{userProfile.lastName}}" class="avatar">
        <div class="user-info">
          <h1>{{userProfile.firstName}} {{userProfile.lastName}}</h1>
          <p class="email">{{userProfile.email}}</p>
          <p class="status" [class.active]="userProfile.isActive" [class.inactive]="!userProfile.isActive">
            {{userProfile.isActive ? 'Active' : 'Inactive'}}
          </p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{userProfile.phone}}</span>
        </div>
        
        <div class="detail-item">
          <label>Address:</label>
          <span>{{userProfile.address}}</span>
        </div>
        
        <div class="detail-item">
          <label>Member Since:</label>
          <span>{{userProfile.joinDate | date}}</span>
        </div>
        
        <div class="detail-item bio-section">
          <label>Bio:</label>
          <p>{{userProfile.bio}}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 8px 0;
    }
    
    .status {
      padding: 4px 8px;
      border-radius: 4px;
      font-size: 0.9em;
      font-weight: bold;
    }
    
    .status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      display: flex;
      flex-direction: column;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      margin-bottom: 4px;
    }
    
    .detail-item span, .detail-item p {
      color: #333;
      margin: 0;
    }
    
    .bio-section p {
      line-height: 1.5;
      margin: 0;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    avatar: 'https://via.placeholder.com/100x100/4285f4/ffffff?text=JD',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}