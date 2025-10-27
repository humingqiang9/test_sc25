// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with North-South and East-West traffic

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] ew_light   // East-West traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

    // State definitions
    parameter IDLE = 3'b000;
    parameter NS_GREEN = 3'b001;
    parameter NS_YELLOW = 3'b010;
    parameter EW_GREEN = 3'b011;
    parameter EW_YELLOW = 3'b100;
    
    // Timer values (assuming 1 second clock period for demonstration)
    // In a real implementation, these would correspond to longer time periods
    parameter NS_GREEN_TIME = 20;  // 20 seconds for North-South green
    parameter YELLOW_TIME = 5;     // 5 seconds for yellow
    parameter EW_GREEN_TIME = 20;  // 20 seconds for East-West green
    
    reg [4:0] current_state;
    reg [4:0] next_state;
    reg [7:0] timer;  // Timer to count seconds in each state
    reg [7:0] time_limit; // Time limit for current state
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 0;
        end else begin
            if (timer >= time_limit) begin
                current_state <= next_state;
                timer <= 0;
            end else begin
                timer <= timer + 1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            
            NS_GREEN: begin
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (timer >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (timer >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            default: next_state = IDLE;
        endcase
    end
    
    // Time limit assignment
    always @(*) begin
        case (current_state)
            NS_GREEN: time_limit = NS_GREEN_TIME;
            NS_YELLOW: time_limit = YELLOW_TIME;
            EW_GREEN: time_limit = EW_GREEN_TIME;
            EW_YELLOW: time_limit = YELLOW_TIME;
            default: time_limit = 0;
        endcase
    end
    
    // Output logic - set traffic lights based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // Green
                ew_light = 3'b100;  // Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b100;  // Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b001;  // Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b010;  // Yellow
            end
            default: begin  // IDLE state
                ns_light = 3'b100;  // Red
                ew_light = 3'b100;  // Red (both directions stop for safety)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1000 time units period (simulating 1 second real time)
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light, State Description");
        $monitor("%0t, NS=%b, EW=%b", $time, ns_light, ew_light);
        
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for a few cycles
        #50000;
        
        $finish;
    end
    
endmodule