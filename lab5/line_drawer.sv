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
	output logic write, done;
	output logic [10:0]	x, y;
	
	/* You'll need to create some registers to keep track of things
	 * such as error and direction.
	 */
	logic signed [11:0] error, deltax, deltay;  // example - feel free to change/delete
	logic is_steep, y_step; 
	
	always_ff @(posedge clk) begin
		is_steep <= abs(y1-y0) > abs(x1-x0)
		if (is_steep) begin
			{x0, y0} = {y0, x0}; // swap
			{x1, y1} = {y1, x1};
		end
		if (x0 > x1) begin
			{x0, x1} = {x1, x0};
			{y0, y1} = {y1, y0};
		end 
		
		deltax <= {1'b0, x1} - {1'b0, x0} & 11'b01111111111;
		deltay <= ({1'b0, y1} - {1'b0, y0}) & 11'b01111111111;
		deltay <= (delta[11] == 1'b0) ? deltay : (~deltay + 1);
		error <= deltax >> 1;
		error <= (error[11] == 1'b0) ? error : (~error + 1);
		y <= y0;
		y_step <= (y0 < y1) ? 1'b1 : 1'b0;
		for (int x_incr = x0; x < x1; x++) begin
			if (is_steep)
				// draw_pixel(y,x)
			else
				// draw_pixel(x,y)
			if (error >= 0) begin
				y = (y_step) ? (y + 1) : (y - 1);
				error = error - deltax;
			end
		end
	end  // always_ff
	
endmodule  // line_drawer