module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW,
                CLOCK_50, VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0] LEDR;
	input logic [3:0] KEY;
	input logic [9:0] SW;

	input CLOCK_50;
	output [7:0] VGA_R, VGA_G, VGA_B;
	output VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS;

	logic reset;
	logic CLOCK_25;
	logic [9:0] x;  // sc;an x from video_driver — fed into rendering_engine
	logic [8:0] y;  // scan y from video_driver — fed into rendering_engine
	logic [7:0] r, g, b;

	logic [7:0] re_R, re_G, re_B;

	logic [3:0] relative_pos, tile_num;
	 
	// For operation on the hardware, use an onboard PLL (a clock generator).
	CLOCK25_PLL c25_gen (.refclk(CLOCK_50), .rst(reset), .outclk_0(CLOCK_25), .locked());	
	// For simulation, comment out the module declaration above and uncomment the lines below.
	//initial
	//	CLOCK_25 <= 0;
	//always @(posedge CLOCK_50)
	//	CLOCK_25 <= ~CLOCK_25;

	video_driver #(.WIDTH(640), .HEIGHT(480))
	  v1 (.CLOCK_50, .CLOCK_25, .reset, .x, .y, .r, .g, .b,
			.VGA_R, .VGA_G, .VGA_B, .VGA_BLANK_N,
			.VGA_CLK, .VGA_HS, .VGA_SYNC_N, .VGA_VS);

	rendering_engine re (
	  .clk          (CLOCK_50),
	  .slow_clk		 (CLOCK_25),
	  .reset        (reset),
	  .game_state   (SW[1:0]),
	  .addr_sel     (4'b0011),
	  .relative_pos (relative_pos),
	  .tile_num     (tile_num),
	  .scan_x       (x),        // CHANGED: pass video_driver scan position in
	  .scan_y       (y),// CHANGED: zero-extend 9-bit y to 10-bit
	  .R            (re_R),
	  .G            (re_G),
	  .B            (re_B)
	);

	// Stored game state
	ram16x4rw pos_to_num (.wren('0),
							  .raddr(relative_pos),
							  .waddr('0),
							  .win('0),
							  .rout(tile_num),
							  .wout()
							  );

	// CHANGED: combinational — r/g/b respond to x/y within same CLOCK_25 cycle
	assign r = re_R;
	assign g = re_G;
	assign b = re_B;

	assign HEX0 = '1; assign HEX1 = '1; assign HEX2 = '1;
	assign HEX3 = '1; assign HEX4 = '1; assign HEX5 = '1;
	assign reset = 0;

	endmodule  // DE1_SoC