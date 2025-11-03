// Тестовая плата для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  
  // Создание экземпляра тестируемого модуля
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Тактовый сигнал с периодом 10
  end
  
  // Тестовые векторы
  initial begin
    // Инициализация сигналов
    reset = 1;
    d = 0;
    
    // Ждем несколько тактов
    #15;
    
    // Снимаем сброс
    reset = 0;
    
    // Тестируем разные значения на входе D
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;
    d = 0; #10;
    
    // Тестируем сброс
    reset = 1; #10;
    reset = 0; d = 1; #10;
    
    // Завершаем симуляцию
    $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b", $time, clk, reset, d, q);
  end
  
endmodule

// Пример D-триггера для тестирования
module dff (
  input clk,
  input reset,
  input d,
  output reg q
);

  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end
  
endmodule