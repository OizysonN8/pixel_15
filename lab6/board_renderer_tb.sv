`timescale 1 ps / 1 ps
//  -Lf altera_mf_ver in .do file
module board_renderer_tb ();

	logic clk;  // clock_50
	// new framebuffer runs on slower clock cycle
	logic [2:0] num_rows;
	logic [9:0] x;
	logic [8:0] y;
	logic [7:0] r, g, b;
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	// module instantiation
	board_renderer dut (.*);
	
	initial begin
		num_rows = 3'b100; @(posedge clk);
		for (int i = 0; i < 640; i++) begin
			for (int j = 0; j < 480; j++) begin
				x = i; y = j; @(posedge clk);
			end
		end
		$stop;
	end  // initial
endmodule  // board_renderer_tb