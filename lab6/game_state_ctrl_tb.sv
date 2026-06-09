// Test bench for Game State Controller
module game_state_ctrl_tb ();

	// external inputs
	logic clk, reset, start, randomize, switch_sel, select;
	
	// status signals
	logic curr_gt_prev_by_1, addr_eq_15, curr_eq_15, blk_top_row, blk_r_col, blk_bot_row,
					blk_l_col, ck_valid;
					
	// status indicators
	logic start_screen, game_screen, win_screen;
	
	// Control signals
	logic init_addr_rand, init_addr_ck, init_addr_find, incr_addr, load_temp, top_valid,
					 top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid, bot_not_valid,
					 load_bot, l_valid, l_not_valid, load_l, set_sel_top, set_addr_sel, incr_sel,
					 read, read_and_write, write, end_turn;

	game_state_ctrl dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	logic [10:0] bigolbus;
	assign start = bigolbus[0];
	assign curr_gt_prev_by_1 = bigolbus[1];
	assign addr_eq_15  = bigolbus[2];
	assign curr_eq_15 = bigolbus[3];
	assign blk_top_row = bigolbus[4]; 
	assign blk_r_col = bigolbus[5];
	assign blk_bot_row = bigolbus[6];
	assign blk_l_col = bigolbus[7];
	assign ck_valid = bigolbus[8];
	assign switch_sel = bigolbus[9];
	assign select = bigolbus[10];
	
	logic [3:0] options;

	initial begin
		randomize = 1'b0;
		reset = 1; bigolbus = 11'b00000000000; @(posedge clk);
		reset = 0; bigolbus = 11'b00000000001; @(posedge clk);  // S_Idle
					  bigolbus = 11'b00000000011; @(posedge clk);  // S_Ck_Win
					  bigolbus = 11'b00000000111; @(posedge clk);  // S_Ck_Win, incr_addr
					  bigolbus = 11'b00000001011; @(posedge clk);  // S_Ck_Win, incr_addr
					  bigolbus = 11'b00000001110; @(posedge clk);  // S_Ck_Win
					  // win case
															@(posedge clk);  // S_Win
					  bigolbus = 11'b00000001111; @(posedge clk);  // S_Win
		randomize = 1'b1;			  
					  bigolbus = 11'b00000000001; @(posedge clk);  // S_Idle
					  bigolbus = 11'b00000000101; @(posedge clk);  // S_Randomize
					  // not win case
					  bigolbus = 11'b00000000001; @(posedge clk);  // S_Ck_Win, init_addr_find
					  bigolbus = 11'b00000000001; @(posedge clk);  // S_Find_Blk, incr_addr
					  bigolbus = 11'b00000001001; @(posedge clk);  // S_Find_Blk, load_temp
															@(posedge clk);  // S_Options, top_valid, load_top, r_valid, load_r, bot_valid, load_bot, l_valid, load_l, set_sel_top
															@(posedge clk);  // S_Select, incr_sel
					  bigolbus = 11'b01100001001; @(posedge clk);  // S_Select, incr_sel
					  bigolbus = 11'b00100001001; @(posedge clk);  // S_Select
					  bigolbus = 11'b10100001001; @(posedge clk);  // S_Select, set_addr_sel
															@(posedge clk);  // S_Swap_R
															@(posedge clk);  // S_Swap_RW
															@(posedge clk);  // S_Swap_W
															@(posedge clk);  // S_End_Turn
		for (options = 4'd1; options < 4'd15; options = options + 1'b1) begin
					  bigolbus = 11'b00000000001; @(posedge clk);  // S_Ck_Win, init_addr_find
					  bigolbus = 11'b00000001001; @(posedge clk);  // S_Find_Blk, load_temp
					  bigolbus = {3'b000, options, 4'b1001}; @(posedge clk);  // S_Options
					  bigolbus = 11'b10100001001; @(posedge clk);  // S_Select, set_addr_sel
															@(posedge clk);  // S_Swap_R
															@(posedge clk);  // S_Swap_RW
															@(posedge clk);  // S_Swap_W
															@(posedge clk);  // S_End_Turn
		 end
		$stop;			  
					  
		
	end
endmodule  // game_state_ctrl_tb
	