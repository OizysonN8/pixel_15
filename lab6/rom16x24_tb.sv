module rom16x24_tb ();
	 logic        clk;
    logic [3:0]  addr; 
    logic [23:0] dout;
	 
	 rom16x24 dut (.*);
	 
	 // clock
	initial clk = 1;
   always #50 clk = ~clk;
	 
	 initial begin
		for (int i = 0; i < 16; i++) begin
			addr = i; @(posedge clk);
		end
		$stop;
	 end
endmodule  // rom16x24_tb