/* Testbench for Homework 3 Problem 1 */
module fifo_tb #(parameter DATA_WIDTH=24, ADDR_WIDTH=4) ();

  // for you to implement
  logic clk, reset, rd, wr, empty, full;
  logic [DATA_WIDTH-1:0] w_data;
  logic [DATA_WIDTH-1:0] r_data;  // QUESTION: CAN I MODIFY THIS?

  fifo dut(.*);
  
  // Set up the clock
  parameter CLOCK_PERIOD=100;
  initial begin
    clk <= 0;
    forever #(CLOCK_PERIOD/2) clk <= ~clk;
  end
  
  initial begin
  
    // for you to implement
	 reset = 1; rd = 0; wr = 0; w_data = 24'b000000000000010111111; @(posedge clk);
	 // edge case 1 write
	 reset = 0;         wr = 1; 							  					 @(posedge clk);
	 for (int i = 0; i < 16; i++) begin
																						   @(posedge clk);
	 end
	            rd = 1; wr = 0;  							  					 @(posedge clk);
	 for (int i = 0; i < 16; i++) begin
																						   @(posedge clk);
	 end
					rd = 1; wr = 1;  												 @(posedge clk);	
																						 @(posedge clk);							
	 $stop;
	 
    
  end  // initial
  
endmodule  // fifo_tb
