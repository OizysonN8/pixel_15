/* Controller for the Game State ASMD
 * 
 * External Inputs: ( From DE1-SoC)
 * clk               - clock, takes CLOCK_50
 *
 * Status Signals: (To game_state_ctrl)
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
 * Control Signals: (From game_state_ctrl)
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
 * end_turn          - lowered the write enable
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
module game_state_datapath (

	// External inputs (clock)
	input logic clk, 
	
	// Control signals
	input logic start_timer, init_addr_ck, init_addr_rand, init_addr_find, incr_addr, load_temp,
					top_valid, top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid,
					bot_not_valid, load_bot, l_valid, l_not_valid, load_l, set_sel_top, set_addr_sel,
					incr_sel, read, read_and_write, write, end_turn,
	
	// Data in
	input logic [3:0] tile_num_in, lfsr_in,	

	// Status indicators
	output logic curr_gt_prev_by_1, addr_eq_15, curr_eq_15, blk_top_row, blk_r_col, blk_bot_row,
	             blk_l_col, ck_valid,
	
	// Data out
	output logic [3:0] addr, addr_sel, tile_num_out, 
	output logic wren
);

   // Internal registers
	logic [4:0] prev; // previous value read from RAM
	logic [3:0] options [0:3]; // Addresses of tiles that can potentionally be selected
	logic [1:0] option_num; // Option selected
	logic [3:0] addr_temp, // temporarily held address value
					valid, // Bus determining whether each option is valid
					tile_num_temp; // temporarily held tile_num (RAM output)
	
	
	// datapath RTL logic
	always_ff @(posedge clk) begin
		if (init_addr_ck) begin
			prev <= 5'b11111;
			addr <= 4'b0000;
			wren <= 0;
		end
		if (init_addr_rand) begin
			addr <= 4'b0000;
			tile_num_out <= lfsr_in;
			wren <= 1;
		end
		if (init_addr_find) begin
			addr <= 4'b0000;
	   end
		if (incr_addr) begin
			addr <= addr + 1'b1;
			tile_num_out <= lfsr_in;
			prev <= {1'b0, tile_num_in};
	   end
		if (load_temp) begin
			addr_temp <= addr;
		end
		
		if (top_valid) begin
			valid[0] <= 1'b1;
		end
		if (top_not_valid) begin
			valid[0] <= 1'b0;
		end
		if (load_top) begin
			options[0] <= addr_temp - 4'd4;
		end
		if (r_valid) begin
			valid[1] <= 1'b1;
		end
		if (r_not_valid) begin
			valid[1] <= 1'b0;
		end
		if (load_r) begin
			options[1] <= addr_temp + 4'b1;
		end
		if (bot_valid) begin
			valid[2] <= 1'b1;
		end
		if (bot_not_valid) begin
			valid[2] <= 1'b0;
		end
		if (load_bot) begin
			options[2] <= addr_temp + 4'd4;
		end
		if (l_valid) begin
			valid[3] <= 1'b1;
		end
		if (l_not_valid) begin
			valid[3] <= 1'b0;
		end
		if (load_l) begin
			options[3] <= addr_temp - 4'b1;
		end
		if (set_sel_top) begin
			addr_sel <= addr_temp - 4'd4;
			option_num <= 1'd0;
		end
		if (incr_sel) begin
			addr_sel <= options[option_num + 1'd1];
			option_num <= option_num + 1'd1;
		end
		if (set_addr_sel) begin
			addr <= addr_sel;  // to sel's tile
		end
		if (read) begin
			tile_num_temp <= tile_num_in;  // from RAM
			wren <= 1'b1;  // prepare to write blank tile in sel tile's place
			tile_num_out <= 4'b1111; 
		end
		if (read_and_write) begin
			wren <= 1'b0;  // prepare to write sel tile to blank tile
			tile_num_out <= tile_num_temp;  // to RAM
			addr <= addr_temp;  // to blank tile's location
		end
		if (write) begin
			wren <= 1'b1;  // write sel tile
		end
		if (end_turn) begin
			prev <= 5'b11111;
			addr <= 4'b0000;
			wren <= 1'b0;  // yay we're done
		end
	end  // always_ff
	
	// start is user input
	assign curr_gt_prev_by_1 = {1'b0, tile_num_in} == prev + 1'b1;
	assign addr_eq_15 = addr == 4'b1111;
	assign curr_eq_15 = tile_num_in == 4'b1111;
	assign blk_top_row = addr_temp[3:2] == 2'b00;
	assign blk_r_col = addr_temp[1:0] == 2'b11;
	assign blk_bot_row = addr_temp[3:2] == 2'b11; 
	assign blk_l_col = addr_temp[1:0] == 2'b00; 
	assign ck_valid = valid[option_num] == 1'b1; 
	// switch_sel is user input, 
	// select is user input,	
	
endmodule  // game_state_datapath
