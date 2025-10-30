// Módulo Verilog para un multiplexor 2:1
module mux2to1 (
    input wire sel,      // Selector
    input wire a,        // Entrada 0
    input wire b,        // Entrada 1
    output wire y        // Salida
);

    assign y = sel ? b : a;

endmodule