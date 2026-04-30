// overall description
module read_write_tb ();

	logic clk, reset, full, rd, wr;
	
	read_write dut(.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 clk <= 0;
	 forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	initial begin
	  reset = 1; full = 0; @(posedge clk);
	  reset = 0; full = 1; @(posedge clk);
								  @(posedge clk);
					 full = 0; @(posedge clk);
								  @(posedge clk);
								  @(posedge clk); 
	  $stop;
	end
	
endmodule // read_write_tb