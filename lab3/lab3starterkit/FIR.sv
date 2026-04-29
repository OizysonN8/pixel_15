// Finite Impulse Response Filter
module FIR #(WIDTH = 24, N = 1234) (clk, reset, in, out);
  
  // 16777216 N cannot be bigger than this otherwise our quotient will be zero
  input logic clk, reset;
  input logic [WIDTH - 1:0] in;
  output logic [WIDTH - 1:0] out;
  
  logic [WIDTH - 1:0] data_in, data_out, inter_one, inter_two;
  logic full, rd, wr;
  logic dummy, dummy_two, dummy_three, dummy_four;
  
  // module catalog_divider (denom, numer, quotient, remain);
  // input	[23:0]  denom;
  // input	[23:0]  numer;
  // output	[23:0]  quotient;
  // output	[23:0]  remain;
  catalog_divider div(in, N, data_in, dummy);  // can input N as bus
  read_write decider(clk, reset, full, rd, wr);
  
  // fifo #(parameter DATA_WIDTH=8, ADDR_WIDTH=4) (clk, reset, rd, wr, empty, full, w_data, r_data);
  fifo #(WIDTH, $clog2(N)) buffer(clk, reset, rd, wr, dummy_two, full, data_in, data_out);
  
  // module twentyfourAdder (input logic [23:0] a, b, output logic [23:0] out, output logic cy);
  twentyfourAdder interOne(data_in, ~data_out + 1'b1, inter_one, dummy_three);
  twentyfourAdder interTwo(inter_one, inter_two, out, dummy_four);
  
  always_ff @(posedge clk) begin
    if (reset) begin
	   inter_two = '0;
	 end
      inter_two = out;
  end
   

endmodule // FIR
  
  