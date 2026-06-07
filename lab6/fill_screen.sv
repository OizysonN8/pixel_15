/* Module that fills the screen using a ROM module that holds encodings for each
 * pixel's desired colour.
 */
module fill_screen (
	input  logic        reset, clk,
	input  logic [9:0]  scan_x,     // scan position from video_driver
	input  logic [9:0]  scan_y,     // scan position from video_driver
	output logic [13:0] addr // addr to ROM, or sentinel value
	);

endmodule // fill_screen