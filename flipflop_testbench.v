// Testbench for D Flip-Flop
module tb_d_flipflop;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10 time unit period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    
    // Test reset again
    #10 reset = 1;
    #10 reset = 0;
    
    // Continue with more tests
    d = 1;
    #20 d = 0;
    #20 d = 1;
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
endmodule

// D Flip-Flop module (for reference)
module d_flipflop (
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