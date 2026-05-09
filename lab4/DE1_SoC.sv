/* This is a top level module that instantiates both task1 and 
 * task2 to form a working Bit Counter and Binary Search Algorithm that can be directly
 * controlled on the DE1-SoC
 * Inputs: KEY[0] is the reset signal, KEY[3] is the start signal, SW[7:0] is the eight bit number to search in or for
 * Outputs (task1): HEX0 displays the quantity of zeroes in the seven bit number, LEDR[9] indicates we're done searching
 * Outputs (task2): HEX0 and 1 display the address of the number if found (blank otherwise), LEDR[9] indicates we're done searching, 
 * LEDR[0] indicates whether we've found the number or not
 */
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);

	output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0]  LEDR;
	input  logic [3:0]  KEY;
	input  logic [9:0]  SW;
	input logic         CLOCK_50;
	
	// turn off unused 7 segment displays
	assign HEX2 = 7'b1111111;
	assign HEX3 = 7'b1111111;
	assign HEX4 = 7'b1111111;
	assign HEX5 = 7'b1111111;
	
	// intermediate logic
	logic [6:0] disp_task1;
	logic [13:0] disp_task2;
	logic [9:0]  led1;
	logic [9:0]  led2;
	// dummy ports
	logic [6:0] dummy1, dummy2, dummy3, dummy4, dummy5;
	logic [6:0] sunny2, sunny3, sunny4, sunny5;
	
	task1 one (disp_task1, dummy1, dummy2, dummy3, dummy4, dummy5, KEY, SW, led1, CLOCK_50);  // (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50)
	task2 two (disp_task2[6:0], disp_task2[13:7], sunny2, sunny3, sunny4, sunny5, KEY, SW, led2, CLOCK_50);  // (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50)
	
	assign HEX0 = SW[9]? disp_task2[6:0] : disp_task1;  // HIGH: task2, LOW: task1
	assign HEX1 = SW[9]? disp_task2[13:7] : 7'b1111111;  // HIGH: task2, LOW: task1
	assign LEDR = SW[9]? led2 : led1;  // HIGH: led2, LOW: led1

endmodule  // DE1_SoC