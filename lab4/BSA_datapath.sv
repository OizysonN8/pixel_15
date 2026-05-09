// Datapath module for Task 2 (Binary Search Algorithm)
// Uses the clock to synchronously to determine the address of a piece of data within a sorted ROM
// Follows Binary Search pattern to deliver O(logn) runtime
// Receives control signals for when to initialize search range (initialize), computer the middle of
// the search range (com_n), cut out the top portion of the search range (max_eq_n_sub_1), and cut out
// the lower half of the search range (min_eq_n_pls_1)
// Outputs status signals A_at_addr when the item is found, max_eq_min when the search field is empty,
// and A_lt_din when the searched item is in the lower half of the search range. 
module BSA_datapath (clk, A, din, dout, initialize, com_n, A_at_addr, max_eq_min,
							A_lt_din, max_eq_n_sub_1, min_eq_n_pls_1);
	
	// port definitions
	input logic [7:0] A, din; // data in
	input logic clk, initialize, com_n, max_eq_n_sub_1, min_eq_n_pls_1; // control signals
	output logic A_at_addr, max_eq_min, A_lt_din; // status signals
	output logic [4:0] dout; // data out
	
	// internal datapath signals and registers
	logic [4:0] low, mid, high;
	logic [7:0] A_inter;
	
	always_ff @(posedge clk) begin
		if (initialize) begin
			low = 5'b0; // set lower search bound to 0
			high = 5'b11111; // set upper search bound to 31
			mid <= ((high - low) >> 1) + low; // To avoid overflow, sets middle
			A_inter <= A; // Make a copy of input data A
		end
		else if (max_eq_n_sub_1) begin
			high = mid - 1'b1; // Set new search bounds to lower half of prev
			mid <= ((high - low) >> 1) + low;
		end
		else if (min_eq_n_pls_1) begin
			low = mid + 1'b1; // Set new search bounds to upper half of prev
			mid <= ((high - low) >> 1) + low;
		end
	end // always_ff
	
	assign A_at_addr = din == A_inter;
	assign max_eq_min = high == low;
	assign dout = mid;
	assign A_lt_din = A_inter < din;
	
endmodule  // BSA_datapath
	
