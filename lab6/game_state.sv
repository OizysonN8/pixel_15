module game_state (

	input logic clk, reset, start, switch_sel, select, randomize,
	input logic [3:0] tile_num_in, lfsr_in,
	
	output logic start_screen, game_screen, win_screen,
	output logic [3:0] addr, addr_sel, tile_num_out, 
	output logic wren
	
);

	logic curr_gt_prev_by_1, 
					addr_eq_15, curr_eq_15, 
					blk_top_row, blk_r_col, blk_bot_row, blk_l_col, 
					ck_valid;
	
	logic start_timer, init_addr_ck,
					 init_addr_rand,
					 init_addr_find, 
					 incr_addr, load_temp,
					 top_valid, top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid, bot_not_valid, load_bot, l_valid, l_not_valid, load_l, set_sel_top,
					 set_addr_sel, incr_sel,
					 read, 
					 read_and_write,
					 almost,
					 end_turn;
					 
	game_state_ctrl ct (.*);
	game_state_datapath dp (.*);
endmodule  // game_state
