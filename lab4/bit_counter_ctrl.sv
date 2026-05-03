/* This module acts as the controller for the Bit Counter ASMD
 * Externally it takes clock (clk), reset, and start (s) external inpts and
 * outputs signal Done. Coordinating with its accompaying module bit_counter_datapath
 * it exchanges input A_is_0 and outputs result_e0, load_A, and shr
 */

module bit_counter_ctrl (clk, reset, A_is_0, s, result_e0, load_A, shift_A, Done);

	// port definitions
	input logic clk, reset, A_is_0, s;
	// 		 clock, reset, A is logically 0, start
	output logic result_e0, load_A, shr, Done;
	//   reset result as 0, load A, logical shift right, done

	// define state names and variables
	enum logic [1:0] {S_1, S_2, S_3} ps, ns;

	// controller logic w/synchronous reset
	always_ff @(posedge clk) begin
		if (reset)
			ps <= S_1;
		else
			ps <= ns;
	end // always_ff

	// next state logic
	always_comb
		case (ps)
		S_1: ns = s ? S_2 : S_1;
		S_2: ns = (A_is_0) ? S_3 : S_2;
		S_3: ns = s ? S_3 : S_1;
	endcase // always_comb
	
	// output assignments
	assign result_e0 = (ps == S_1);
	assign result_inc = 0;
	assign load_A = (ps == S_1) & (~s);
	assign shr = (ps == S_2);
	assign Done = (ps == S_3);

endmodule // bit_counter_ctrl