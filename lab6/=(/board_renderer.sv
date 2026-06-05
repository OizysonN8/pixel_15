// board renderer.
module board_renderer (clk, reset, num_rows, tile_info, write, all_done, draw_x, draw_y);
	
	// port definitions
	input logic clk, reset; 
	input logic [2:0] num_rows;
	input logic [5:0][22:0] tile_info;  // num_rows^2 rows
	output logic write, all_done;
	output logic [10:0] draw_x, draw_y;
	
	// intermediate logic
	logic square_start, square_ready, square_done, isSel, wasSel, finished, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i;
	logic [10:0] x0, x1, y0, y1; // for square drawer
	logic [5:0] i;  // RGB address
	
	// module instantiations
	board_renderer_ctrl ct (clk, reset, square_ready, square_done, write, isSel, finished, wasSel,
									square_start, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i, all_done);
	board_renderer_datapath dp (clk, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, 
										incr_i, num_rows, tile_info, x0, x1, y0, y1, isSel, wasSel, finished, i);
	square_drawer sd (clk, reset, square_start, x0, y0, x1, y1, square_ready, write, square_done, draw_x, draw_y);
	
	
endmodule  // board_renderer