// Testbench to test overall top level module, DE1_SoC.
`timescale 1 ps / 1 ps
module DE1_SoC_tb ();

	logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0]  LEDR;
	logic [3:0]  KEY;
	logic [9:0]  SW;
	logic         CLOCK_50;
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 CLOCK_50 <= 0;
	 forever #(CLOCK_PERIOD/2) CLOCK_50 <= ~CLOCK_50;
	end
	
	DE1_SoC dut (.*);
	
	initial begin
		// KEY[0] is reset, KEY[3] is s
		// SW[7:0] are A
		// ones searcher
		KEY = 4'b1110; SW = 10'b0000000000; @(posedge CLOCK_50);
		KEY[0] = 1'b1; 							@(posedge CLOCK_50);
							SW = 10'b0000011110; @(posedge CLOCK_50);
														@(posedge CLOCK_50);
		KEY[3] = 1'b0;								@(posedge CLOCK_50);
		KEY[3] = 1'b1;								@(posedge CLOCK_50);
		wait(LEDR[9] == 1'b1);
														@(posedge CLOCK_50);
		// binary search algorithm
		SW[9] = 1'b1;
		KEY = 4'b1110; SW = 10'b1001011010; repeat(5) @(posedge CLOCK_50);
		KEY = 4'b0111; 							@(posedge CLOCK_50);
		repeat(16) @(posedge CLOCK_50);
		$stop;
	end
	
endmodule  // DE1_SoC_tb