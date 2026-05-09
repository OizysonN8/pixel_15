/* This is a top level module that instantiates both BSA_ctrl and BSA_datapath to 
 * form a working Binary Search ALgorithm that can be directly controlled on the DE1-SoC
 * Inputs: KEY[0] is the reset signal, KEY[3] is the start signal, SW[7:0] is the eight bit number to search for
 * Outputs (task2): HEX0 and 1 display the address of the number if found (blank otherwise), LEDR[9] indicates we're done searching, 
 * LEDR[0] indicates whether we've found the number or not
 */
module task2 (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);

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
	
	logic [7:0] A, din;
	logic [4:0] dout;
	logic [6:0] to_display_zero, to_display_one;
	logic clk, reset, Start, A_at_addr, max_eq_min, A_lt_din, max_eq_n_sub_1, min_eq_n_pls_1,
			initialize, com_n, Found, Done;

	// Module instantiations
	BSA_ctrl c (.*);
	BSA_datapath dp (.*);
	// RAM module with data and write-enable ports skipped since we only need to read
	ram32x8 ram (.address(dout), .clock(CLOCK_50), .data(), .wren(), .q(din));
	// synchronized reset and s signals. synchronizers themselves not given a reset
	synch synch_reset (.clk(clk), .reset(), .in(~KEY[0]), .out(reset));
	synch synch_s (.clk(clk), .reset(), .in(~KEY[3]), .out(Start));
	seg7 display_zero (dout[3:0], to_display_zero);
	seg7 display_one ({3'b0, dout[4]}, to_display_one);
	
	// mux for display
	assign HEX0 = Found ? to_display_zero : 7'b1111111;
	assign HEX1 = Found ? to_display_one : 7'b1111111;
	
	assign clk = CLOCK_50;
	assign A = SW[7:0];
	assign LEDR[9] = Done;
	assign LEDR[0] = Found;
	
endmodule // task1