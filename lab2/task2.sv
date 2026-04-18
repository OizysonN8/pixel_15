/* 32x3 Random Access Memory Module
 * Inputs: clock signal (clk), write signal (wren), address to read/write to as a five bit bus (addr), word to write as a three bit bus (din)
 * Outputs: word to send out as a three bit bus (dout)
 * Submitted by Jace and Nate
*/
module task2 (input logic clk, wren, input logic [4:0] addr, input logic [2:0] din, output logic [2:0] dout);

	// word size: 3 bits
	// 32 words
	logic [2:0] memory_array [31:0];
	
	// read or write value to RAM depending on wren signal
	always_ff @(posedge clk) begin
		if (wren) begin
			memory_array[addr] <= din;
			dout <= din;
		end
		else
			dout <= memory_array[addr];
	end// always_ff
	
	//assign dout = memory_array[addr];
	

endmodule  // task2
	
	