// Datapath module for Task 1. 
// Uses the clock to synchronously count the number of bits in A that are 1 based on the inputted values of a_0, s, and A.
// Receives control signals for when the result is zero (result_e0), shifting A's bits (shift_A), and if the current operation is done (done).
// Outputs the count (result) and when the value of A is zero.
module bit_counter_datapath #(WIDTH = 4) (clk, A, A_is_0, s, result_e0, shift_A, result);
	
	localparam RESULT_WIDTH = $clog2(WIDTH); // Compile time logarithmic calculation
	// port definitions
	input logic clk, s, result_e0, shift_A;  
	input logic [WIDTH-1:0] A;
	output logic [RESULT_WIDTH-1:0] result;
	output logic A_is_0; // there's an a naught and A (two different variables)
	
	// MENTION IN REPORT: Make copy of A so we don't destroy the initial value of A
	logic [WIDTH-1:0] inter_A;
	logic a_0;
	
	assign A_is_0 = inter_A == '0;
	assign a_0 = inter_A[0];
	
	// datapath logic
	always_ff @(posedge clk) begin
		if (result_e0 & ~s)		inter_A <= A;
		else if (shift_A)			inter_A <= inter_A >> 1;
		if (shift_A & ~A_is_0 & a_0) result <= result + 1'b1;
		else if (result_e0)		result <= '0;
	end  // always_ff
	
endmodule  // bit_counter_datapath
	