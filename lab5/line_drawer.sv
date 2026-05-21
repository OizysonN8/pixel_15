/* Given two points on the screen this module draws a line between
 * those two points by coloring necessary pixels
 *
 * Inputs:
 *   clk    - should be connected to a 50 MHz clock
 *   reset  - resets the module and starts over the drawing process
 *	 x0 	- x coordinate of the first end point
 *   y0 	- y coordinate of the first end point
 *   x1 	- x coordinate of the second end point
 *   y1 	- y coordinate of the second end point
 *
 * Outputs:
 *   x 		- x coordinate of the pixel to color
 *   y 		- y coordinate of the pixel to color
 *   done	- flag that line has finished drawing
 *
 */
module line_drawer(clk, reset, x0, y0, x1, y1, x, y, done);
	input logic clk, reset;
	input logic [10:0]	x0, y0, x1, y1;
	output logic done;
	output logic [10:0]	x, y;
	
	logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_1;
	logic swap_axis, swap_values, Initalize, y_step_1, y_step_neg1, write_pixels_swapped, write_pixels, update_error, incr_x;
	
	/* You'll need to create some registers to keep track of things
	 * such as error and direction.
	 */
	logic signed [11:0] error;  // example - feel free to change/delete
	
	line_drawer_ctrl ctrler (clk, reset, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_1, 
									swap_axis, swap_values, Initalize, y_step_1, y_step_neg1, write_pixels_swapped, 
									write_pixels, update_error, incr_x, done);
	
	line_drawer_datapath data (clk, x0, x1, y0, y1, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1,
										swap_axis, swap_values, Initialize, y_step_1, y_step_neg1,
										write_pixels_swapped, write_pixels, update_error, incr_x, draw_x, draw_y);
	
	always_ff @(posedge clk) begin
		// YOUR CODE HERE
		
	end  // always_ff
	
endmodule  // line_drawer