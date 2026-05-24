/* Top level module of the FPGA that takes the onboard resources 
 * as input and outputs the lines drawn from the VGA port.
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
	
	assign HEX0 = '1;
	assign HEX1 = '1;
	assign HEX2 = '1;
	assign HEX3 = '1;
	assign HEX4 = '1;
	assign HEX5 = '1;
	
	logic write, reset, ready, start, draw, done;
	logic [10:0] 	x1, x0, y1, y0;
	logic [10:0]	draw_x, draw_y;
	
	// drawer star (CLOCK_50, reset, ready, done, start, draw, x0, y0, x1, y1);
	
	VGA_framebuffer fb (
		.clk50			(CLOCK_50), 
		.reset			(1'b0), 
		.x					(draw_x), 
		.y					(draw_y),
		.pixel_color	(SW[0]), // need to modify
		.pixel_write	(write),
		.VGA_R, 
		.VGA_G, 
		.VGA_B, 
		.VGA_CLK, 
		.VGA_HS, 
		.VGA_VS,
		.VGA_BLANK_n	(VGA_BLANK_N), 
		.VGA_SYNC_n		(VGA_SYNC_N));
				
	synch s1 (.clk(CLOCK_50), .reset, .in(~KEY[0]), .out(start));
	synch s2 (.clk(CLOCK_50), .reset, .in(~KEY[1]), .out(reset));
	line_drawer lines (.clk(CLOCK_50), .reset(reset), .ready(ready), .start(start),
							.x0(x0), .y0(y0), .x1(x1), .y1(y1), .draw_x(draw_x), .draw_y(draw_y), .write(write), .done(done));
							
	assign LEDR[9] = ready;
	assign LEDR[0] = done;
	// Switch between test cases
	logic [10:0] x_star_values [4:0];
	logic [10:0] y_star_values [4:0];
	
	// hard coded star values
	// verilog hated it when I assigned all the variables in one line;
	assign x_star_values[0] = 11'd492;
	assign x_star_values[1] = 11'd148;
	assign x_star_values[2] = 11'd492;
	assign x_star_values[3] = 11'd320;
	assign x_star_values[4] = 11'd148;
	
	assign y_star_values[0] = 11'd68; 
	assign y_star_values[1] = 11'd240; 
	assign y_star_values[2] = 11'd412; 
	assign y_star_values[3] = 11'd68; 
	assign y_star_values[4] = 11'd412;
	always_ff @(posedge CLOCK_50) begin
		if (SW[3:1] == 3'b000) begin // Horizontal line - WORKS
			x1 = x_star_values[0];
			y1 = y_star_values[0];
			x0 = x_star_values[1];
			y0 = y_star_values[1];
		end else if (SW[3:1] == 3'b001) begin // Vertical Line - DEFUNCT
			x1 = x_star_values[1];
			y1 = y_star_values[1];
			x0 = x_star_values[2];
			y0 = y_star_values[2];
		end else if (SW[3:1] == 3'b010) begin // Steep negative slope - DEFUNCT
			x1 = x_star_values[2];
			y1 = y_star_values[2];
			x0 = x_star_values[3];
			y0 = y_star_values[3];
		end else if (SW[3:1] == 3'b011) begin // Gradual negative slope - WORKS
			x1 = x_star_values[3];
			y1 = y_star_values[3];
			x0 = x_star_values[4];
			y0 = y_star_values[4];
		end else if (SW[3:1] == 3'b100) begin // Steep positive slope - DEFUNCT
			x1 = x_star_values[4];
			y1 = y_star_values[4];
			x0 = x_star_values[0];
			y0 = y_star_values[0];
		end else if (SW[3:1] == 3'b101) begin // Gradual positive slope - DEFUNCT
			x1 = 147;
			y1 = 340;
			x0 = 493;
			y0 = 140;
		end
	end

endmodule  // DE1_SoC
