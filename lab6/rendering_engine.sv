module rendering_engine (game_state, tile_info, R, G, B, x, y, pixel_write)

	input logic [1:0] game_state;
	input logic [5:0][4:0] tile_info; // row: tile # and sel | col: position 
	output logic [7:0] R, G, B;
	output logic [10:0] x, y;
	output logic pixel_write;
	
	assign pixel_write = 1'b1;
	
	// logic to draw start screen
	
	// logic to draw end screen
	
	// draw big square
	// draw select square if applicable
	// draw small squares (each tile)
	
	// mux for R G B x y and pixel_write
	
	
endmodule