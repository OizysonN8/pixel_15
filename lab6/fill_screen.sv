/* Module that fills the screen using a ROM module that holds encodings for each
 * pixel's desired colour
 */
module fill_screen (
	input logic start_screen, reset, clk, // external inputs
	input logic [23:0] data_in, // RGB values from ROM
	output logic ready, done, write, // status indicators
	output logic [7:0] R, G, B, // RGB values to VGA buffer
	output logic [11:0] x, y, // coordinates
	output logic [19:0] addr // ROM addr
	);
	
	logic incr_x, incr_y; /// control signals
	logic y_ge_479, x_ge_639; // status signals
	
	
	// controller
	
	// states
	enum logic [1:0] {S_Idle, S_Write, S_Incr, S_Done} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		if (reset)
			ps <= S_Idle;
		else
			ps <= ns;
	end  // always_ff

	// next state logic
	always_comb
		case (ps)
			S_Idle: ns = start_screen ? S_Write : S_Idle;
			S_Write: ns = x_ge_639 ? S_Incr : S_Write;
			S_Incr: ns = y_ge_479 ? S_Write : S_Done;
			S_Done: ns = start_screen ? S_Done : S_Idle;
		endcase
		
	assign done = (ps == S_Done);
	assign ready = (ps == S_Idle);
	assign init_addr = (ps == S_Idle) && start_screen;
	assign incr_x = (ps == S_Write);
	assign incr_y = (ps == S_Incr);
	
	
	
	// datapath
	
	assign y_ge_479 = y >= 479;
	assign x_ge_639 = x >= 639;
	
	// RTL
	always_ff @(posedge clk) begin
		if (init_addr) begin
			y <= 11'b0;
			x <= 11'b0;
			addr <= 19'b0;
		end
		else if (incr_y) begin
			y <= y + 11'b1;
			x <= 0;
			addr <= addr + 680;
		end
		else if (incr_x) begin
			x <= x + 11'b1;
			addr <= addr + 1;
		end
	end  // always_ff
	
endmodule // fill_screen