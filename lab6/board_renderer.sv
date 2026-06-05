// board renderer.
module board_renderer (clk, num_rows, x, y, r, g, b);

	// inputs and outputs
	input logic clk;  // clock_50
	// new framebuffer runs on slower clock cycle
	input logic [2:0] num_rows;
	input logic [9:0] x;
	input logic [8:0] y;
	output logic [7:0] r, g, b;
	
	// intermediate logic
	logic within_board, on_tile, is_sel;

	logic col_zero, col_one, col_two, col_three;
	logic row_zero, row_one, row_two, row_three;
	logic [3:0] tile_num;
	logic [1:0] num_x;
	logic [1:0] num_y;
	assign tile_num = {num_y, num_x};
	assign num_y = row_three? 2'b11 : (row_two? 2'b10 : (row_one? 2'b01 : 2'b00));
	assign num_x = col_three? 2'b11 : (col_two? 2'b10 : (col_one? 2'b01 : 2'b00));
	
	logic [23:0] colors;
	rom16x24 colorstore (tile_num, clk, colors);  // input: tile_num output: rgb value to unpack into colors
	logic [7:0] inter_r, inter_g, inter_b;
	assign inter_r = colors[23:16];
	assign inter_g = colors[15:8];
	assign inter_b = colors[7:0];
	
	romselfortest sksksk (tile_num, clk, is_sel);  // input: tile_num output: binary value indicating is tile selected? into is_sel
	
	
	logic [7:0] s;
	assign s = (11'd460 / num_rows) - 10;	
	
	// datapath RTL logic
	always_ff @(posedge clk) begin
		r = 8'd0;
		g = 8'd0;
		b = 8'd0;
		if (within_board) begin
			r = 8'd255;
			g = 8'd255;
			b = 8'd255;
		end
		if (on_tile) begin
			r = inter_r;
			g = inter_g;
			b = inter_b;
		end
		if (is_sel) begin
			r = 8'd17;
			g = 8'd85;
			b = 8'd204;
		end
	end
	
	// signal assignments
	assign within_board = (10'd85 <= x) & (x <= 10'd555) & (9'd5 <= y) & (y <= 9'd474);
	assign on_tile = (10'd95 <= x) & (x <= 10'd545) & (9'd15 <= y) & (y <= 9'd464) & 
							(col_zero | col_one | col_two | col_three) & (row_zero | row_one | row_two | row_three);
	
	assign col_zero = 10'd95 <= x & x <= 10'd95 + s;
	assign col_one = 10'd210 <= x & x <= 10'd210 + s;
	assign col_two = 10'd325 <= x & x <= 10'd325 + s; 
	assign col_three = 10'd440 <= x & x <= 10'd440 + s; 
	
	assign row_zero = 10'd15 <= y & y <= 10'd15 + s;
	assign row_one = 10'd130 <= y & y <= 10'd130 + s;
	assign row_two = 10'd245 <= y & y <= 10'd245 + s; 
	assign row_three = 10'd360 <= y & y <= 10'd360 + s; 
	
	
endmodule  // board_renderer
	
	
>>>>>>> 41bbf422d7d9446df02d4c3863cbe184bd243e0a
