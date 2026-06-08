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
			memory_array[ 0] = 24'hD9C9F0; // Light purple
			memory_array[ 1] = 24'hA07DC4; // Soft purple
			memory_array[ 2] = 24'h6B4FA0; // Medium purple
			memory_array[ 3] = 24'h4B2E83; // UW Spirit purple (dark)
			memory_array[ 4] = 24'hF5EFDC; // Light gold/cream
			memory_array[ 5] = 24'hE0CFA9; // Soft gold
			memory_array[ 6] = 24'hC9B687; // Medium gold
			memory_array[ 7] = 24'hB7A57A; // UW Husky gold (dark)
			memory_array[ 8] = 24'hFDE8F6; // Very light pink (near white-pink)
			memory_array[ 9] = 24'hF4A8DC; // Soft pink (clearly pastel)
			memory_array[10] = 24'hEE68C0; // Medium pink (vivid mid)
			memory_array[11] = 24'hE93CAC; // UW Accent pink (full neon)
			memory_array[12] = 24'hDEFAF9; // Very light teal (near white-teal)
			memory_array[13] = 24'h86E8E4; // Soft teal (clearly pastel)
			memory_array[14] = 24'h2AD2C9; // UW Accent teal (full neon)
			memory_array[15] = 24'hFFFFFF; // White
    end
    
	 // Switch into slower clock domain...
	 // should be registered... but not working when registered
	 always_ff @(posedge clk)
		dout <= memory_array[addr];
	 
endmodule // rom16x24
	
	