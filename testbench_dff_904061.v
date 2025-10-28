// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;

  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;

  // Instantiate the D Flip-Flop module
  dff dff_inst (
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

  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Reset the flip-flop
    #10;
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=0
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=1
    d = 1;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=0 again
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D=1 again
    d = 1;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test reset functionality
    reset = 1;
    @(posedge clk);
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset and check behavior
    reset = 0;
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, After reset release, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // End simulation
    #20;
    $finish;
  end

  // Monitor important signals
  initial begin
    $monitor("Time: %0t ns, CLK=%b, RESET=%b, D=%b, Q=%b, Q_bar=%b", $time, clk, reset, d, q, q_bar);
  end

endmodule