/* This is a top level module that instantiates both bit_counter_ctrl and 
 * bit_counter_datapath to form a working Bit Counter that can be directly
 * controlled on the DE1-SoC
 * Inputs: KEY[0] is the reset signal, KEY[3] is the start signal, SW[7:0] is the seven bit number to search in
 * Outputs: HEX0 displays the quantity of zeroes in the seven bit number, LEDR[9] indicates we're done searching
 */
module task1 (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);

	output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0]  LEDR;
	input  logic [3:0]  KEY;
	input  logic [9:0]  SW;
	input logic         CLOCK_50;

	// turn off unused 7 segment displays
	assign HEX1 = 7'b1111111;
	assign HEX2 = 7'b1111111;
	assign HEX3 = 7'b1111111;
	assign HEX4 = 7'b1111111;
	assign HEX5 = 7'b1111111;
	
	logic [7:0] A;
	logic [2:0] result;
	logic clk, reset, A_is_0, a_0, s, result_e0, load_A, shift_A, done; 

	// Module instantiations
	bit_counter_ctrl bcc (.*);
	bit_counter_datapath #(8) bcd (.*);
	// synchronized reset and s signals. synchronizers themselves not given a reset
	synch synch_reset (.clk(clk), .reset(), .in(~KEY[0]), .out(reset));
	synch synch_s (.clk(clk), .reset(), .in(~KEY[3]), .out(s));
	seg7 display ({1'b0, result}, HEX0);
	
	assign clk = CLOCK_50;
	assign A = SW[7:0];
	assign LEDR[9] = done;
	
	
endmodule // task1