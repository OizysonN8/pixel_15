// draws a square on the canvas. assumes the start point's x and y values are less than or equal to the end point's x and y values.
module square_drawer (clk, reset, start, x0, y0, x1, y1, ready, write, done, draw_x, draw_y);
	
	input logic clk, reset, start; // external inputs
	input logic [10:0]	x0, y0, x1, y1; // data in
	output logic ready, write, done; // status signals
	output logic [10:0]	draw_x, draw_y; // data out
	
	logic [10:0]	x0c, y0c, x1c, y1c; // data in
	logic line_rdy, line_done, y0c_geq_y1c, copy_inputs, line_start, incr_y0;
	
	square_drawer_ctrl ct  (clk, reset, start, line_rdy, line_done, y0c_geq_y1c, copy_inputs, line_start, incr_y0, ready, done);
	square_drawer_datapath dp (clk, copy_inputs, incr_y0, x0, x1, y0, y1, y0c_geq_y1c, x0c, x1c, y0c, y1c);
	line_drawer ld (clk, reset, line_rdy, line_start, x0c, y0c, x1c, y0c, draw_x, draw_y, write, line_done);
	
endmodule  // square_drawer