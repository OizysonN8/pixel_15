// Testbench for line_drawer_datapath
module line_drawer_datapath_tb ();

	logic clk;
	logic [10:0] x0, x1, y0, y1; // data in
	logic copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1, init_xy, init_xy_swapped,
		   update_error, incr_x; // control signals
	logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1; // status signals
	logic [10:0] x, y; // data out
	
	line_drawer_datapath dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		x0 = 11'b00000110010; x1 = 11'b01001011000; y0 = 11'b00000110010; y1 = 11'b01001011000; // data in (50,50) -> (600, 600)
		{copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1, init_xy, init_xy_swapped,
		 update_error, incr_x} <= 10'b0000000000; // initialize all control signals to 0.
		 @(posedge clk);
		 
		 // S_Start
		 copy_inputs <= 1;
		 @(posedge clk);
		 
		 // S_Swap
		 copy_inputs <= 0;
		 if (is_steep)
			swap_axis <= 1;
		 if (x0_gt_x1)
			swap_values <= 1;
		 @(posedge clk);
		 
		 // S_Init
		 swap_axis <= 0; swap_values <= 0; initialize <= 1;
		 if (y0_lt_y1) 
			y_step_1 <= 1;
		 else
			y_step_neg1 <= 1;
		 if (is_steep)
			init_xy_swapped <= 1;
		 else
			init_xy <= 1;
		 @(posedge clk);
		 
		 do begin
			 // S_Write
			 {initialize,y_step_1, y_step_neg1, init_xy, init_xy_swapped, incr_x, update_error} = 5'b0000000;
			 // Deassert all signals from prev state
			 @(posedge clk); 
			 
			 // S_Incr
			 if (error_ge_0)
				update_error <= 1;
			 incr_x <= 1;
			 @(posedge clk);
		 end
		 while (x_lt_x1);
		 
		 // S_Done
		 @(posedge clk);
		
		$stop;
	end
endmodule  // line_drawer_datapath_tb