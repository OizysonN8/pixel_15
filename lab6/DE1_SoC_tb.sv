// Test bench for DE1_SoC
`timescale 1 ps / 1 ps
module DE1_SoC_tb ();

	// inputs and outputs
	logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0] LEDR;
	logic [3:0] KEY;
	logic [9:0] SW;
	logic CLOCK_50, CLOCK_25;
	logic [7:0] VGA_R;
	logic [7:0] VGA_G;
	logic [7:0] VGA_B;
	logic VGA_BLANK_N;
	logic VGA_CLK;
	logic VGA_HS;
	logic VGA_SYNC_N;
	logic VGA_VS;
	// module instantiation
	DE1_SoC dut (.*);
	
	// clock
	initial CLOCK_50 = 1;
   always #50 CLOCK_50 = ~CLOCK_50;
	
	initial CLOCK_25 <= 0;
	always @(posedge CLOCK_50) CLOCK_25 <= ~CLOCK_25;
	
	initial begin
	   KEY = 4'b1111; SW = 10'b0000000000; repeat(5) @(posedge CLOCK_50);
		KEY = 4'b0111; SW = 10'b0000000001; @(posedge CLOCK_50); // Randomize board
		KEY = 4'b1111; 							repeat(4) @(posedge CLOCK_50);
		KEY = 4'b1011; 							@(posedge CLOCK_50);
		KEY = 4'b1111; 							@(posedge CLOCK_50);
		repeat(50) @(posedge CLOCK_50);
		repeat(4) begin // cycle through selection options
			KEY = 4'b1101; @(posedge CLOCK_50);
			KEY = 4'b1111; repeat(10) @(posedge CLOCK_50);
		end
		$stop;
	end  // initial
	
endmodule // DE1_SoC_tb