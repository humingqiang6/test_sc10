// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;

  // Instantiate the D Flip-Flop module
  // Assuming the DFF module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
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
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #10;
    d = 1;  // Set D to 1
    #10;
    d = 0;  // Set D to 0
    #10;
    d = 1;  // Set D to 1 again
    #10;
    d = 0;  // Set D to 0 again
    
    // Test during reset
    #10;
    reset = 1;  // Apply reset
    d = 1;      // Even if D is 1, output should be reset
    #10;
    reset = 0;  // Remove reset
    #10;
    
    // More tests
    d = 1;
    #10;
    d = 0;
    #10;
    
    // End simulation
    #20;
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time: %0t ns | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, reset, d, q, q_bar);
  end

endmodule