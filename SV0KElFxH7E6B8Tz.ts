// Angular Module with Components and Services
import { NgModule, Component, Injectable } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';

// Service
@Injectable({
  providedIn: 'root'
})
export class RandomFeatureService {
  private items: string[] = ['Item 1', 'Item 2', 'Item 3'];
  
  getItems(): string[] {
    return [...this.items];
  }
  
  addItem(item: string): void {
    this.items.push(item);
  }
  
  removeItem(index: number): void {
    if (index >= 0 && index < this.items.length) {
      this.items.splice(index, 1);
    }
  }
}

// Component
@Component({
  selector: 'app-random-feature',
  template: `
    <div class="container">
      <h2>Random Feature Component</h2>
      <ul>
        <li *ngFor="let item of items; let i = index">
          {{ item }}
          <button (click)="removeItem(i)">Remove</button>
        </li>
      </ul>
      <div>
        <input #itemInput type="text" placeholder="Enter new item">
        <button (click)="addItem(itemInput.value); itemInput.value=''">Add Item</button>
      </div>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 4px;
      max-width: 400px;
    }
    ul {
      list-style-type: none;
      padding: 0;
    }
    li {
      padding: 8px;
      margin: 4px 0;
      background-color: #f5f5f5;
      display: flex;
      justify-content: space-between;
    }
    button {
      background-color: #ff4444;
      color: white;
      border: none;
      padding: 4px 8px;
      border-radius: 3px;
      cursor: pointer;
    }
    input {
      padding: 6px;
      margin-right: 8px;
      border: 1px solid #ccc;
      border-radius: 3px;
    }
  `]
})
export class RandomFeatureComponent {
  items: string[] = [];
  
  constructor(private randomService: RandomFeatureService) {}
  
  ngOnInit(): void {
    this.items = this.randomService.getItems();
  }
  
  addItem(item: string): void {
    if (item.trim()) {
      this.randomService.addItem(item.trim());
      this.items = this.randomService.getItems();
    }
  }
  
  removeItem(index: number): void {
    this.randomService.removeItem(index);
    this.items = this.randomService.getItems();
  }
}

// Module
@NgModule({
  declarations: [
    RandomFeatureComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    RandomFeatureService
  ],
  exports: [
    RandomFeatureComponent
  ]
})
export class RandomFeatureModule { }

// App Component for demonstration
@Component({
  selector: 'app-root',
  template: `
    <div style="padding: 20px;">
      <h1>Angular App with Random Feature Module</h1>
      <app-random-feature></app-random-feature>
    </div>
  `
})
export class AppComponent { }

// App Module
@NgModule({
  declarations: [
    AppComponent,
    RandomFeatureComponent
  ],
  imports: [
    BrowserModule,
    RandomFeatureModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class MainAppModule { }