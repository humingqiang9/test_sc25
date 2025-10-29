import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="container">
      <h1>User Profile Demo</h1>
      <app-user-profile [user]="userProfile"></app-user-profile>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
  `]
})
export class AppComponent {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/80',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating beautiful and functional user interfaces.',
    joinDate: new Date('2022-01-15'),
    location: 'San Francisco, CA'
  };
}