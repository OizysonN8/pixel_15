/* Top level module of the FPGA that takes the onboard resources 
 * as input and outputs the lines drawn from the VGA port.
 * Verifies correct behaviour for task 2 with line drawer implementation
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
module DE1_SoCbeta (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW, CLOCK_50, 
	VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
	
	// input and output logic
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
	
	// HEX displays
	assign HEX0 = '1;
	assign HEX1 = '1;
	assign HEX2 = '1;
	assign HEX3 = '1;
	assign HEX4 = '1;
	assign HEX5 = '1;
	
	logic write, reset, ready, start, done; // external inputs, status indicators
	logic [10:0] 	x1, x0, y1, y0; // hard-coded data in
	logic [10:0]	draw_x, draw_y; // data out
	// framebuffer
	VGA_framebuffer fb (
		.clk50			(CLOCK_50), 
		.reset			(1'b0), 
		.x					(draw_x), 
		.y					(draw_y),
		.pixel_color	(SW[0]),
		.pixel_write	(write),
		.VGA_R, 
		.VGA_G, 
		.VGA_B, 
		.VGA_CLK, 
		.VGA_HS, 
		.VGA_VS,
		.VGA_BLANK_n	(VGA_BLANK_N), 
		.VGA_SYNC_n		(VGA_SYNC_N));
	// synchronizers	
	synch s1 (.clk(CLOCK_50), .reset, .in(~KEY[0]), .out(start));
	synch s2 (.clk(CLOCK_50), .reset, .in(~KEY[1]), .out(reset));
	// line drawer
	line_drawer lines (.clk(CLOCK_50), .reset(reset), .ready(ready), .start(start),
							.x0(x0), .y0(y0), .x1(x1), .y1(y1), .draw_x(draw_x), .draw_y(draw_y), .write(write), .done(done));
							
	// Display status indicators
	assign LEDR[9] = ready;
	assign LEDR[0] = done;
	
	// Switch between test cases
	always_ff @(posedge CLOCK_50) begin
		if (SW[4:1] == 4'b0000) begin // Horizontal line - WORKS
		  x0 = 120; y0 = 240;
		  x1 = 520; y1 = 240;
		end else if (SW[4:1] == 4'b0001) begin // Vertical Line - WORKS
		  x0 = 320; y0 = 40;
		  x1 = 320; y1 = 440;
		end else if (SW[4:1] == 4'b0010) begin // Steep negative slope - WORKS
		  x0 = 420; y0 = 413;
		  x1 = 220; y1 = 67;
		end else if (SW[4:1] == 4'b0011) begin // Gradual negative slope - WORKS
		  x0 = 147; y0 = 140;
		  x1 = 493; y1 = 340;
		end else if (SW[4:1] == 4'b0100) begin // Steep positive slope - WORKS
		  x0 = 220; y0 = 413;
		  x1 = 420; y1 = 67;
		end else if (SW[4:1] == 4'b0101) begin // Gradual positive slope - WORKS
		  x0 = 147; y0 = 340;
		  x1 = 493; y1 = 140;
		end else if (SW[4:1] == 4'b0110) begin // Star - Line 1 (steep positive slope)
		  x0 = 320; y0 = 36;
		  x1 = 440; y1 = 405;
		end else if (SW[4:1] == 4'b0111) begin // Star - Line 2 (gradual negative slope)
		  x0 = 440; y0 = 405;
		  x1 = 126; y1 = 177;
		end else if (SW[4:1] == 4'b1000) begin // Star - Line 3 (horizontal)
		  x0 = 126; y0 = 177;
		  x1 = 514; y1 = 177;
		end else if (SW[4:1] == 4'b1001) begin // Star - Line 4 (gradual positive slope)
		  x0 = 514; y0 = 177;
		  x1 = 200; y1 = 405;
		end else if (SW[4:1] == 4'b1010) begin // Star - Line 5 (steep negative slope)
		  x0 = 200; y0 = 405;
		  x1 = 320; y1 = 36;
		end
	end // always_ff

endmodule  // DE1_SoCbeta
