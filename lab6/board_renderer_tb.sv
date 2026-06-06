`timescale 1 ps / 1 ps
//  -Lf altera_mf_ver in .do file
module board_renderer_tb ();

	logic [2:0] num_rows;
	logic [9:0] x;
	logic [8:0] y;
	logic [3:0] relative_pos;
	logic within_board, on_tile;
	
	// module instantiation
	board_renderer dut (.*);
	
	initial begin
		num_rows = 3'b100; #50;
		for (int i = 0; i < 640; i++) begin
			for (int j = 0; j < 480; j++) begin
				x = i; y = j; #50;
			end
		end
		$stop;
	end  // initial
endmodule  // board_renderer_tb