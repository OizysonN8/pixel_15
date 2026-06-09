/* Module responsible for determining which RGB values to send to the VGA. Toggles
 * between start screen, end screen, and game screen values. 
 *
 * Input Ports:
 * clk          - CLOCK_50
 * slow_clk     - CLOCK_25
 * reset        - from KEY[3]
 * addr_sel     - the address of the selected tile
 * tile_num     - the tile located within a position (searched by relative_pos)
 * scan_x       - the x coordinate being written to by the VGA
 * scan_y       - the y coordinate being written to by the VGA
 *
 * Output Ports:
 * relative_pos - the relative_pos of an (x,y) coordinate on the 4x4 game grid
 * R G B        - the red, green, blue values used to determine the colour of each 
 *                pixelon the VGA 
 */
module rendering_engine (
    input  logic        clk, slow_clk, reset,
    input  logic [1:0]  game_state,
	 input  logic [3:0]  addr_sel, tile_num,
    input  logic [9:0]  scan_x,
    input  logic [9:0]  scan_y,
	 output logic [3:0]  relative_pos, 
    output logic [7:0]  R, G, B
);

	 /**********************************
	  * TOGGLE SCREEN AND COLOUR LOGIC *
	  **********************************/
	  
	 // obtain tile pixel colours
	 logic [3:0] colour_num, ss_colour_num, es_colour_num;
	 logic [23:0] colours;
	 // this ROM marks the domain crossing between CLOCK_50 in our game logic
	 // and CLOCK_25 in the VGA video_driver, thus it's output is registered to 
	 // the destination domain CLOCK_25
	 rom16x24 colourstore (.clk(slow_clk),
								  .addr(colour_num),
								  .dout(colours)
								  );  // input: colour_num
								      // output: rgb value to unpack into colours
	 logic [7:0] inter_r, inter_g, inter_b;
	 logic [7:0]  board_r, board_g, board_b;
	 logic [7:0]  ss_R, ss_G, ss_B;
	 logic [7:0]  es_R, es_G, es_B;
	 assign inter_r = colours[23:16];
	 assign inter_g = colours[15:8];
	 assign inter_b = colours[7:0];

	 // Select colour number and RGB values
    always_comb begin
        case (game_state)
            2'b00 : begin // start screen
					 colour_num = ss_colour_num;
                R = inter_r; G = inter_g; B = inter_b;
            end
				2'b01 : begin // game screen
					 colour_num = tile_num;
                R = board_r; G = board_g; B = board_b;
            end
				2'b10 : begin // end screen
					 colour_num = es_colour_num;
                R = inter_r; G = inter_g; B = inter_b;
            end
				default : begin // otherwise display white
					colour_num = tile_num;
				   R = 8'hFF; B = 8'hFF; G = 8'hFF;
				end
        endcase
    end // always_comb

	 /*****************************
	  * LOGIC FOR THE GAME SCREEN *
	  *****************************/
	  
	 logic within_board, on_tile, is_sel;
	 // determines whether a pixel is on the board, in a tile, and, if in a tile,
	 // which tile it's in
	 board_renderer rn (
			.x(scan_x), 
			.y(scan_y), 
			.relative_pos(relative_pos), 
			.within_board(within_board), 
			.on_tile(on_tile)
	 );
	 
	 // is_sel from comparing relative_pos to selection location from game state
	 assign is_sel = relative_pos == addr_sel;
	 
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
	 
	 /***************************************
	  * LOGIC FOR THE START AND END SCREENS *
	  ***************************************/
	  
    logic [14:0] scr_addr;
	 
	 // determine colour from address
    start_screen_rom ss_rom (
        .address (scr_addr),
        .clock   (clk),
        .q       (ss_colour_num)
    );
	 
	 end_screen_rom es_rom (
        .address (scr_addr),
        .clock   (clk),
        .q       (es_colour_num)
    );
	 
	 // fill screen instantiation
	 // determines address from coordinate
    fill_screen fill_scrn (
        .reset        (reset),
        .clk          (clk),
        .scan_x       (scan_x),
        .scan_y       (scan_y),
        .addr         (scr_addr)
    );

endmodule // rendering_engine