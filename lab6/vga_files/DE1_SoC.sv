module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW,
                CLOCK_50, VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0] LEDR;
	input logic [3:0] KEY;
	input logic [9:0] SW;

	input logic CLOCK_50;
	output logic [7:0] VGA_R, VGA_G, VGA_B;
	output logic VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS;

	logic reset, start, switch_sel, select;
	logic reset_inter, start_inter, switch_sel_inter, select_inter;
	logic CLOCK_25;
	logic [9:0] x;  // sc;an x from video_driver — fed into rendering_engine
	logic [8:0] y;  // scan y from video_driver — fed into rendering_engine
	logic [7:0] r, g, b;

	logic [7:0] re_R, re_G, re_B;

	logic [3:0] relative_pos, tile_num, addr, addr_sel, tile_num_out, tile_num_in, lfsr_out;
	logic wren;
	
	synch rt (.clk(CLOCK_50), 
				 .reset('0), 
				 .in(~KEY[3]),
				 .out(reset_inter));
				 
	pulse rtp (.clk(CLOCK_50), 
			 .reset('0), 
			 .in(reset_inter),
			 .out(reset));
	
	synch st (.clk(CLOCK_50), 
				 .reset('0), 
				 .in(~KEY[2]),
				 .out(start_inter));
	
	pulse stp (.clk(CLOCK_50), 
			 .reset('0), 
			 .in(start_inter),
			 .out(start));
	
	synch sl (.clk(CLOCK_50), 
				 .reset('0), 
				 .in(~KEY[1]),
				 .out(switch_sel_inter));
				 
	pulse slp (.clk(CLOCK_50), 
			 .reset('0), 
			 .in(switch_sel_inter),
			 .out(switch_sel));
	
	synch sel (.clk(CLOCK_50), 
				 .reset('0), 
				 .in(~KEY[0]),
				 .out(select_inter));
				 
	pulse selp (.clk(CLOCK_50), 
			 .reset('0), 
			 .in(select_inter),
			 .out(select));
			 
	fourLFSR random_four (.clk(CLOCK_50), 
			    .reset(reset),
				 .out(lfsr_out));
				 
	logic start_screen, game_screen, win_screen;
	logic [1:0] do_what;
	
	always_comb
		case({start_screen, game_screen, win_screen})
			3'b100: do_what = 2'b00;
			3'b010: do_what = 2'b01;
			3'b001: do_what = 2'b10;
			default do_what = 2'b00;
		endcase
	// always_comb
	
	game_state state (.clk(CLOCK_50), 
				  .reset(reset), 
				  .start(start),
				  .lfsr_in(lfsr_out),
				  .switch_sel(switch_sel),
				  .select(select),
				  .randomize(SW[0]),
				  .tile_num_in(tile_num_in),
				  .start_screen(start_screen), 
				  .game_screen(game_screen), 
				  .win_screen(win_screen),
				  .addr(addr), 
				  .addr_sel(addr_sel),
				  .tile_num_out(tile_num_out), 
				  .wren(wren)
					);
	 
	// For operation on the hardware, use an onboard PLL (a clock generator).
	// CLOCK25_PLL c25_gen (.refclk(CLOCK_50), .rst(reset), .outclk_0(CLOCK_25), .locked());	
	// For simulation, comment out the module declaration above and uncomment the lines below.
	initial CLOCK_25 <= 0;
	always @(posedge CLOCK_50) CLOCK_25 <= ~CLOCK_25;

	video_driver #(.WIDTH(640), .HEIGHT(480))
	  v1 (.CLOCK_50, .CLOCK_25, .reset, .x, .y, .r, .g, .b,
			.VGA_R, .VGA_G, .VGA_B, .VGA_BLANK_N,
			.VGA_CLK, .VGA_HS, .VGA_SYNC_N, .VGA_VS);

	rendering_engine re (
	  .clk          (CLOCK_50),
	  .slow_clk		 (CLOCK_25),
	  .reset        (reset),
	  .game_state   (do_what),
	  .addr_sel     (addr_sel),
	  .relative_pos (relative_pos),
	  .tile_num     (tile_num),
	  .scan_x       (x),        // CHANGED: pass video_driver scan position in
	  .scan_y       (y),// CHANGED: zero-extend 9-bit y to 10-bit
	  .R            (re_R),
	  .G            (re_G),
	  .B            (re_B)
	);
	
	// Stored game state
	ram16x4rw pos_to_num (.wren(wren),
							    .raddr(relative_pos),
							    .waddr(addr),
							    .win(tile_num_out),
							    .rout(tile_num),
							    .wout(tile_num_in)
							    );

	// CHANGED: combinational — r/g/b respond to x/y within same CLOCK_25 cycle
	assign r = re_R;
	assign g = re_G;
	assign b = re_B;

	assign HEX0 = '1; assign HEX1 = '1; assign HEX2 = '1;
	assign HEX3 = '1; assign HEX4 = '1; assign HEX5 = '1;

	endmodule  // DE1_SoC
