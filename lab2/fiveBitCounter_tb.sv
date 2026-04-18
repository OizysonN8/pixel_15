/*
Testbench for five bit counter
*/
module fiveBitCounter_tb ();
  logic clk, reset, enable;
  logic [4:0] out;
  
  fiveBitCounter dut (.*);

  // Set up the clock
  parameter CLOCK_PERIOD = 100;
  initial begin
    clk <= 0;
	 forever #(CLOCK_PERIOD/2) clk <= ~clk;
  end // initial
  
  initial begin
    reset = 1; @(posedge clk);
	 reset = 0; enable <= 1; @(posedge clk);
	 for (int i = 0; i < 32; i++) begin
		  @(posedge clk); // lets counter cycle through every possible state
	 end
    $stop;
  end // initial
	 
endmodule // fiveBitCounter_tb