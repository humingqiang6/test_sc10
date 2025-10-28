// Testbench for D Flip-Flop
`timescale 1ns/1ps

module tb_d_flipflop();
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Instantiate the D flip-flop module
  // Note: This assumes a D flip-flop module with clock, reset, D input, and Q/Q_bar outputs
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
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #15;
    
    // Deassert reset
    reset = 0;
    
    // Apply test vectors
    #10 d = 1;      // Set D to 1
    #20 d = 0;      // Set D to 0
    #20 d = 1;      // Set D to 1
    #20 d = 0;      // Set D to 0
    #20 d = 1;      // Set D to 1
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b RESET: %b D: %b | Q: %b Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule