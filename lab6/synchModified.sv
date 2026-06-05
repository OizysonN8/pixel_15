/* Delays an input by a clock cycle
 * Modified from CSE 369 teaching material
 * clk - a clock to be synchronized to
 * reset, in, out
 */
module synchModified (
	input logic clk, reset;
	input logic [7:0] in,
	output logic [7:0] out);
  
  always_ff @(posedge clk) begin
    if (reset)
      out <= 8'b00000000;
    else
      out <= in;
	end // always_ff
		
endmodule  // synchModified