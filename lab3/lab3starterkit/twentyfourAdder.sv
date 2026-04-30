// a 24-bit adder with carry out.
module twentyfourAdder (
	input logic [23:0] a, b,
	output logic [23:0] out,
	output logic cy
	);
	
	logic [24:0] inter_c = 25'b0;
	
	genvar i;
	generate for(i = 0; i < 24; i++) begin : eachDigit
		oneBitAdd digit (.a(a[i]), .b(b[i]), .ci(inter_c[i]), .s(out[i]), .co(inter_c[i+1]));
		end
	endgenerate
	
endmodule    // twentyfourAdder