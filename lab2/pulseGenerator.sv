/*
Takes an input and outputs a high signal for a single clock cycle,
regardless of input duration
*/
module pulseGenerator (
	input logic clk, reset, in, 
	output logic out);
	
  enum logic {ZERO, ONE} ps, ns;
  
  assign ns = in ? ONE : ZERO;
  
  always_ff @(posedge clk)
    ps <= reset ? ZERO : ns;
	 
  assign out = (ps == ZERO) & in;
endmodule  // pulseGenerator
