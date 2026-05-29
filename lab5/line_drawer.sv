/* Given two points on the screen this module draws a line between
 * those two points by coloring necessary pixels
 *
 * Inputs:
 *		clk   - should be connected to a 50 MHz clock
 *		reset - resets the module and starts over the drawing process
 *		start - starts the line drawer
 *		x0 	- x coordinate of the first end point
 *		y0 	- y coordinate of the first end point
 *		x1 	- x coordinate of the second end point
 *		y1 	- y coordinate of the second end point
 *
 * Outputs:
 *		x 		- x coordinate of the pixel to color
 *		y 		- y coordinate of the pixel to color
 *		done	- flag that line has finished drawing
 *
 */
module line_drawer(clk, reset, ready, start, x0, y0, x1, y1, draw_x, draw_y, write, done);
	input logic clk, reset, start; // external inputs
	input logic [10:0]	x0, y0, x1, y1; // data in
	output logic ready, write, done; // status signals
	output logic [10:0]	draw_x, draw_y; // data out
	
	// status signals
	logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1;
	
	// control signals
	logic copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1, set_xy,
			set_xy_swapped, update_error, incr_x;
	// controller instantiation
	line_drawer_ctrl ctrler (.*);
	// datapath instantiation
	line_drawer_datapath data (.*);
	
endmodule  // line_drawer
