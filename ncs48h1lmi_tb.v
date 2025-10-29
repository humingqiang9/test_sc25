// Testbench for D-flipflop module
module d_flipflop_tb;

    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D-flipflop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit clock period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input values
        #10 d = 1;    // Set D to 1
        #10 d = 0;    // Set D to 0
        #10 d = 1;    // Set D to 1
        #10 d = 1;    // Keep D at 1
        #10 d = 0;    // Set D to 0
        
        // Test reset
        #10 reset = 1; // Reset the flip-flop
        #10 reset = 0; // Remove reset
        
        // Test more inputs
        #10 d = 1;
        #10 d = 0;
        
        // End simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule