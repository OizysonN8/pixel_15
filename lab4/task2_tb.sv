// Testbench to test task 2 top level module.
`timescale 1 ps / 1 ps
module task2_tb ();
	
	// DE1-SoC components
	logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0]  LEDR;
	logic [3:0]  KEY;
	logic [9:0]  SW;
	logic        CLOCK_50;
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 CLOCK_50 <= 0;
	 forever #(CLOCK_PERIOD/2) CLOCK_50 <= ~CLOCK_50;
	end
	
	// Module instantiation with DE1-SoC components
	task2 dut (.*);
	
	initial begin
		// KEY[0] is reset, KEY[3] is s
		// SW[7:0] are A
		KEY = 4'b1110; SW = 10'b0001011010; repeat(5) @(posedge CLOCK_50);
		KEY = 4'b0111; 							@(posedge CLOCK_50);
		repeat(16) @(posedge CLOCK_50);
		
		$stop;
	end  // initial
	
endmodule  // task2_tb
	