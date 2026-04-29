// overall description
module read_write (clk, reset, full, rd, wr);

  input logic clk, reset, full;
  output logic rd, wr;
	
  enum logic [1:0] {WRITE = 2'b01, READ = 2'b10} ps, ns;
	
  always_comb
  case(ps)
    WRITE: case (full)
      1'b1: ns = READ;
      1'b0: ns = WRITE;
      default ns = ps;
	 endcase
	 READ: case (full)
	   1'b1: ns = READ;
		1'b0: ns = WRITE;
		default ns = ps;
	 endcase
  endcase
  
  assign rd = ps[1];
  assign wr = ps[0];
  
  always_ff @(posedge clk)
	if (reset)
		ps <= WRITE;
	else
		ps <= ns;
 
 endmodule // read_write
		