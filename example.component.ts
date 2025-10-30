import { Component } from '@angular/core';

@Component({
  selector: 'app-example',
  template: `
    <div>
      <h1>Exemplo de Componente Angular</h1>
      <p>{{ message }}</p>
      <button (click)="onClick()">Clique aqui</button>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
      text-align: center;
      background-color: #f0f0f0;
    }
    h1 {
      color: #333;
    }
    button {
      padding: 10px 20px;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
  `]
})
export class ExampleComponent {
  message: string = 'Bem-vindo ao componente Angular!';

  onClick() {
    this.message = 'Botão clicado!';
  }
}