// overall description
module read_write (clk, reset, full, rd, wr);

  input logic clk, reset, full;
  output logic rd, wr;
	
  enum logic{WRITE = 1'b0, READ = 1'b1} ps, ns;
	
  // next state logic
  assign ns = full ? READ : WRITE;
  
  // output logic
  assign rd = ps;
  assign wr = ~ps;
  
  // Sequential logic
  always_ff @(posedge clk)
	if (reset)
		ps <= WRITE;
	else
		ps <= ns;
 
 endmodule // read_write
		