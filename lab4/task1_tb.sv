// Testbench to test task 1 top level module.
module task1_tb ();
	
	// DE1-SoC components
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
	end  // initial
	
	// Module instantiation with DE1-SoC components
	task1 dut (.*);
	
	initial begin
		// KEY[0] is reset, KEY[3] is s
		// SW[7:0] are A
		// four ones
		KEY = 4'b1110; SW = 10'b0000000000; @(posedge CLOCK_50);
		KEY[0] = 1'b1; 							@(posedge CLOCK_50);
							SW = 10'b0000011110; @(posedge CLOCK_50);
														@(posedge CLOCK_50);
		KEY[3] = 1'b0;								@(posedge CLOCK_50);
		KEY[3] = 1'b1;								@(posedge CLOCK_50);
		wait(LEDR[9] == 1'b1);
		// single one
		KEY[0] = 1'b1; 							@(posedge CLOCK_50);
							SW = 10'b0000000010; @(posedge CLOCK_50);
														@(posedge CLOCK_50);
		KEY[3] = 1'b0;								@(posedge CLOCK_50);
		KEY[3] = 1'b1;								@(posedge CLOCK_50);
		wait(LEDR[9] == 1'b1);
		// all ones
		KEY[0] = 1'b1; 							@(posedge CLOCK_50);
							SW = 10'b0011111111; @(posedge CLOCK_50);
														@(posedge CLOCK_50);
		KEY[3] = 1'b0;								@(posedge CLOCK_50);
		KEY[3] = 1'b1;								@(posedge CLOCK_50);
		wait(LEDR[9] == 1'b1);
		// zero ones
		KEY[0] = 1'b1; 							@(posedge CLOCK_50);
							SW = 10'b0000000000; @(posedge CLOCK_50);
														@(posedge CLOCK_50);
		KEY[3] = 1'b0;								@(posedge CLOCK_50);
		KEY[3] = 1'b1;								@(posedge CLOCK_50);
		wait(LEDR[9] == 1'b1);
		
		$stop;
	end  // initial
	
endmodule  // task1_tb
	