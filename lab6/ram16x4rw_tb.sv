module ram16x4rw_tb ();
	
	logic clk, wren;
	logic [3:0] raddr, waddr;
	logic [3:0] win;
	logic [3:0] rout, wout;
	
	// clock
	initial clk = 1;
   always #50 clk = ~clk;
	
	ram16x4rw dut (.*);
	
	initial begin
		wren = 0; win = 4'b0000; raddr = 4'b0000; waddr = 4'b1111; @(posedge clk);
		for (int i = 0; i < 16; i++) begin
			raddr = raddr + 1'b1;
			waddr = waddr - 1'b1; @(posedge clk);
		end
		$stop;
	end  // initial
	
endmodule  // ram16x4rw_tb