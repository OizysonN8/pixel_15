// Test bench for our drawer animation module
// Simply gives it 5000 clock cycles to cycle
module drawer_tb ();

	logic clk;
	logic reset, ready, done; // external inputs
	logic start, draw; 
	logic [10:0] x1, x0, y1, y0;
	
	// module instantiation
	drawer dut (.*);
	
	// clock
	initial clk = 1;
   always #50 clk = ~clk;
	
	initial begin
		reset = 1; done = 0; ready = 1; @(posedge clk);
		reset = 0; 							  @(posedge clk);
		for (int i = 0; i < 5000; i++) begin
			done = ~done; ready = ~ready; @(posedge clk);
			
		end
		$stop;
	end // initial
	

endmodule  // drawer_tb