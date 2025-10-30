import { Component } from '@angular/core';

@Component({
  selector: 'app-my-feature',
  template: `
    <div>
      <h2>My Feature Component</h2>
      <p>This is a sample component in the feature module.</p>
      <button (click)="onButtonClick()">Click Me</button>
      <p *ngIf="showMessage">Button was clicked!</p>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
      border: 1px solid #ccc;
      margin: 10px;
      border-radius: 4px;
    }
    button {
      padding: 8px 16px;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
  `]
})
export class MyFeatureComponent {
  showMessage = false;

  onButtonClick() {
    this.showMessage = true;
  }
}