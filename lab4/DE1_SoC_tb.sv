/*module task1 (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);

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
	
*/