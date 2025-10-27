// Testbench for D Flip-Flop
`timescale 1ns/1ps

module test_d_flip_flop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz clock)
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t - After reset: q = %b, q_bar = %b", $time, q, q_bar);
        
        // Release reset and test different inputs
        reset = 0;
        
        // Test input d = 0
        d = 0;
        #15;
        $display("Time: %0t - d = 0, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test input d = 1
        d = 1;
        #15;
        $display("Time: %0t - d = 1, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test input d = 0 again
        d = 0;
        #15;
        $display("Time: %0t - d = 0, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test input d = 1 again
        d = 1;
        #15;
        $display("Time: %0t - d = 1, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | clk = %b, reset = %b, d = %b, q = %b, q_bar = %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule