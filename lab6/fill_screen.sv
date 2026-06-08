/* Module that fills the screen using a ROM module that holds encodings for each
 * pixel's desired colour.
 */
module fill_screen (
	input  logic        reset, clk,
	input  logic [9:0]  scan_x,     // scan position from video_driver
	input  logic [9:0]  scan_y,     // scan position from video_driver
	output logic [14:0] addr // addr to ROM, or sentinel value
	);

	always_comb begin
		if (scan_x >= 192 && scan_x < 448 && scan_y >= 176 && scan_y < 304) begin
		// if coordinate is within smaller frame
			addr = 15'((scan_x - 192) + (scan_y - 176) * 10'd256);
		end else begin
			addr = 14'b0;
		end
	end

endmodule // fill_screen