// Testbench for square drawer controller.
module square_drawer_ctrl (clk, reset, start, line_rdy, line_done, y0c_geq_y1c, copy_inputs, line_start, incr_y0, ready, done);

	// port definitions
	input logic clk, reset, start, line_rdy, line_done, y0c_geq_y1c;
	output logic copy_inputs, line_start, incr_y0, ready, done;
	
	// states
	enum logic [2:0] {S_Start, S_Check, S_Beg, S_Draw, S_Done} ps, ns;
	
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
			S_Start: ns = start ? S_Check : S_Start;
			S_Check: ns = line_rdy? S_Beg : S_Check;
			S_Beg: ns = S_Draw;
			S_Draw: ns = ~line_done? S_Draw : (y0c_geq_y1c? S_Done : S_Check);
			S_Done: ns = start ? S_Done : S_Start;
		endcase
	// always_comb
	
	assign copy_inputs = start & ps == S_Start;
	assign line_start = ps == S_Beg;
	assign incr_y0 = line_done & ~y0c_geq_y1c & ps == S_Draw;
	assign ready = ps == S_Start;
	assign done = ps == S_Done;
	
endmodule  // square_drawer_ctrl