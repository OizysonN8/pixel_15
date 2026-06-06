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
        memory_array[0]  = 24'hF4CCCC;
        memory_array[1]  = 24'hEA9999;
        memory_array[2]  = 24'hE06666;
        memory_array[3]  = 24'hCC0000;
        memory_array[4]  = 24'hFFF2CC;
        memory_array[5]  = 24'hFFE599;
        memory_array[6]  = 24'hFFD966;
        memory_array[7]  = 24'hF1C232;
        memory_array[8]  = 24'hFCE5CD;
        memory_array[9]  = 24'hF9CB9C;
        memory_array[10] = 24'hF6B26B;
        memory_array[11] = 24'hE69138;
        memory_array[12] = 24'hD9EAD3;
        memory_array[13] = 24'hB6D7A8;
        memory_array[14] = 24'h93C47D;
        memory_array[15] = 24'hFFFFFF;
    end
    
    // Synchronous read value from ROM
    always_ff @(posedge clk) begin
        dout <= memory_array[addr];
    end // always_ff

endmodule // rom16x24
	
	