/* Top level module of the FPGA that takes the onboard resources 
 * as input and outputs the lines drawn from the VGA port.
 * Implementation of task 3. Features growing star algorithms
 *
 * Inputs:
 *   KEY 			- On board keys of the FPGA
 *   SW 			- On board switches of the FPGA
 *   CLOCK_50 		- On board 50 MHz clock of the FPGA
 *
 * Outputs:
 *   HEX 			- On board 7 segment displays of the FPGA
 *   LEDR 			- On board LEDs of the FPGA
 *   VGA_R 			- Red data of the VGA connection
 *   VGA_G 			- Green data of the VGA connection
 *   VGA_B 			- Blue data of the VGA connection
 *   VGA_BLANK_N 	- Blanking interval of the VGA connection
 *   VGA_CLK 		- VGA's clock signal
 *   VGA_HS 		- Horizontal Sync of the VGA connection
 *   VGA_SYNC_N 	- Enable signal for the sync of the VGA connection
 *   VGA_VS 		- Vertical Sync of the VGA connection
 */
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW, CLOCK_50, 
	VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
	
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0] LEDR;
	input logic [3:0] KEY;
	input logic [9:0] SW;
	input CLOCK_50;
	output [7:0] VGA_R;
	output [7:0] VGA_G;
	output [7:0] VGA_B;
	output VGA_BLANK_N;
	output VGA_CLK;
	output VGA_HS;
	output VGA_SYNC_N;
	output VGA_VS;
	
	// Turn off unused 7-segment displays
	assign HEX0 = '1;
	assign HEX1 = '1;
	assign HEX2 = '1;
	assign HEX3 = '1;
	assign HEX4 = '1;
	assign HEX5 = '1;
	
	logic write, reset, ready, start, draw, done; // external inputs, status indicators
	logic busy, reset_start; // status indicators for reset
	logic [10:0] 	x1, x0, y1, y0, y_reset; // data in
	logic [10:0]	draw_x, draw_y; // data out
	
	// star drawer instantiation
	drawer star (CLOCK_50, reset, ready, done, start, draw, x0, y0, x1, y1);
	
	VGA_framebuffer fb (
		.clk50			(CLOCK_50), 
		.reset			(1'b0), 
		.x					(draw_x), 
		.y					(draw_y),
		.pixel_color	(busy ? 1'b0 : draw), // need to modify
		.pixel_write	(write),
		.VGA_R, 
		.VGA_G, 
		.VGA_B, 
		.VGA_CLK, 
		.VGA_HS, 
		.VGA_VS,
		.VGA_BLANK_n	(VGA_BLANK_N), 
		.VGA_SYNC_n		(VGA_SYNC_N));
				
	// synchronizer
	synch s2 (.clk(CLOCK_50), .reset(1'b0), .in(~KEY[1]), .out(reset));
	
	// clearer
	reset_VGA reset_signals (.clk(CLOCK_50), .reset(reset), .done(done), .start(reset_start), .busy(busy), .y(y_reset));
	
	// line drawer
	line_drawer lines (.clk(CLOCK_50), .reset(1'b0), .ready(ready), .start((busy ? reset_start : start)),
							.x0((busy ? 11'd0 : x0)), .y0((busy ? y_reset : y0)), .x1((busy ? 11'd639 : x1)), .y1((busy ? y_reset : y1)),
							.draw_x(draw_x), .draw_y(draw_y), .write(write), .done(done));
							
	assign LEDR[9] = ready;
	assign LEDR[8] = busy; // busy sanity check
	assign LEDR[0] = done;

endmodule  // DE1_SoC
