// test of a 24-bit adder with carry out
module twentyfourAdder_tb();
	logic [23:0] a, b;
	logic [23:0] out;
	logic cy;
	nineAdder dut (.a, .b, .out, .cy);
	
	initial begin
		// bit 24: negative bit
		// bit 23: hrough 0: positive bits
		a = 24'b100000000000000000000000; b = 24'b00000000000000000000000000000000; #50;  // An addition with one input being 0: -83888608 + 0.
		a = 24'b100000000000000000000000; b = 24'b01111111111111111111111111111111; #50;  // An addition whose result is 16777216: 83888608 + 83888607. (unsigned mode)
		a = 24'b111111111111111111111110; b = 24'b00000000000000000000000000000010; #50;  // An addition whose result is 0: -2 + 2.
		a = 24'b111111111111111111111111; b = 24'b00000000000000000000000000000001; #50;  // unsigned overflow. all zeroes: -1 + 1.
		a = 24'b011111111111111111111111; b = 24'b00000000000000000000000000000001; #50;  // An example of positive signed overflow: 83888607 + 1 = -83888608 bad
		a = 24'b111111111111111111111111; b = 24'b10000000000000000000000000000000; #50;  // An example of negative signed overflow: -1 + -83888608 = -83888609 bad
   end
	
endmodule    // twentyfourAdder_tb