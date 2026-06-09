/* Module that determines the colour for a portion of the screen using a ROM
 * module's corresponding address. Coordinates outside of the portion receive
 * the colour of the first address in the ROM.
 * Ports:
 * scan_x - an x coordinate of a pixel
 * scan_y - a y coordinate of a pixel
 * addr - the address corresponding to a colour in the colour scoring ROM
 */
module fill_screen (
	input  logic [9:0]  scan_x,     // scan position from video_driver
	input  logic [9:0]  scan_y,     // scan position from video_driver
	output logic [14:0] addr // addr to ROM, or sentinel value
	);

	always_comb begin
		if (scan_x >= 192 && scan_x < 448 && scan_y >= 176 && scan_y < 304) begin
		// if coordinate is within smaller frame (256x128 portion in center of VGA)
			addr = 15'((scan_x - 192) + (scan_y - 176) * 10'd256);
		end else begin // else if outside portion
			addr = 14'b0; // receives first address of ROM
		end
	end // always_comb

endmodule // fill_screen