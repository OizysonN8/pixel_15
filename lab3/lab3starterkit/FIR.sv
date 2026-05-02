// Finite Impulse Response Filter
module FIR #(WIDTH = 24, n_bits = 4) (clk, reset, in, out);

  input logic clk, reset;
  input logic [WIDTH - 1:0] in;
  output logic [WIDTH - 1:0] out;
  
  logic [WIDTH - 1:0] data_in, data_out, inter_one, inter_two;
  
  // divider
  assign data_in = {{n_bits{in[WIDTH-1]}}, in[WIDTH-1:n_bits]};  // divide by 2^(n-bits)
  
  // TA's idea (WIDTH - 1) bit words, 2**(n_bits-1) words
  logic [WIDTH - 1:0] buffer [0:2**n_bits-1];
 
  assign data_out = buffer[0];
  
  // adding operations
  assign inter_one = data_in + (~data_out + 1'b1);
  assign out = inter_one + inter_two;
  
  // accumulator
  always_ff @(posedge clk) begin
    if (reset) begin
	   // clear buffer
	   for (int i = 0; i < 2**n_bits; i++) begin
		  buffer[i] <= '0;
      end
		
	   // clear intermediate signal
		inter_two <= '0;
		
		// out = '0;
		// data_in = '0;
	 end else begin
		// shift values to beginning
		for (int i = 0; i < 2**n_bits-1; i++) begin
		  buffer[i] <= buffer[i+1];
      end
		
		// add samples to the end
		buffer[2**n_bits-1] <= data_in;
		
		// accumulator flip flop
		inter_two <= out;
		
		// inter_two = empty? '0 : out;
		// out = inter_out;
	 end
  end  // always_ff
   

endmodule // FIR
  
  