/* Controller for Binary Search Algorithm
 * Inputs: clock (clk), reset signal (reset), start signal (Start), 
 * whether we've found A at the current address in question or not (A_at_addr), 
 * if we're searching at the last possible element (max_eq_min), 
 * and if we need to move to a higher index or lower index (A_lt_din).
 *
 * Outputs: signals to:
 * assign max to the current address if we need to move to a lower index (max_eq_n_sub_1), 
 * assign min to the current address if we need to move to a higher index (min_eq_n_pls_1),
 * initalizing max upon startup (init_max), 
 * initalizing min upon startup (init_min), 
 * initalizing n, our address to search at upon startup (com_n), 
 * whether or not we found the element (Found), 
 * and indicate we've finished a task (Done).
 */
module BSA_ctrl (clk, reset, Start, A_at_addr, max_eq_min, A_lt_din, max_eq_n_sub_1, 
										min_eq_n_pls_1, initialize, com_n, Found, Done);
	// init_max, init_min,
	input logic clk, reset, Start, A_at_addr, max_eq_min, A_lt_din;
	output logic max_eq_n_sub_1, min_eq_n_pls_1, initialize, com_n, Found, Done;
	enum logic [1:0] {S_Idle, S_Wait, S_Search, S_Done} ps, ns;
	
	// controller logic w/synchronous reset
	always_ff @(posedge clk) begin
		if (reset)
			ps <= S_Idle;
		else
			ps <= ns;
	end // always_ff
	
	// next state logic
	always_comb
		case (ps)
		S_Idle: ns = Start ? S_Wait : S_Idle;
		S_Wait: ns = S_Search;
		S_Search: ns = (A_at_addr | max_eq_min) ? S_Done : S_Search;
		S_Done: ns = Start ? S_Done : S_Idle;
		default ns = ps;
	endcase // always_comb
	
	// output assignments
	assign max_eq_n_sub_1 = ~A_lt_din & ~max_eq_min & ~A_at_addr & (ps == S_Search);
	assign min_eq_n_pls_1 = A_lt_din & ~max_eq_min & ~A_at_addr & (ps == S_Search);
	assign initialize = Start & (ps == S_Idle);
	//assign init_min = Start & (ps == S_Idle);
	assign com_n = ~max_eq_min & (ps == S_Search);
	assign Found = A_at_addr & (ps == S_Done);  // how to make it stay on? does it match diagram?
	assign Done = (ps == S_Done);  // only asserted for one clock cycle
			
endmodule // BSA_ctrl
	