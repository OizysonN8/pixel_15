// Testbench for line_drawer_ctrl
module line_drawer_ctrl_tb ();

	// logic variables
	logic clk, reset, start, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1;
	logic ready, copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1, set_xy,
			set_xy_swapped, write, update_error, incr_x, done;
	
	// module instantiations
	line_drawer_ctrl dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	// test 
	initial begin
		reset = 1; start = 0; is_steep = 0; x0_gt_x1 = 0; y0_lt_y1 = 0; error_ge_0 = 0; x_lt_x1 = 0; @(posedge clk);  // ns: S_Start
																																						 // present states from now on
		reset = 0;																											  @(posedge clk);  // S_Start
		reset = 0; start = 1;																							  @(posedge clk);  // S_Start, copy_inputs
									 is_steep = 1; x0_gt_x1 = 1; y0_lt_y1 = 1; error_ge_0 = 1; x_lt_x1 = 1; @(posedge clk);  // S_SwapA, swap axis 
																																	@(posedge clk);  // S_SwapV, and values
																																  @(posedge clk);  // S_Init, y_step_1
																																  @(posedge clk);  // S_Prep, init swapped
																																  @(posedge clk);  // S_Write, update_error, incr_x
																																  @(posedge clk);	// S_Prep, init swapped
																												  x_lt_x1 = 0; @(posedge clk);  // S_Write, update_error, incr_x
																																  @(posedge clk);  // S_Done
					  start = 0; 																							  @(posedge clk);  // S_Done																										
					  start = 1; is_steep = 0; x0_gt_x1 = 0; y0_lt_y1 = 0; error_ge_0 = 0;				@(posedge clk);  // S_Start, copy_inputs
																																@(posedge clk);  // S_SwapA
																																@(posedge clk);  // S_SwapV
																																@(posedge clk);  // S_Init, y_step_neg1
																																@(posedge clk);  // S_Prep, init regular
																																@(posedge clk);  // S_Write, write
																																@(posedge clk);  // S_Done
		$stop;
																													
	end // initial
	
	
	
endmodule  // line_drawer_ctrl_tb
