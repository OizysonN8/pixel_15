/* Controller for line drawer.
 * inputs: clock signal (clk), 
 * signal (reset), start signal (start), is line steep? (is_steep), 
 * starting x coordinate greater than ending x coordinate (x0_gt_x1), 
 * starting y coordinate greater than ending y coordinate (y0_lt_y1), 
 * error greater than or equal to zero (error_ge_0), 
 * x coordinate less than one (x_lt_x1), 
 * outputs: copy original x0, y0, x1, and y1 values (copy_inputs), swap axis with more of a decrement (swap_axis), 
 * swap x and y values (swap_values), initialize the drawer (initialize), 
 * increment y positively (y_step_1), increment y negatively (y_step_neg1), 
 * initialize x and y regularly (set_xy), initialize x and y with swapped values (set_xy_swapped), permission to write pixels (write), 
 * permission to update error (update_error), increment x (incr_x), and finished signal (done)
 */
module line_drawer_ctrl (clk, reset, ready, start, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1, 
									copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1, set_xy, set_xy_swapped, 
									write, update_error, incr_x, done);

	// port definitions
	input logic clk, reset, start; // external inputs
	input logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1; // status signals
	output logic copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1, set_xy,
					set_xy_swapped, update_error, incr_x; // control signals
	output logic ready, write, done; // status indicators
	
	// states
	enum logic [2:0] {S_Start, S_SwapA, S_SwapV, S_Init, S_Prep, S_Write, S_Done} ps, ns;
	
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
			S_Start: ns = start ? S_SwapA : S_Start;
			S_SwapA: ns = S_SwapV;
			S_SwapV: ns = S_Init;
			S_Init: ns = S_Prep;
			S_Prep: ns = S_Write;
			S_Write: ns = x_lt_x1 ? S_Prep : S_Done;
			S_Done: ns = start ? S_Done : S_Start;
		endcase
	// always_comb
		
	// output assignments
	assign ready = (ps == S_Start);
	assign copy_inputs = start & (ps == S_Start);
	
	assign swap_axis = is_steep & (ps == S_SwapA);
	assign swap_values = x0_gt_x1 & (ps == S_SwapV);
	
	assign initialize = ps == S_Init;
	assign y_step_1 = y0_lt_y1 & (ps == S_Init);
	assign y_step_neg1 = ~y0_lt_y1 & (ps == S_Init);
	
	assign set_xy = ~is_steep & (ps == S_Prep);
	assign set_xy_swapped = is_steep & (ps == S_Prep);
	
	assign write = ps == S_Write;
	
	assign update_error = error_ge_0 & (ps == S_Write);
	assign incr_x = x_lt_x1 & (ps == S_Write);
	assign done = ps == S_Done;

endmodule  // line_drawer_ctrl