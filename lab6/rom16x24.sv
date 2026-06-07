/* 16x24 Read Only Memory Module
 * Inputs: clock signal (clk), address to read from 
 * as a four-bit bus (addr)
 * Outputs: word to send out as a 24-bit bus (dout)
 */
module rom16x24 (
    input  logic        clk, 
    input  logic [3:0]  addr, 
    output logic [23:0] dout
);

    // word size: 24 bits
	 // 16 words
    logic [23:0] memory_array [15:0];
    
    // Initialize memory array from MIF data
    initial begin
			memory_array[0]  = 24'hF4CCCC; // Light pink
			memory_array[1]  = 24'hEA9999; // Soft red/pink
			memory_array[2]  = 24'hE06666; // Medium red
			memory_array[3]  = 24'hCC0000; // Dark red
			memory_array[4]  = 24'hFFF2CC; // Light yellow
			memory_array[5]  = 24'hFFE599; // Soft yellow
			memory_array[6]  = 24'hFFD966; // Medium yellow
			memory_array[7]  = 24'hF1C232; // Dark yellow/gold
			memory_array[8]  = 24'hFCE5CD; // Light peach/orange
			memory_array[9]  = 24'hF9CB9C; // Soft orange
			memory_array[10] = 24'hF6B26B; // Medium orange
			memory_array[11] = 24'hE69138; // Dark orange
			memory_array[12] = 24'hD9EAD3; // Light green
			memory_array[13] = 24'hB6D7A8; // Soft green
			memory_array[14] = 24'h93C47D; // Medium green
			memory_array[15] = 24'hFFFFFF; // White
    end
    
	 // Switch into slower clock domain...
	 // should be registered... but not working when registered
	 /*
	 always_ff @(posedge clk)
		dout <= memory_array[addr];
	 */
	
	 assign dout = memory_array[addr];

endmodule // rom16x24
	
	