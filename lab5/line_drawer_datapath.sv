/*
Datapath for line drawer
*/
module line_drawer_datapath (clk, x0, x1, y0, y1, is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1,
										swap_axis, swap_values, Initialize, y_step_1, y_step_neg1,
										write_pixels_swapped, write_pixels, update_error, incr_x, draw_x, draw_y);
	
	input logic clk;
	inout logic [10:0] x0, x1, y0, y1; // data in
	input logic swap_axis, swap_values, Initialize, y_step_1, y_step_neg1, write_pixels_swapped,
					write_pixels, update_error, incr_x; // control signals
	output logic is_steep, x0_gt_x1, y0_lt_y1, error_ge_0, x_lt_x1;
	output logic [10:0] draw_x, draw_y; // data out
	
	logic signed [11:0] deltay, deltax, inter_deltay, error;
	logic [10:0] x, y;
	logic signed [1:0] y_step;
	
	logic signed [11:0] diffx, diffy, abs_diffx, abs_diffy;
	
	assign diffx = x1 - x0;
	assign diffy = y1 - y0;
	assign abs_diffx = (diffx[11] == 0) ? diffx : (~diffx + 1); 
	assign abs_diffy = (diffy[11] == 0) ? diffy : (~diffy + 1); 
	
	// Status signals
	assign is_steep = abs_diffy > abs_diffx;
	assign x0_gt_x1 = x0 > x1;
	assign y0_lt_y1 = y0 > y1;
	assign error_ge_0 = error <= 11'b0;
	assign x_lt_x1 = x < x1;
	
	// datapath logic
	always_ff @(posedge clk) begin
		if (swap_axis) begin
			{x0, y0} = {y0, x0}; // swap
			{x1, y1} = {y1, x1};
		end
		if (swap_values) begin
			{x0, x1} = {x1, x0};
			{y0, y1} = {y1, y0};
		end 
		if (Initialize) begin
			inter_deltay <= {1'b0, y1} - {1'b0, y0};
			deltax <= {1'b0, x1} - {1'b0, x0};
			deltay <= inter_deltay > 0 ? inter_deltay : (~inter_deltay + 1);
			error <= ~(deltax >> 1) + 1;
			x <= x0;
			y <= y0;
		end
		if (y_step_1) begin
			y_step <= 1;
		end
		if (y_step_neg1) begin
			y_step <= -1;
		end
		if (write_pixels_swapped) begin
			draw_x <= y;
			draw_y <= x;
		end
		if (write_pixels) begin
			draw_x <= x;
			draw_y <= y;
		end
		if (update_error) begin
			y <= y + y_step;
			error = error - deltax;
		end
		if (incr_x) begin
			x <= x + 1'b1;
		end
	end  // always_ff
	
endmodule  // line_drawer
	
