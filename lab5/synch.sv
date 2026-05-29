/* Synchronizes an input with a clock cycle
 * Taken from CSE 369
 * clk - a clock to be synchronized to
 * reset, in, out
 */
module synch (
	input logic clk, reset, in,
	output logic out);
	
  logic mid;
  
  always_ff @(posedge clk) begin
    if (reset)
      {mid, out} <= 2'b00;
    else
      {mid, out} <= {in, mid};
	end // always_ff
		
endmodule  // synch
