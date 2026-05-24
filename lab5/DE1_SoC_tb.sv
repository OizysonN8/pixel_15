module DE1_SoC_tb ();

	logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0] LEDR;
	logic [3:0] KEY;
	logic [9:0] SW;
	logic CLOCK_50;
	logic [7:0] VGA_R;
	logic [7:0] VGA_G;
	logic [7:0] VGA_B;
	logic VGA_BLANK_N;
	logic VGA_CLK;
	logic VGA_HS;
	logic VGA_SYNC_N;
	logic VGA_VS;
	
	DE1_SoC dut (.*);
	
	// clock
	initial CLOCK_50 = 1;
   always #50 CLOCK_50 = ~CLOCK_50;
	
	initial begin
		for (int i = 0; i < 5000; i++) begin
			@(posedge CLOCK_50);
		end
	end
	
endmodule