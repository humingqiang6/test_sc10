import { Component } from '@angular/core';

@Component({
  selector: 'app-sidebar',
  template: `
    <aside>
      <h3>Menu Lateral</h3>
      <ul>
        <li><a routerLink="/dashboard">Dashboard</a></li>
        <li><a routerLink="/profile">Perfil</a></li>
        <li><a routerLink="/settings">Configurações</a></li>
      </ul>
    </aside>
  `,
  styleUrls: ['./sidebar.component.css']
})
export class SidebarComponent {
  constructor() { }
}