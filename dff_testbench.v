// Testbench for D-Flipflop
module dff_testbench;

    // D-Flipflop inputs and outputs
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D-Flipflop module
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
        forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #15;
        reset = 0;
        
        // Test different input combinations
        #10 d = 1;  // Set D to 1
        #20 d = 0;  // Set D to 0
        #10 d = 1;  // Set D to 1
        #20 d = 0;  // Set D to 0
        
        // Test reset functionality
        #10 reset = 1;  // Apply reset
        #10 reset = 0;  // Remove reset
        #10 d = 1;      // Set D to 1 after reset
        
        // Finish simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t ns, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule

// D-Flipflop module definition
module dff(clk, reset, d, q, q_bar);
    input clk, reset, d;
    output reg q;
    output q_bar;
    
    assign q_bar = ~q;
    
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end
endmodule