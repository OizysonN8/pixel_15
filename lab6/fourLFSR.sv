// Next, create a 4-bit LFSR in Quartus and simulate it. 
module fourLFSR (
  input logic clk, reset,

  output logic [3:0] out
  );
  
  logic [3:0] ps, ns;
  logic beginning;
  
	assign ns[0] = ~(ps[2] ^ ps[3]);  // xnor
	assign ns[1] = ps[0];
	assign ns[2] = ps[1];
	assign ns[3] = ps[2];

	assign out = ps;
	assign beginning = (ps == 4'b0000);

	always_ff @(posedge clk)
	if (reset)
		ps <= 4'b0000;
	else
		ps <= ns;
endmodule    // fourLFSR