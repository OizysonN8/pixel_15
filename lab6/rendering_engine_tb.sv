`timescale 1 ps / 1 ps
// Test bench for the rendering engine
module rendering_engine_tb ();
	logic        clk, slow_clk, reset;
	logic [1:0]  game_state;
	logic [3:0]  addr_sel, relative_pos, tile_num;
	logic [9:0]  scan_x;
	logic [9:0]  scan_y;
	logic [7:0]  R, G, B;

	// module instantiation
	rendering_engine dut (.*);
	
	// clock
	initial clk = 1;
   always #50 clk = ~clk;
	
	initial slow_clk = 1;
	always #100 slow_clk = ~slow_clk;
	
	// cycle through every pixel in the 640x480 monitor
	initial begin
		reset <= 1; game_state <= 2'b00; addr_sel <= 4'b1111; @(posedge clk);
		reset <= 0;
		for (int i = 0; i < 640; i++) begin
			for (int j = 0; j < 480; j++) begin
				scan_x = i; scan_y = j; @(posedge clk);
			end
		end
		$stop;
	end  // initial



endmodule // rendering_engine_tb