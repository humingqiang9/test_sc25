import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';

// Exemplo de componente
import { ExampleComponent } from './example.component';

// Exemplo de serviço
import { ExampleService } from './example.service';

@NgModule({
  declarations: [
    ExampleComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    ExampleService
  ],
  bootstrap: [ExampleComponent]
})
export class ExampleModule { }