// Exemplo de módulo Angular com componentes e serviços
import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

// Componentes
import { AppComponent } from './app.component';
import { HeaderComponent } from './header/header.component';
import { FooterComponent } from './footer/footer.component';
import { SidebarComponent } from './sidebar/sidebar.component';

// Serviços
import { DataService } from './services/data.service';
import { UserService } from './services/user.service';
import { NotificationService } from './services/notification.service';

@NgModule({
  declarations: [
    AppComponent,
    HeaderComponent,
    FooterComponent,
    SidebarComponent
  ],
  imports: [
    BrowserModule
  ],
  providers: [
    DataService,
    UserService,
    NotificationService
  ],
  bootstrap: [AppComponent]
})
export class AngularModule { }