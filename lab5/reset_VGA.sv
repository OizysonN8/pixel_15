/* Module that gives coordinates to reset VGA
 * clk - takes same clock as VGA
 * reset - signal to start the reset
 * done - signal when line_drawer has finished
 * start - signal to line_drawer to write
 * finished - status indicator that reset is finished
 */
module reset_VGA (
	input logic clk, reset, done,
	output logic start, busy,
	output logic [10:0] y
	);
	
	logic init_y, incr_y; /// control signals
	logic y_ge_480; // status signals
	
	// controller
	
	// states
	enum logic [1:0] {S_Reset, S_Erase, S_Finished} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		ps <= ns;
	end  // always_ff

	// next state logic
	always_comb
		case (ps)
			S_Reset: ns = (reset) ? S_Erase : S_Reset;
			S_Erase: ns = (done && !y_ge_480) ? S_Finished : S_Erase;
			S_Finished: ns = (reset) ? S_Finished : S_Reset;
		endcase
		
	assign init_y = (ps == S_Reset) && reset;
	assign incr_y = (ps == S_Erase) && !y_ge_480;
	assign busy = (ps == S_Reset) && !reset;
	
	// datapath
	
	assign y_ge_480 = y > 480;
	
	// RTL
	always_ff @(posedge clk) begin
		if (init_y)
			y <= '0;
		else if (incr_y)
			y <= y + 1'b1;
	end  // always_ff
	
endmodule // reset_VGA