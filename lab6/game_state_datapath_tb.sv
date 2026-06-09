// Test bench for game_state_datapath
module game_state_datapath_tb ();

	// External inputs (clock)
	logic clk;
	
	// Control signals
	logic start_timer, init_addr_ck, init_addr_rand, init_addr_find, incr_addr, load_temp,
					top_valid, top_not_valid, load_top, r_valid, r_not_valid, load_r, bot_valid,
					bot_not_valid, load_bot, l_valid, l_not_valid, load_l, set_sel_top, set_addr_sel,
					incr_sel, read, read_and_write, write, end_turn;
	
	// Data in
	logic [3:0] tile_num_in, lfsr_in;

	// Status indicators
	logic curr_gt_prev_by_1, addr_eq_15, curr_eq_15, blk_top_row, blk_r_col, blk_bot_row,
	             blk_l_col, ck_valid;
	
	// Data out
	logic [3:0] addr, addr_sel, tile_num_out;
	logic wren;

	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	game_state_datapath dut (.*);
	
	logic [23:0] group;
	assign start_timer = group[0];
	assign init_addr_ck = group[1]; 
	assign init_addr_find = group[2]; 
	assign incr_addr = group[3];
	assign load_temp = group[4];
	assign top_valid = group[5]; 
	assign top_not_valid = group[6];
	assign load_top = group[7];
	assign r_valid = group[8];
	assign r_not_valid = group[9];
	assign load_r = group[10];
	assign bot_valid = group[11];
	assign bot_not_valid = group[12];
	assign load_bot = group[13];
	assign l_valid = group[14];
	assign l_not_valid = group[15];
	assign load_l = group[16];
	assign set_sel_top = group[17];
	assign set_addr_sel = group[18];
	assign incr_sel = group[19];
	assign read = group[20];
	assign read_and_write = group[21];
	assign write = group[22];
	assign end_turn = group[23];
	
	initial begin
		lfsr_in = 4'b0011;
		init_addr_rand = 1'b0;
		tile_num_in = 4'b1111; group = 24'b000000000000000000000001; @(posedge clk);// 24 bits
		for (int i = 0; i < 24; i++) begin
									  group = group << 1; @(posedge clk);
		end
									  group = 24'b000000000000000100000000; @(posedge clk);// 24 bits
		for (int j = 0; j < 16; j++) begin
 			tile_num_in = j; group = 24'b000000000000000000001000; @(posedge clk);// 24 bits
								  group = 24'b000000000000000000010000; @(posedge clk);// 24 bits
		end
		init_addr_rand = 1'b1; @(posedge clk);
								@(posedge clk);
		$stop;
										
	end // initial
	
endmodule // game_state_datapath_tb