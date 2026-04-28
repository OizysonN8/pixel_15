// a 24-bit adder with carry out.
module twentyfourAdder (
	input logic [23:0] a, b,
	output logic [23:0] out,
	output logic cy
	);
	
	logic [23:0] c;
	assign c[0] = 1'b0;
	oneBitAdd yi(a[0], b[0], c[0], out[0], c[1]);
	oneBitAdd er(a[1], b[1], c[1], out[1], c[2]);
	oneBitAdd san(a[2], b[2], c[2], out[2], c[3]);
	oneBitAdd si(a[3], b[3], c[3], out[3], c[4]);
	oneBitAdd wu(a[4], b[4], c[4], out[4], c[5]);
	oneBitAdd liu(a[5], b[5], c[5], out[5], c[6]);
	oneBitAdd qi(a[6], b[6], c[6], out[6], c[7]);
	oneBitAdd ba(a[7], b[7], c[7], out[7], c[8]);
	oneBitAdd jiu(a[8], b[8], c[8], out[8], c[9]);
	oneBitAdd shi(a[9], b[9], c[9], out[9], c[10]);
        oneBitAdd shiyi(a[10], b[10], c[10], out[10], c[11]);
	oneBitAdd shier(a[11], b[11], c[11], out[11], c[12]);
	oneBitAdd shisan(a[12], b[12], c[12], out[12], c[13]);
	oneBitAdd shisi(a[13], b[13], c[13], out[13], c[14]);
	oneBitAdd shiwu(a[14], b[14], c[14], out[14], c[15]);
	oneBitAdd shiliu(a[15], b[15], c[15], out[15], c[16]);
	oneBitAdd shiqi(a[16], b[16], c[16], out[16], c[17]);
	oneBitAdd shiba(a[17], b[17], c[17], out[17], c[18]);
	oneBitAdd shijiu(a[18], b[18], c[18], out[18], c[19]);
	oneBitAdd ershi(a[19], b[19], c[19], out[19], c[20]);
	oneBitAdd ershiyi(a[20], b[20], c[20], out[20], c[21]);
	oneBitAdd ershier(a[21], b[21], c[21], out[21], c[22]);
	oneBitAdd ershisan(a[22], b[22], c[22], out[22], c[23]);
	oneBitAdd ershisi(a[23], b[23], c[23], out[23], c[24]);
	// assign overflow = c[24] ^ c[23]
	assign cy = c[24];
	
	
endmodule    // twentyfourAdder