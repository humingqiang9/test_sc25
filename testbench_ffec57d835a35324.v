// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench;
    
    // Testbench signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    
    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5ns
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t ns, Reset=1, D=%b, Q=%b", $time, d, q);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
        
        // Test data input
        d = 1;
        #20;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
        
        d = 0;
        #20;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
        
        d = 1;
        #20;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
        
        // Test reset functionality
        reset = 1;
        #10;
        $display("Time: %0t ns, Reset=1, D=%b, Q=%b", $time, d, q);
        
        // Release reset again
        reset = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
        
        // Finish simulation
        #20;
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns, CLK=%b, RESET=%b, D=%b, Q=%b", $time, clk, reset, d, q);
    end
    
endmodule