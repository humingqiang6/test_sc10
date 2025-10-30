import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  template: `
    <div style="padding: 20px;">
      <h1>Angular App with Feature Module</h1>
      <app-my-feature></app-my-feature>
    </div>
  `,
  styles: [`
    h1 {
      color: #333;
      text-align: center;
    }
  `]
})
export class AppComponent {
  title = 'angular-app';
}