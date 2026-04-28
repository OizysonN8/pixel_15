module FIR #(WIDTH = 24) (clk, reset, in, N, out);

  input logic clk, reset;
  input logic [WIDTH - 1:0] in;
  input logic [WIDTH - 1:0] N;
  output logic [WIDTH - 1:0] out;
  
  logic [WIDTH - 1:0] data_in, data_out;
  
  logic dummy;
  logic dummy_two, dummy_three;
  
  // module catalog_divider (denom, numer, quotient, remain);
  // input	[23:0]  denom;
  // input	[23:0]  numer;
  // output	[23:0]  quotient;
  // output	[23:0]  remain;
  catalog_divider div(in, N, data_in, dummy);
  // fifo #(parameter DATA_WIDTH=8, ADDR_WIDTH=4) (clk, reset, rd, wr, empty, full, w_data, r_data);
  fifo #(WIDTH) buffer(clk, reset, 1, 1, dummy_two, dummy_three, data_in, data_out);
  // module datapath #(parameter WIDTH=8) (product, Q, P, multiplicand, multiplier, clk, Load_regs, Shift_regs, Add_regs, Decr_P);
  datapath mp();
  // module twentyfourAdder (input logic [23:0] a, b, output logic [23:0] out, output logic cy);
  twentyfourAdder interOne();
  twentyfourAdder interTwo();

endmodule // FIR
  
  