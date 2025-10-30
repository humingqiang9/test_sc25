// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire A,      // Entrada 0
    input wire B,      // Entrada 1
    input wire SEL,    // Seleccionador
    output wire Y      // Salida
);

    // Implementación del multiplexor 2:1
    assign Y = SEL ? B : A;

endmodule