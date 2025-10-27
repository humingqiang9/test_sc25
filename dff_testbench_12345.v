// Тестовая плата для D-триггера
`timescale 1ns/1ps

module dff_testbench();
  
  // Объявление сигналов
  reg clk;
  reg rst;
  reg d;
  wire q;
  wire q_bar;
  
  // Создание экземпляра тестируемого модуля (предполагаем, что модуль d_flipflop существует)
  d_flipflop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Тактовый сигнал с периодом 10 нс
  end
  
  // Тестирование
  initial begin
    // Инициализация сигналов
    rst = 1;
    d = 0;
    
    // Сброс
    #15;
    rst = 0;
    
    // Тестовые векторы
    #10 d = 1;     // Установка D в 1
    #20 d = 0;     // Установка D в 0
    #20 d = 1;     // Установка D в 1
    #20 d = 0;     // Установка D в 0
    
    // Дополнительные тесты
    #10 rst = 1;   // Асинхронный сброс
    #15 rst = 0;
    #10 d = 1;
    #20 d = 0;
    
    // Завершение симуляции
    #30 $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b RST: %b D: %b Q: %b Q_BAR: %b", 
             $time, clk, rst, d, q, q_bar);
  end
  
endmodule