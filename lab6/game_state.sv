/* Module instantiating controller and datapath for game_state
 * 
 * External Inputs: (From DE1-SoC)
 * clk               - clock, takes CLOCK_50
 * reset             - resets back to S_Idle state
 * start             - starts the game from the idle state, leaves the win screen
 * randomize         - randomizes the tiles after start
 * switch_sel        - switches the selected tile
 * select            - swaps the selected tile with the empty space
 *
 * Status Indicators: (To rendering engine)
 * start_screen      - display start screen
 * game_screen       - display end screen
 * end_screen        - display end screen
 *
 * Data In:
 * tile_num_in       - the data read from the addressed RAM
 * lfsr_in           - random bus of four values from the LFSR
 *
 * Data Out:
 * addr              - address sent to RAM
 * addr_sel          - the address of the selected tile
 * tile_num_out      - value to be written to RAM
 * wren              - write enable to RAM
 */
module game_state (

	input logic clk, reset, start, switch_sel, select, randomize,
	input logic [3:0] tile_num_in, lfsr_in,
	
	output logic start_screen, game_screen, win_screen,
	output logic [3:0] addr, addr_sel, tile_num_out, 
	output logic wren
	
);
	
	// Status signals
	logic curr_gt_prev_by_1, addr_eq_15, curr_eq_15, blk_top_row, blk_r_col, blk_bot_row,
					blk_l_col, ck_valid;
	
	// Control signals
	logic start_timer, init_addr_ck, init_addr_rand, init_addr_find, incr_addr, load_temp,
					top_valid, top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid,
					bot_not_valid, load_bot, l_valid, l_not_valid, load_l, set_sel_top, set_addr_sel,
					incr_sel, read, read_and_write, write, end_turn;
					 
	game_state_ctrl ct (.*);
	game_state_datapath dp (.*);

endmodule  // game_state
