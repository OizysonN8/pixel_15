// Datapath module for Task 2 (Binary Search Algorithm
// Uses the clock to synchronously count the number of bits in A that are 1 based on the inputted values of a_0, s, and A.
// Receives control signals for when the result is zero (result_e0), shifting A's bits (shift_A), and if the current operation is done (done).
// Outputs the count (result) and when the value of A is zero.
module bit_counter_datapath (clk, A, din, initialize, com_n, A_at_addr, max_eq_min,
														A_l_dout, max_eq_n_sub_1, min_eq_n_pls_1);
	
	// port definitions
	input logic [7:0] A, din; // data in
	input logic clk, initialize com_n, max_eq_n_sub_1, min_eq_n_pls_1; // control signals
	output logic A_at_addr, max_eq_min, _A_lt_dout; // status signals
	output logic [4:0] dout; // data out
	
	// internal datapath signals and registers
	logic [4:0] low, mid, high;
	logic [7:0] A_inter;
	
	always_ff (posedge clk) begin
		if (initailize) begin
			low <= 5'b0; 
			high <= 5'b11111;
			mid <= (low + high) >> 1);
			A_inter <= A;
		end
		else if (max_eq_n_sub_1) begin
			high <= mid - 1;
		end
		else if (min_eq_n_pls_1) begin
			low <= mid + 1;
		end
		else if (com_n) begin
			mid <= (low + high) >> 1;
		end
	end
	
	assign A_at_addr = din == A_inter;
	assign max_eq_min = high == low;
	assign A_lt_dout = A < dout;
	
endmodule  // bit_counter_datapath
	
