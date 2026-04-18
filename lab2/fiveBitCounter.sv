/* A five bit counter that increments at every clock cycle.
* Input signals: clock (clk), reset (reset)
* Output signals: counter output (out)
*/
module fiveBitCounter (input logic clk, enable, reset, output logic [4:0] out);
	
  always_ff @(posedge clk) begin
    if (reset)
      out <= 5'b00000;  // reset to zero
    else if (enable)
      out <= out + 5'b00001;  // increment by one
  end // always_ff
  
endmodule  // fiveBitCounter