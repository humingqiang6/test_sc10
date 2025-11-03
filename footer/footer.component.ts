import { Component } from '@angular/core';

@Component({
  selector: 'app-footer',
  template: `
    <footer>
      <p>&copy; 2025 Exemplo de Módulo Angular. Todos os direitos reservados.</p>
    </footer>
  `,
  styleUrls: ['./footer.component.css']
})
export class FooterComponent {
  constructor() { }
}