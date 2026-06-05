// Testbench for square drawer controller datapath.
module square_drawer_datapath_tb ();

	// port definitions
	logic clk, copy_inputs, incr_y0;
	logic [10:0] x0, x1, y0, y1; // data in
	logic y0c_geq_y1c;
	logic [10:0] x0c, x1c, y0c, y1c; // copies of data in
	
	// module instantiation with ports
	square_drawer_datapath dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		copy_inputs = 0; incr_y0 = 0; x0 = 11'd2; x1 = 11'd234; y0 = 11'd4; y1 = 11'd420; @(posedge clk);
		copy_inputs = 1;																						 @(posedge clk);
		copy_inputs = 0;																						 @(posedge clk);
		for (int i = 0; i < 418; i++) begin
			incr_y0 = 1; @(posedge clk);
		end
		$stop;
	end  // initial
	
endmodule  // square_drawer_datapath_tb