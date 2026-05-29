/* Datapath for line drawer
 * inputs: clock signal (clk),
 * input data: two pairs of end coordinates of a line (x0, y0, x1, y1)
 * output data: coordinate to be written to (draw_x, draw_y)
 * signal is line steep? (is_steep), 
 * starting x coordinate greater than ending x coordinate (x0_gt_x1), 
 * starting y coordinate greater than ending y coordinate (y0_lt_y1), 
 * error greater than or equal to zero (error_ge_0), 
 * x coordinate less than one (x_lt_x1), 
 * outputs: copy original x0, y0, x1, and y1 values (copy_inputs), swap axis with more of a decrement (swap_axis), 
 * swap x and y values (swap_values), initialize the drawer (initialize), 
 * increment y positively (y_step_1), increment y negatively (y_step_neg1), 
 * initialize x and y regularly (set_xy), initialize x and y with swapped values (set_xy_swapped),
 * permission to update error (update_error), increment x (incr_x),
 */
module line_drawer_datapath (clk, x0, x1, y0, y1, copy_inputs, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0,
									  x_lt_x1, swap_axis, swap_values, initialize, y_step_1, y_step_neg1,
									  set_xy, set_xy_swapped, update_error, incr_x, draw_x, draw_y);
	
	input logic clk;
	input logic [10:0] x0, x1, y0, y1; // data in
	input logic copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1,
					set_xy, set_xy_swapped, update_error, incr_x; // control signals
	output logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1; // status signals
	output logic [10:0] x, y; // data out buses
	
	// Intermediate signals for Datapath RTL
	logic [10:0] x0c, x1c, y0c, y1c; // copies of data in
	logic signed [11:0] deltay, deltax, inter_deltay, error;
	logic y_step;
	
	// Intermediate signals for Status Signals
	logic signed [11:0] diffx, diffy, abs_diffx, abs_diffy;
	
	assign diffx = x1 - x0;
	assign diffy = y1 - y0;
	assign abs_diffx = (diffx[11] == 0) ? diffx : (~diffx + 12'b1); 
	assign abs_diffy = (diffy[11] == 0) ? diffy : (~diffy + 12'b1); 
	
	// Status signals
	assign is_steep = abs_diffy > abs_diffx;
	assign x0_gt_x1 = x0c > x1c;
	assign y0_lt_y1 = y0c < y1c;
	assign error_ge_0 = error >= 0;
	assign x_lt_x1 = x0c < x1c;
	
	// datapath RTL logic
	always_ff @(posedge clk) begin
		if (copy_inputs) begin
			x0c = x0;
			x1c = x1;
			y0c = y0;
			y1c = y1;
		end
		if (swap_axis) begin
			{x0c, y0c} = {y0c, x0c}; // swap
			{x1c, y1c} = {y1c, x1c};
		end
		if (swap_values) begin
			{x0c, x1c} = {x1c, x0c};
			{y0c, y1c} = {y1c, y0c};
		end 
		if (initialize) begin
			deltax = {1'b0, x1c} - {1'b0, x0c}; // x1c - x0c
			inter_deltay = {1'b0, y1c} - {1'b0, y0c}; // y1c - y0c
			deltay = (inter_deltay[11] == 0) ? inter_deltay : (~inter_deltay + 12'b1); // abs(inter_deltay)
			error = ~(deltax >> 1) + 12'b1;
		end
		if (y_step_1) begin
			y_step = 1'b1;
		end
		if (y_step_neg1) begin
			y_step = 1'b0;
		end
<<<<<<< HEAD
		if (init_xy) begin
			x = x0c;
			y = y0c;
		end
		if (init_xy_swapped) begin
			x = y0c;
			y = x0c;
=======
		if (set_xy) begin
			draw_x = x[10:0];
			draw_y = y[10:0];
		end
		if (set_xy_swapped) begin
			draw_x = y[10:0];
			draw_y = x[10:0];
>>>>>>> working-line-drawer
		end
		if (update_error) begin
			if (y_step) begin
				y0c = y0c + y_step;
			end else begin
				y0c = y0c - 1'b1;
			end
			error = error - deltax;
		end
<<<<<<< HEAD
		if (incr_x) begin
			x0c = x0c + 1'b1;
=======
		if (incr_x) begin
			x = x + 2'b01;
>>>>>>> working-line-drawer
			error = error + deltay;
		end
	end  // always_ff
	
endmodule  // line_drawer
	
