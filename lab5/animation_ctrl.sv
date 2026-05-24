/* Controller for animation
 * 
 */
module animation_ctrl (clk, reset, animation_ready, go, ready, start, wr_white, wr_black, done, start_delay, end_delay, count_done, animation_done);

	// port definitions
	input logic clk, reset, go; // external inputs
	input logic ready, done, end_delay, count_done; // status signals
	output logic start, wr_white, wr_black, start_delay; // control signals
	output logic animation_ready, animation_done; // status indicators
	
	// states
	enum logic [2:0] {S_Start, S_Write, S_Wait, S_Erase, S_Done} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		if(reset)
			ps <= S_Start;
		else
			ps <= ns;
	end  // always_ff

	// next state logic
	always_comb
		case (ps)
			S_Start: ns = (go && ready) ? S_Write : S_Start;
			S_Write: ns = (done) ? S_Wait : S_Write;
			S_Wait: ns = (end_delay) ? S_Erase : S_Wait;
			S_Erase: ns = (done) ? (count_done ? S_Done : S_Write) : S_Erase;
			S_Done: ns = (go) ? S_Done : S_Start;
		endcase
		
	// output assignments
	assign animation_ready = (ps == S_Start);
	
	assign wr_white = ((ps == S_Start) && go && ready) |
							(ps == S_Erase) && done && !count_done;
	
	assign start = (ps == S_Write) | (ps == S_Erase);
	assign start_delay = (ps == S_Write) && done;
	
	assign wr_black = (ps == S_Wait) && end_delay;
	
	assign animation_done = (ps == S_Done);

endmodule  // animation_ctrl