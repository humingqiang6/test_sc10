import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  template: `
    <app-header></app-header>
    <div class="container">
      <app-sidebar></app-sidebar>
      <main>
        <h1>Exemplo de Módulo Angular</h1>
        <p>Este é um componente principal que utiliza outros componentes e serviços.</p>
      </main>
    </div>
    <app-footer></app-footer>
  `,
  styleUrls: ['./app.component.css']
})
export class AppComponent {
  title = 'angular-module-example';
}