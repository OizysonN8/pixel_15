module square_drawer_tb ();

	logic clk, reset, start; // external inputs
	logic [10:0]	x0, y0, x1, y1; // data in
	logic ready, write, done; // status signals
	logic [10:0]	draw_x, draw_y; // data out
	
	square_drawer dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		reset = 1; start = 0; x0 = 11'd2; x1 = 11'd20; y0 = 11'd4; y1 = 11'd40; @(posedge clk);
		reset = 0;  start = 1;																	@(posedge clk);
		wait(done);
		$stop;
	end
	
endmodule  // square_drawer_tb