// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

// Testbench signals
reg clk;
reg reset;
reg d;
wire q;
wire q_bar;

// Instantiate the D-Flip-Flop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation - 10ns period
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns to get 10ns period
end

// Test sequence
initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=1
    d = 1;
    #20;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=0
    d = 0;
    #20;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=1 again
    d = 1;
    #20;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Apply reset again
    reset = 1;
    #10;
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset and test
    reset = 0;
    d = 0;
    #20;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    d = 1;
    #20;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // End simulation
    #20;
    $display("Test completed!");
    $finish;
end

// Monitor important signals
initial begin
    $monitor("Time: %0t ns, CLK=%b, Reset=%b, D=%b, Q=%b, Q_bar=%b", $time, clk, reset, d, q, q_bar);
end

endmodule