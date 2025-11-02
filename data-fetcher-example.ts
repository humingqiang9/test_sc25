// Example usage of the ApiService
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { ApiService } from './angular-http-service'; // Adjust the import path as needed

export interface User {
  id: number;
  name: string;
  email: string;
}

export interface Post {
  id: number;
  title: string;
  body: string;
  userId: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetcherService {
  constructor(private apiService: ApiService) {
    // Configure the API service with a base URL
    this.apiService.configure({
      baseUrl: 'https://jsonplaceholder.typicode.com'
    });
  }

  // Example method to fetch users
  getUsers(): Observable<User[]> {
    return this.apiService.get<User[]>('users');
  }

  // Example method to fetch a specific user
  getUser(id: number): Observable<User> {
    return this.apiService.get<User>(`users/${id}`);
  }

  // Example method to fetch posts
  getPosts(): Observable<Post[]> {
    return this.apiService.get<Post[]>('posts');
  }

  // Example method to create a new post
  createPost(postData: Partial<Post>): Observable<Post> {
    return this.apiService.post<Post>('posts', postData);
  }

  // Example method to update a post
  updatePost(id: number, postData: Partial<Post>): Observable<Post> {
    return this.apiService.put<Post>(`posts/${id}`, postData);
  }

  // Example method to delete a post
  deletePost(id: number): Observable<any> {
    return this.apiService.delete(`posts/${id}`);
  }
}