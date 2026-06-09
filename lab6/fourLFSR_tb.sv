// Test bench for fourLFSR
module fourLFSR_tb ();
	logic clk, reset;
	logic [3:0] out;

	fourLFSR dut (.clk, .reset, .out);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 clk <= 0;
	 forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	// Set up the inputs to the design. Each line is a clock cycle.
   initial begin
    // Defining ALL input signals at t = 0 will avoid red (undefined) signals
    // in your simulation.
    reset <= 1; 			@(posedge clk);
	 reset <= 0;			@(posedge clk);
	 for (int i = 0; i < 19; i++) begin
								@(posedge clk);
	 end
    $stop;  // pause the simulation
  end
	endmodule  // fourLFSR_tb