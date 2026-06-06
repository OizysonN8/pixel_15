/* 16x1 Random Access Memory Module
 * Inputs: write signal (wren), address to read from
 * as a five bit bus (raddr), address to write from as a five bit bus (waddr),
 * word to write as a three bit bus (win)
 * Outputs: word to send out as a three bit bus (rout)
*/
module ram16x1rw (input logic clk, wren, input logic [3:0] raddr, waddr, input logic win, output logic rout);

	// word size: 1 bit
	// 16 words
	logic memory_array [15:0];
	
	// read or write value to RAM depending on wren signal
	always_ff @(posedge clk) begin
		if (wren) begin
			memory_array[waddr] <= win;
		end
			rout <= memory_array[raddr];
	end // always_ff

endmodule  // ram16x1rw
	
	