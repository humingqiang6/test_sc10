// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module dff_testbench;

    // D-Flip-Flop inputs and outputs
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D-Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test sequence
        #20 d = 1;     // Set D to 1
        #20 d = 0;     // Set D to 0
        #20 d = 1;     // Set D to 1
        #20 d = 0;     // Set D to 0
        
        // Test reset functionality
        #10 reset = 1; // Reset the flip-flop
        #20 reset = 0; // Release reset
        
        // Continue with more data
        #20 d = 1;
        #20 d = 0;
        #60 $finish;   // End simulation after 60ns
    end

    // Monitor the signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
                 $time, reset, d, q, q_bar);
    end

    // Dump file for waveform viewing
    initial begin
        $dumpfile("dff_testbench.vcd");
        $dumpvars(0, dff_testbench);
    end

endmodule

// D-Flip-Flop module implementation (for reference/testing)
module d_flip_flop (
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule