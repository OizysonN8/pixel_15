// board renderer datapath.
module board_renderer_datapath (clk, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i, num_rows, tile_info, x0, x1, y0, y1, isSel, wasSel, finished, i);
			
	// port definitions
	input logic clk, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i;
	input logic [2:0] num_rows;
	input logic [5:0][22:0] tile_info;  // num_rows^2 rows
	output logic [10:0] x0, x1, y0, y1; // data in
	output logic isSel, wasSel, finished;
	output logic [5:0] i;  // num_rows bits
	
	logic [7:0] s;
	assign s = (11'd460 / num_rows) - 10;
	
	// datapath RTL logic
	always_ff @(posedge clk) begin
		if (clear_screen) begin
			i = 0;
			x0 = 11'd0;
			x1 = 11'd639;
			y0 = 11'd0;
			y1 = 11'd479;
			isSel = 1'b0;
			wasSel = 1'b0;
		end
		else if (draw_back) begin
			i = 0;
			x0 = 11'd85;
			x1 = 11'd555;
			y0 = 11'd5;
			y1 = 11'd474;
			isSel = 1'b0;
			wasSel = 1'b0;
		end
		else if (draw_fsquare) begin
			i = 0;
			x0 = tile_info[i][10:0];
			x1 = x0 + s;
			y0 = tile_info[i][21:11];
			y1 = y0 + s;
			isSel = tile_info[i][22];
			wasSel = 1'b0;
		end
		else if (draw_sel) begin
			x0 = x0 - 11'd10;
			x1 = x0 + s + 11'd20;
			y0 = y0 - 11'd10;
			y1 = y0 + s + 11'd20;
			wasSel = 1'b1;
		end
		else if (draw_sel_square) begin
			x0 = x0 + 11'd10;
			x1 = x0 + s;
			y0 = y0 + 11'd10;
			y1 = y0 + s;
			wasSel = 1'b0;
		end
		else if (incr_i) begin
		// sequential: important! x and y variables need to know the next value of i
			i = i + 1'd1;
			x0 = tile_info[i][10:0];
			x1 = x0 + s;
			y0 = tile_info[i][21:11];
			y1 = y0 + s;
			isSel = tile_info[i][22];
		end
	end
	
	assign finished = i >= (num_rows*num_rows) - 1'd1;
	
endmodule  // board_renderer_datapath
	