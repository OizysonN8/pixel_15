/*
Instantiates our 32x3 ram module from task 1 to use it.
Inputs: memory address (address), clock signal (clock), data to write in (data), write enable signal (wren)
Outputs: data output (q)
Submitted by Jace and Nate
*/
module task1 (address, clock, data, wren, q);
  input  [4:0] address;  // Address
  input        clock;
  input  [2:0] data;     // DataIn
  input        wren;     // Write
  output [2:0] q;        // DataOut

  ram32x3 r (.*);

endmodule // task1