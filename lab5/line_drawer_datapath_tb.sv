// Testbench for line_drawer_datapath
module line_drawer_datapath_tb ();

	logic clk;
	logic [10:0] x0, x1, y0, y1; // data in
	logic swap_axis, swap_values, Initialize, y_step_1, y_step_neg1, write_pixels_swapped,
					write_pixels, update_error, incr_x; // control signals
	logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1;
	logic [10:0] draw_x, draw_y; // data out
	
	line_drawer_datapath dut (.*);
	
	// self explanatory array name (jk, it actually makes managing the inputs easier)
	logic [8:0] make_easy;
	assign swap_axis = make_easy[0];
	assign swap_values = make_easy[1];
	assign Initialize = make_easy[2];
	assign y_step_1 = make_easy[3];
	assign y_step_neg1 = make_easy[4];
	assign write_pixels_swapped = make_easy[5];
	assign write_pixels = make_easy[6];
	assign update_error = make_easy[7];
	assign incr_x = make_easy[8];
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		x0 = 11'b01010101010; x1 = 11'b10101010101; y0 = 11'b00001111000; y1 = 11'b11110000111; // data in
		// test in the following order: (nothing enabled), swap_axis, swap_values, Initialize, y_step_1, y_step_neg1, write_pixels_swapped, write_pixels, update_error, incr_x
		make_easy = 0; @(posedge clk);
							@(posedge clk);
		for (int i = 1; i < 1024; i *= 2) begin
			make_easy = i; @(posedge clk);
								@(posedge clk);
		end
		make_easy = 8'b00000011; @(posedge clk);  // swap axis and values simultaneously
										 @(posedge clk);
		make_easy = 8'b11000000; @(posedge clk);  // update error and incr x simulaneously
										 @(posedge clk);
		$stop;
	end
endmodule  // line_drawer_datapath_tb