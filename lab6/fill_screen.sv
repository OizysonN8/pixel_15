/* Module that fills the screen using a ROM module that holds encodings for each
 * pixel's desired colour.
 */
module fill_screen (
	input  logic        reset, clk,
	input  logic [9:0]  scan_x,     // scan position from video_driver
	input  logic [9:0]  scan_y,     // scan position from video_driver
	output logic [13:0] addr // addr to ROM, or sentinel value
	);
/*
	logic col_zero, col_one, col_two, col_three;
	logic row_zero, row_one, row_two, row_three;
	
	logic [1:0] num_x;
	logic [1:0] num_y;
	assign relative_pos = {num_y, num_x};
	assign num_y = row_three? 2'b11 : (row_two? 2'b10 : (row_one? 2'b01 : 2'b00));
	assign num_x = col_three? 2'b11 : (col_two? 2'b10 : (col_one? 2'b01 : 2'b00));
	
	logic [7:0] s;
	assign s = (11'd460 / num_rows) - 10;	
	
	// signal assignments
	assign within_board = (10'd85 <= x) & (x <= 10'd555) & (9'd5 <= y) & (y <= 9'd474);
	assign on_tile = (10'd95 <= x) & (x <= 10'd545) & (9'd15 <= y) & (y <= 9'd464) & 
							(col_zero | col_one | col_two | col_three) & (row_zero | row_one | row_two | row_three);
	
	assign col_zero = 10'd95 <= x & x <= 10'd95 + s;
	assign col_one = 10'd210 <= x & x <= 10'd210 + s;
	assign col_two = 10'd325 <= x & x <= 10'd325 + s; 
	assign col_three = 10'd440 <= x & x <= 10'd440 + s; 
	
	assign row_zero = 10'd15 <= y & y <= 10'd15 + s;
	assign row_one = 10'd130 <= y & y <= 10'd130 + s;
	assign row_two = 10'd245 <= y & y <= 10'd245 + s; 
	assign row_three = 10'd360 <= y & y <= 10'd360 + s;
*/
endmodule // fill_screen