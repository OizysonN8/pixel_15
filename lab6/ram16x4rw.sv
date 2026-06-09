/* 16x4 Random Access Memory Module
 * Inputs: write signal (wren), address to read from
 * as a four bit bus (raddr), address to write from as a four bit bus (waddr),
 * word to write as a four bit bus (win)
 * Outputs: word to send out as a three bit bus (rout)
*/
module ram16x4rw (
	input logic wren,
	input logic [3:0] raddr, waddr,
	input logic [3:0] win,
	output logic [3:0] rout, wout
	);

	// word size: 4 bits
	// 16 words
	logic [3:0] memory_array [15:0];

	// read or write value to RAM depending on wren signal
	// Initialize memory array to be easily solvable
	initial begin
		memory_array[0]  = 4'b0000; // 0
		memory_array[1]  = 4'b0001; // 1
		memory_array[2]  = 4'b0010; // 2
		memory_array[3]  = 4'b0011; // 3
		memory_array[4]  = 4'b0100; // 4
		memory_array[5]  = 4'b0101; // 5
		memory_array[6]  = 4'b0110; // 6
		memory_array[7]  = 4'b0111; // 7
		memory_array[8]  = 4'b1000; // 8
		memory_array[9]  = 4'b1001; // 9
		memory_array[10] = 4'b1010; // 10
		memory_array[11] = 4'b1011; // 11
		memory_array[12] = 4'b1100; // 12
		memory_array[13] = 4'b1101; // 13
		memory_array[14] = 4'b1111; // 14
		memory_array[15] = 4'b1110; // 15
	end

	// Combinational logic
	// Uses verilog construction to be able to simulate and compile
	always @(*) begin
		if (wren) begin
			memory_array[waddr] <= win;
		end
		wout <= memory_array[waddr];
	end // always

	assign rout = memory_array[raddr];

endmodule  // ram16x4rw
	
	