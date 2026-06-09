/* Controller for the Game State ASMD
 * 
 * External Inputs: ( From DE1-SoC)
 * clk               - clock, takes CLOCK_50
 * reset             - resets back to S_Idle state
 * start             - starts the game from the idle state, leaves the win screen
 * randomize         - randomizes the tiles after start
 * switch_sel        - switches the selected tile
 * select            - swaps the selected tile with the empty space
 * 
 * Status Signals: (From game_state_datapath)
 * curr_gt_prev_by_1 - whether current address holds a value 1 greater
 *                     than previous address
 * addr_eq_15        - whether current address equals 15
 * curr_eq_15        - whether current value held in address equals 15
 * blk_top_row       - whether the blank tile is in the top row of the board
 * blk_r_col         - whether the blank tile is in the right most column of the board
 * blk_bot_row       - whether the blank tile is in the bottom row of the board
 * blk_l_col         - whether the blank tile is in the left most column of the board
 * ck_valid          - whether the selected tile is a valid tile to move
 *
 * Status Indicators: (To rendering engine)
 * start_screen      - display start screen
 * game_screen       - display end screen
 * end_screen        - display end screen
 *
 * Control Signals: (To game_state_datapath)
 * init_addr_rand    - initialize address for randomization state
 * init_addr_ck      - initialize address for state checking win condition
 * init_addr_find    - initiaize address for state finding the blank tile
 * incr_addr         - increment the address
 * load_temp         - put a value in the temporary register
 * 12 options signals corresponding to an option (top, bottom, right, left):
 * 		*_valid     - mark the * tile option as valid
 * 		*_not_valid - mark the * tile option as invalid
 * 		load_*      - hold the * tile option address in a register
 * set_sel_top       - select top option by default
 * set_addr_sel      - put the selected address in the address register
 * incr_sel          - increment through the options (change selected tile)
 * read              - read from what's addressed in RAM
 * read_and_write    - read the value addressed in RAM while writing to it
 * write             - write to what's addressed in RAM
 * end_turn          - lowered the write enabl
 */
module game_state_ctrl (

	// external inputs
	input logic clk, reset, start, randomize, switch_sel, select,
	
	// status signals
	input logic curr_gt_prev_by_1, addr_eq_15, curr_eq_15, blk_top_row, blk_r_col, blk_bot_row,
					blk_l_col, ck_valid, 
					
	// status indicators
	output logic start_screen, game_screen, win_screen, 
	
	// Control signals
	output logic init_addr_rand, init_addr_ck, init_addr_find, incr_addr, load_temp, top_valid,
					 top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid, bot_not_valid,
					 load_bot, l_valid, l_not_valid, load_l, set_sel_top, set_addr_sel, incr_sel,
					 read, read_and_write, write		 
	);
	
	// states
	enum logic [3:0] {S_Idle, S_Randomize, S_Ck_Win, S_Win, S_Find_Blk, S_Options, S_Select, S_Swap_R, S_Swap_RW, S_Swap_W, S_End_Turn} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		if(reset)
			ps <= S_Idle;
		else
			ps <= ns;
	end  // always_ff

	
	always_comb
		case (ps)
			S_Idle: ns = start ? (randomize ? S_Randomize : S_Ck_Win) : S_Idle;
			S_Randomize: ns = addr_eq_15 ? S_Ck_Win : S_Randomize;
			S_Ck_Win: ns = curr_gt_prev_by_1? (addr_eq_15 & curr_eq_15? S_Win : S_Ck_Win) : S_Find_Blk;
			S_Win: ns = start? S_Idle : S_Win;
			S_Find_Blk: ns = curr_eq_15? S_Options : S_Find_Blk;
			S_Options: ns = S_Select;
			S_Select: ns = ck_valid? (switch_sel? S_Select : (select? S_Swap_R : S_Select)) : S_Select;
			S_Swap_R: ns = S_Swap_RW;
			S_Swap_RW: ns = S_Swap_W;
			S_Swap_W: ns = S_End_Turn;
			S_End_Turn: ns = S_Ck_Win;
		endcase
	// always_comb
	
	// Output Logic
	assign start_screen = (ps == S_Idle) | (ps == S_Randomize);
	assign game_screen = (ps == S_Ck_Win) | (ps == S_Find_Blk) | (ps == S_Options) | (ps == S_Select) | (ps == S_Swap_R) | (ps == S_Swap_RW)  | (ps == S_Swap_W)  | (ps == S_End_Turn);
	assign win_screen = (ps == S_Win);
	
	// Conditional State Outputs
	assign start_timer = start & (ps == S_Idle);
	assign init_addr_ck = (start & (ps == S_Idle))
								| (addr_eq_15 & (ps == S_Randomize))
								| (ps == S_End_Turn);
	assign init_addr_find = (ps == S_Ck_Win) & ~curr_gt_prev_by_1;
	assign init_addr_rand = (ps == S_Idle) & start & randomize;
	assign incr_addr = ((ps == S_Ck_Win) & curr_gt_prev_by_1 & ~(addr_eq_15 & curr_eq_15))
							| ((ps == S_Find_Blk) & ~curr_eq_15)
							| ((ps == S_Randomize) & ~addr_eq_15);
	assign load_temp = (ps == S_Find_Blk) & curr_eq_15;
	
	// Option Block Mapping
	assign top_valid = (ps == S_Options) & ~blk_top_row;
	assign top_not_valid = (ps == S_Options) & blk_top_row; 
	assign load_top = (ps == S_Options) & ~blk_top_row; 
	
	assign r_valid = (ps == S_Options) & ~blk_r_col;
	assign r_not_valid = (ps == S_Options) & blk_r_col; 
	assign load_r = (ps == S_Options) & ~blk_r_col;
	
	assign bot_valid = (ps == S_Options) & ~blk_bot_row;
	assign bot_not_valid = (ps == S_Options) & blk_bot_row; 
	assign load_bot = (ps == S_Options) & ~blk_bot_row;
	
	assign l_valid = (ps == S_Options) & ~blk_l_col;
	assign l_not_valid = (ps == S_Options) & blk_l_col; 
	assign load_l = (ps == S_Options) & ~blk_l_col;
	
	assign set_sel_top = (ps == S_Options);
	
	// Selection state control
	assign set_addr_sel = (ps == S_Select) & ck_valid & ~switch_sel & select;
	assign incr_sel = (ps == S_Select) & (~ck_valid | (ck_valid & switch_sel));
	
	// Execution cycle signals
	assign read = (ps == S_Swap_R);
	assign read_and_write = (ps == S_Swap_RW);
	assign write = (ps == S_Swap_W);
	
endmodule  // game_state_ctrl
	