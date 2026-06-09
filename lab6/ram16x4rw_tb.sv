/* Ram module capturing the state of the game. 4 bit words representing unique
 * tiles. 16 words representing each position on the game board.
 * clk   - CLOCK_50
 * wren  - write enable
 * raddr - read address 
 * waddr - write address
 * win   - write input
 * rout  - value read from read address
 * wout  - value read from write address
 */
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