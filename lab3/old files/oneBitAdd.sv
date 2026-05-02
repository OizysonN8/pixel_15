module oneBitAdd (
	input logic a, b, ci,
	output logic s, co
	);
	
	// logic scionxb;
   // assign scionxb	= b ^ sub;
	assign s = a ^ b ^ ci;
	assign co = a&b | a&ci | b&ci;
	
endmodule    // oneBitAdd