import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { MyFeatureComponent } from './my-feature.component';
import { MyFeatureService } from './my-feature.service';

@NgModule({
  declarations: [
    MyFeatureComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    MyFeatureService
  ],
  exports: [
    MyFeatureComponent
  ]
})
export class MyFeatureModule { }