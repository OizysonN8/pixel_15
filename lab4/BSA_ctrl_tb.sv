// Testbench for BSA_ctrl
module BSA_ctrl_tb ();

	// Signals
	logic clk, reset, Start, A_at_addr, max_eq_min, A_l_dout;
	logic max_eq_n_pls_1, min_eq_n_sub_1, init_max, init_min, com_n, Found, Done;
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 clk <= 0;
	 forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	// Module Instantiation
	BSA_ctrl dut (.*);
	
	initial begin
		reset = 1; Start = 0; A_at_addr = 0; max_eq_min = 0; A_l_dout = 0; @(posedge clk);  // reset
		reset = 0; 																			 @(posedge clk);
					  Start = 1; 															 @(posedge clk);  // Start (also simulates not found, still have more elements to search through, and need to go lower)
					  Start = 0; 															 @(posedge clk);
																								 @(posedge clk);
																			  A_l_dout = 1; @(posedge clk);  // simulates not found, still have more elements to search through, and need to go higher
														 max_eq_min = 1; 					 @(posedge clk);  // looked at the last place
					  Start = 1; 															 @(posedge clk);
																								 @(posedge clk);					  
									 A_at_addr = 1; 										 @(posedge clk);  // found it
														 max_eq_min = 0; 					 @(posedge clk);  // found it before looking at last possible place
					  Start = 1; 															 @(posedge clk);
																								 @(posedge clk);	// assert Done
																								 @(posedge clk);
		$stop;
	end  // initial

endmodule  // BSA_ctrl_tb