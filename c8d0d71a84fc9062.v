// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, and Green lights
// The system has a pedestrian button input to request crossing

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    input wire pedestrian,    // Pedestrian button (active high)
    output reg [2:0] ns_light, // North-South traffic light (R=2'b10, Y=2'b01, G=2'b00)
    output reg [2:0] ew_light  // East-West traffic light (R=2'b10, Y=2'b01, G=2'b00)
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN    = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW   = 3'b001,  // North-South Yellow, East-West Red
        EW_RED_WAIT = 3'b010,  // East-West Red (before green), North-South Red (transition)
        EW_GREEN    = 3'b011,  // East-West Green, North-South Red
        EW_YELLOW   = 3'b100,  // East-West Yellow, North-South Red
        NS_RED_WAIT = 3'b101   // North-South Red (before green), East-West Red (transition)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control (assuming 1 second per count at 1Hz clock)
    reg [19:0] counter;
    parameter NS_GREEN_TIME = 20'd5;    // 5 seconds for NS Green
    parameter NS_YELLOW_TIME = 20'd3;   // 3 seconds for NS Yellow
    parameter EW_GREEN_TIME = 20'd5;    // 5 seconds for EW Green
    parameter EW_YELLOW_TIME = 20'd3;   // 3 seconds for EW Yellow
    parameter TRANSITION_TIME = 20'd2;  // 2 seconds for both directions red during transition

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 20'b0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 20'b0;  // Reset counter when state changes
            end else begin
                counter <= counter + 1;  // Increment counter each cycle
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME - 1 || pedestrian) begin
                    next_state = NS_YELLOW;
                end else begin
                    next_state = NS_GREEN;
                end
            end
            
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME - 1) begin
                    next_state = EW_RED_WAIT;
                end else begin
                    next_state = NS_YELLOW;
                end
            end
            
            EW_RED_WAIT: begin
                if (counter >= TRANSITION_TIME - 1) begin
                    next_state = EW_GREEN;
                end else begin
                    next_state = EW_RED_WAIT;
                end
            end
            
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME - 1 || pedestrian) begin
                    next_state = EW_YELLOW;
                end else begin
                    next_state = EW_GREEN;
                end
            end
            
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME - 1) begin
                    next_state = NS_RED_WAIT;
                end else begin
                    next_state = EW_YELLOW;
                end
            end
            
            NS_RED_WAIT: begin
                if (counter >= TRANSITION_TIME - 1) begin
                    next_state = NS_GREEN;
                end else begin
                    next_state = NS_RED_WAIT;
                end
            end
            
            default: next_state = NS_GREEN;
        endcase
    end

    // Output logic - assign light values based on current state
    // Using 3-bit encoding: [Red, Yellow, Green]
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green (Red=0, Yellow=0, Green=1)
                ew_light = 3'b100;  // EW Red (Red=1, Yellow=0, Green=0)
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow (Red=0, Yellow=1, Green=0)
                ew_light = 3'b100;  // EW Red (Red=1, Yellow=0, Green=0)
            end
            EW_RED_WAIT: begin
                ns_light = 3'b100;  // NS Red (Red=1, Yellow=0, Green=0)
                ew_light = 3'b100;  // EW Red (Red=1, Yellow=0, Green=0)
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red (Red=1, Yellow=0, Green=0)
                ew_light = 3'b001;  // EW Green (Red=0, Yellow=0, Green=1)
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red (Red=1, Yellow=0, Green=0)
                ew_light = 3'b010;  // EW Yellow (Red=0, Yellow=1, Green=0)
            end
            NS_RED_WAIT: begin
                ns_light = 3'b100;  // NS Red (Red=1, Yellow=0, Green=0)
                ew_light = 3'b100;  // EW Red (Red=1, Yellow=0, Green=0)
            end
            default: begin
                ns_light = 3'b100;  // NS Red (Red=1, Yellow=0, Green=0)
                ew_light = 3'b100;  // EW Red (Red=1, Yellow=0, Green=0)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian(pedestrian),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock (1ms period)
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian = 0;
        #1000;
        reset = 0;
        #1000;
        
        // Let it run normally for a while
        #10000;
        
        // Press pedestrian button
        pedestrian = 1;
        #100;
        pedestrian = 0;
        #15000;
        
        // End simulation
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS: %b | EW: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state.name);
    end
    
endmodule