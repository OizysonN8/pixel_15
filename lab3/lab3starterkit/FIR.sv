// Finite Impulse Response Filter
module FIR #(WIDTH = 24, n_bits = 4) (clk, reset, in, out);
  
  // 16777216 N cannot be bigger than this otherwise our quotient will be zero
  input logic clk, reset;
  input logic [WIDTH - 1:0] in;
  output logic [WIDTH - 1:0] out;
  
  logic [WIDTH - 1:0] data_in, data_out, inter_one, inter_two, inter_out;
  logic full, rd, wr;
  logic empty, dummy_three, dummy_four;
  
  // decider
  read_write decider(clk, reset, full, rd, wr);
  
  // divider
  assign data_in = {{n_bits{in[WIDTH-1]}}, in[WIDTH-1:n_bits]};  // divide by 2^(n-bits)
  
  assign data_out = empty? '0 : inter_out;
  
  // fifo #(parameter DATA_WIDTH=8, ADDR_WIDTH=4) (clk, reset, rd, wr, empty, full, w_data, r_data);
  fifo #(WIDTH, n_bits) buffer(clk, reset, rd, wr, empty, full, data_in, inter_out);
  
  // module twentyfourAdder (input logic [23:0] a, b, output logic [23:0] out, output logic cy);
  twentyfourAdder interOne(data_in, ~data_out + 1'b1, inter_one, dummy_three);
  twentyfourAdder interTwo(inter_one, inter_two, out, dummy_four);
  
  // accumulator
  always_ff @(posedge clk) begin
    if (reset) begin
	   inter_two = '0;
		// out = '0;
		// data_in = '0;
	 end
      // out = inter_out;
		inter_two = empty? '0 : out;
		// data_in = {{n_bits{in[WIDTH-1]}}, in[WIDTH-1:n_bits]};  // divide by 2^(n-bits)
  end
   

endmodule // FIR
  
  