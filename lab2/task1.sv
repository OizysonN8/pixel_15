/*
Instantiates a 32x3 RAM from Quartus IP catalog
*/
module task1 (address, clock, data, wren, q);
  input  [4:0] address;  // Address
  input        clock;
  input  [2:0] data;     // DataIn
  input        wren;     // Write
  output [2:0] q;        // DataOut

  ram32x3 r (.*);

endmodule // task1