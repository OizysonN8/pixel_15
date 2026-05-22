// Controller for line drawer.
// inputs: clock signal (clk), reset signal (reset), start signal (start), is line steep? (is_steep), 
// starting x coordinate greater than ending x coordinate (x0_gt_x1), 
// starting y coordinate greater than ending y coordinate (y0_lt_y1), 
// error greater than or equal to zero (error_ge_0), 
// x coordinate less than one (x_lt_1), 
// outputs: copy original x0, y0, x1, and y1 values (copy_inputs), swap axis with more of a decrement (swap_axis), 
// swap x and y values (swap_values), initalize the drawer (Initalize), 
// increment y positively (y_step_1), increment y negatively (y_step_neg1), 
// initalize x and y regularly (init_xy), initalize x and y with swapped values (init_xy_swapped), permission to write pixels (write), 
// permission to update error (update_error), increment x (incr_x), and finished signal (Done)
module line_drawer_ctrl (clk, reset, Start, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_1, 
									copy_inputs, swap_axis, swap_values, Initalize, y_step_1, y_step_neg1, init_xy, init_xy_swapped, 
									write, update_error, incr_x, Done);

	// port definitions
	input logic clk, reset, Start, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_1;
	output logic copy_inputs, swap_axis, swap_values, Initalize, y_step_1, y_step_neg1, init_xy, init_xy_swapped, write, update_error, incr_x, Done;
	
	// states
	enum logic [2:0] {S_Start, S_Swap, S_Init, S_Write, S_Incr, S_Done} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		if(reset)
			ps <= S_Start;
		else
			ps <= ns;
	end  // always_ff

	// next state logic
	always_comb
		case (ps)
			S_Start: ns = Start? S_Swap : S_Start;
			S_Swap: ns = S_Init;
			S_Init: ns = S_Write;
			S_Write: ns = S_Incr;
			S_Incr: ns = x_lt_1? S_Write : S_Done;
			S_Done: ns = S_Start;
		endcase
		
	// output assignments
	assign copy_inputs = Start & (ps == S_Start);
	
	assign swap_axis = is_steep & (ps == S_Swap);
	assign swap_values = x0_gt_x1 & (ps == S_Swap);
	
	assign Initalize = ps == S_Init;
	assign y_step_1 = y0_lt_y1 & (ps == S_Init);
	assign y_step_neg1 = ~y0_lt_y1 & (ps == S_Init);
	
	assign init_xy = is_steep & (ps == S_Init);
	assign init_xy_swapped = ~is_steep & (ps == S_Init);
	assign write = ps == S_Write;
	
	assign update_error = error_ge_0 & (ps == S_Incr);
	assign incr_x = x_lt_1 & (ps == S_Incr);
	assign Done = ps == S_Done;

endmodule  // line_drawer_ctrl