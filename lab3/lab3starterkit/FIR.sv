// Finite Impulse Response Filter
// Filters out noise in the provided sound signals.
// Inputs: clock signal (clk), reset signal (reset), raw sound input signal (24 bit and named in)
// Outputs: filtered sound output signal (24 bit and named out)
module FIR #(WIDTH = 24, N_BITS = 4) (clk, reset, in, out);

  // signals
  input logic clk, reset;
  input logic [WIDTH - 1:0] in;
  output logic [WIDTH - 1:0] out;
  
  logic [WIDTH - 1:0] data_in, data_out, inter_one, inter_two;
  
  // divider
  assign data_in = {{N_BITS{in[WIDTH-1]}}, in[WIDTH-1:N_BITS]};  // divide by 2^(n-bits)
  
  // buffer
  logic [WIDTH - 1:0] buffer [0:2**N_BITS-1];
 
  // data-exiting-buffer path 
  assign data_out = buffer[0];
  
  // adding operations
  assign inter_one = data_in + (~data_out + 1'b1);
  assign out = inter_one + inter_two;
  
  // accumulator
  always_ff @(posedge clk) begin
    if (reset) begin
	   // clear buffer
	   for (int i = 0; i < 2**N_BITS; i++) begin
		  buffer[i] <= '0;
      end
		
	   // clear intermediate signal
		inter_two <= '0;
	 end else begin
		// shift values in buffer
		for (int i = 0; i < 2**N_BITS-1; i++) begin
		  buffer[i] <= buffer[i+1];
      end
		
		// add samples to the end
		buffer[2**N_BITS-1] <= data_in;
		
		// accumulator flip flop
		inter_two <= out;
	 end
  end  // always_ff
   

endmodule // FIR
  
  