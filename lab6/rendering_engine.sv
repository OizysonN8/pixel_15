module rendering_engine (
    input  logic        clk, reset,
    input  logic [1:0]  game_state,
    input  logic [5:0][4:0] tile_info,
    input  logic [9:0]  scan_x,
    input  logic [9:0]  scan_y,
    output logic [7:0]  R, G, B
);

	 // is_sel from comparing relative_pos to selection location from game state
	 
	 logic [3:0] relative_pos, tile_num;
	 logic within_board, on_tile;
	 board_renderer rn (3'b100, scan_x, scan_y, relative_pos, within_board, on_tile);
	 
	 // wren, waddr, win from game state
	 ram16x4rw pos_to_num (wren, relative_pos, waddr, win, tile_num);
	 
	 // obtain tile pixel colors
	 logic [23:0] colors;
	 rom16x24 colorstore (tile_num, clk, colors);  // input: tile_num output: rgb value to unpack into colors
	 logic [7:0] inter_r, inter_g, inter_b;
	 assign inter_r = colors[23:16];
	 assign inter_g = colors[15:8];
	 assign inter_b = colors[7:0];
	 
	 // determine board/tile pixel colors
	 logic [7:0]  board_r, board_g, board_b;
	 always_comb begin		
		if (on_tile) begin
			if (is_sel) begin
				board_r = 8'd17;
				board_g = 8'd85;
				board_b = 8'd204;
			end
			else begin
				board_r = inter_r;
				board_g = inter_g;
				board_b = inter_b;
			end
		end
		else begin
			if (within_board) begin
				board_r = 8'd255;
				board_g = 8'd255;
				board_b = 8'd255;
			end 
			else begin
				board_r = 8'd0;
				board_g = 8'd0;
				board_b = 8'd0;
			end
		end
	 end
	 
	 // start screen pixel information
    logic ss_start;
    logic [7:0]  ss_R, ss_G, ss_B;
    logic [13:0] ss_addr_next;
    logic [23:0] ss_data_in;
	 
	 // start screen instantiation
    start_screen_rom ss_rom (
        .address (ss_addr_next),
        .clock   (clk),
        .q       (ss_data_in)
    );

	 // fill screen instantiation
    fill_screen fill_scrn (
        .start_screen (ss_start),
        .reset        (reset),
        .clk          (clk),
        .data_in      (ss_data_in),
        .scan_x       (scan_x),
        .scan_y       (scan_y),
        .R            (ss_R),   .G (ss_G),   .B (ss_B),
        .addr_next    (ss_addr_next)
    );
	
    assign ss_start = (game_state == 2'b00);

    always_comb begin
        R = 8'hFF; G = 8'hFF; B = 8'hFF; // default white

        case (game_state)
            2'b00: begin // start screen
                R = ss_R; G = ss_G; B = ss_B;
            end
            // 2'b01: end screen — add later
            // 2'b10: gameplay  — add later
				2'b10: begin // start screen
                R = board_r; G = board_g; B = board_b;
            end
            default: ;
        endcase
    end
	  
	// romselfortest sksksk (tile_num, clk, is_sel);  // input: tile_num output: binary value indicating is tile selected? into is_sel
	
	// datapath RTL logic
	/*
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
	*/

endmodule // rendering_engine