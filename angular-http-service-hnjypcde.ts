import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  // Define your API response interface here
  data?: any;
  message?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request method
   * @param endpoint - API endpoint to call
   * @returns Observable of the API response
   */
  getData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * POST request method
   * @param endpoint - API endpoint to call
   * @param body - Request body
   * @returns Observable of the API response
   */
  postData<T = ApiResponse>(endpoint: string, body: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, body, { headers });
  }

  /**
   * PUT request method
   * @param endpoint - API endpoint to call
   * @param body - Request body
   * @returns Observable of the API response
   */
  putData<T = ApiResponse>(endpoint: string, body: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, body, { headers });
  }

  /**
   * DELETE request method
   * @param endpoint - API endpoint to call
   * @returns Observable of the API response
   */
  deleteData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}