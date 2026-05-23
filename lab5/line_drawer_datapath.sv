/*
Datapath for line drawer
*/
module line_drawer_datapath (clk, x0, x1, y0, y1, copy_inputs, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0,
									  x_lt_x1, swap_axis, swap_values, initialize, y_step_1, y_step_neg1,
									  init_xy, init_xy_swapped, update_error, incr_x, draw_x, draw_y);
	
	input logic clk;
	input logic [10:0] x0, x1, y0, y1; // data in
	input logic copy_inputs, swap_axis, swap_values, initialize, y_step_1, y_step_neg1,
					init_xy, init_xy_swapped, update_error, incr_x; // control signals
	output logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1; // status signals
	output logic [10:0] draw_x, draw_y; // data out buses
	
	// Intermediate signals for Datapath RTL
	logic [10:0] x0c, x1c, y0c, y1c; // copies of data in
	logic signed [11:0] deltay, deltax, inter_deltay, error, x, y;
	logic signed [1:0] y_step;
	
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
	assign x_lt_x1 = x < x1c;
	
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
			y_step = 2'b01;
			x = {1'b0, x0c};
			y = {1'b0, y0c};
		end
		if (y_step_neg1) begin
			y_step = 2'b11;
			x = {1'b0, x0c};
			y = {1'b0, y0c};
		end
		if (init_xy) begin
			draw_x = x[10:0];
			draw_y = y[10:0];
		end
		if (init_xy_swapped) begin
			draw_x = y[10:0];
			draw_y = x[10:0];
		end
		if (update_error) begin
			y = y + y_step;
			error = error - deltax;
		end
		if (incr_x) begin
			x = x + 2'b01;
			error = error + deltay;
		end
	end  // always_ff
	
endmodule  // line_drawer
	
