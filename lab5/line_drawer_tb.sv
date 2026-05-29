// Testbench for line_drawer module
// Take a hardcoded input
module line_drawer_tb ();

	// inputs
	logic clk, reset, start;
	logic [10:0]	x0, y0, x1, y1;
	// outputs
	logic ready, write, done;
	logic [10:0]	draw_x, draw_y;
>>>>>>> working-line-drawer
	
	// module instantiation
	line_drawer dut (.*);
	
	// clock
	initial clk = 1;
   always #50 clk = ~clk;
	
	// test cases
	initial begin
		reset = 1; start = 0; x0 = 11'b00000000000; y0 = 11'b00000000000; x1 = 11'b00000000000; y1 = 11'b00000000000; @(posedge clk);
		
		// reset = 0; x0 = 11'd120; y0 = 11'd240; x1 = 11'd520; y1 = 11'd240; @(posedge clk); // Horizontal line
		reset = 0; x0 = 11'd320; y0 = 11'd40;  x1 = 11'd320; y1 = 11'd440; @(posedge clk); // Vertical line
		// reset = 0; x0 = 11'd220; y0 = 11'd67;  x1 = 11'd420; y1 = 11'd413; @(posedge clk); // Steep negative slope
		// reset = 0; x0 = 11'd147; y0 = 11'd140; x1 = 11'd493; y1 = 11'd340; @(posedge clk); // Gradual negative slope
		// reset = 0; x0 = 11'd220; y0 = 11'd413; x1 = 11'd420; y1 = 11'd67;  @(posedge clk); // Steep positive slope
		// reset = 0; x0 = 11'd147; y0 = 11'd340; x1 = 11'd493; y1 = 11'd140; @(posedge clk); // Gradual positive slope 

		start = 1; @(posedge clk); // start ASMD
		start = 0;
		
		wait(done); // Wait until it's finished
		repeat(2) @(posedge clk);
		$stop;
	end // initial

endmodule  // line_drawer_tb
