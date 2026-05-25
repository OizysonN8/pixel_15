// Testbench for line_drawer module
// Take a hardcoded input
module line_drawer_tb ();

	// inputs
	logic clk, reset, start;
	logic [10:0]	x0, y0, x1, y1;
	// outputs
	logic ready, write, done;
	logic [10:0]	draw_x, draw_y;
	
	line_drawer dut (.*);
	
	// clock
	initial clk = 1;
   always #50 clk = ~clk;
	
	// test cases
	initial begin
		reset = 1; start = 0; x0 = 11'b00000000000; y0 = 11'b00000000000; x1 = 11'b00000000000; y1 = 11'b00000000000; @(posedge clk);
		reset = 0; x0 = 11'd220; y0 = 11'd413; x1 = 11'd420; y1 = 11'd67;  @(posedge clk);
		start = 1; @(posedge clk); // start ASMD
		start = 0;
		
		wait(done); // Wait until it's finished
		repeat(5) @(posedge clk);
		$stop;
	end // initial

endmodule  // line_drawer_tb