`timescale 1 ps / 1 ps
//  -Lf altera_mf_ver in .do file

// Test bench for the board renderer
module board_renderer_tb ();

	logic [9:0] x;
	logic [8:0] y;
	logic [3:0] relative_pos;
	logic within_board, on_tile;
	
	// module instantiation
	board_renderer dut (.*);
	
	// Cycles through every pixel in the 640x480 VGA
	initial begin
		#50;
		for (int i = 0; i < 640; i++) begin
			for (int j = 0; j < 480; j++) begin
				x = i; y = j; #50;
			end
		end
		$stop;
	end  // initial
	
endmodule  // board_renderer_tb