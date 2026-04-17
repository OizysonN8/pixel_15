/* Implementation of a 2:1 multiplexor
 * The output will match the corresponding 3 bit input (zeroth or first row in words_in) based on
 * the value of the selector bit (sel).
*/
module mux2_1_3bit (
	input logic [1:0][2:0] words_in,
	input logic sel,
	output logic [2:0] word_out
	);
	
	always_ff @(sel or words_in) begin
		case (sel)
			1'b0: word_out = words_in[0];
			1'b1: word_out = words_in[1];
		endcase
	end // always_ff
	
endmodule // mux2_1_3bit