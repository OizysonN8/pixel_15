module game_state_datapath_tb ();

	logic clk, start_timer, init_addr_ck, 
					 init_addr_find, 
					 incr_addr, load_temp,
					 top_valid, top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid, bot_not_valid, load_bot, l_valid, l_not_valid, load_l, set_sel_top,
					 set_addr_sel, incr_sel,
					 read, 
					 read_and_write,
					 almost,
					 end_turn;
	logic [3:0] tile_num_in;
	// only prev is signed	

	logic curr_gt_prev_by_1, 
					addr_eq_15, curr_eq_15, 
					blk_top_row, blk_r_col, blk_bot_row, blk_l_col, 
					ck_valid, switch_sel, select;
	logic [4:0] prev;
	logic [3:0] addr, addr_sel, tile_num_out;
	logic [1:0] option_num;
	logic wren;
	
	game_state_datapath dut (.*);
	
	initial begin
		
	end
	
endmodule