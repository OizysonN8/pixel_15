`timescale 1 ps / 1 ps
//  -Lf altera_mf_ver in .do file

// Test bench for the board renderer
module fill_screen_tb ();

	logic [9:0] x;
	logic [9:0] y;
	logic [15:0] addr;
	
	// module instantiation
	fill_screen dut (.scan_x(x),
							.scan_y(y),
							.addr(addr));
	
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
	
endmodule  //fill_screen_tb