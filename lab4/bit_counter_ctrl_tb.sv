// Test bench that verifies bit_counter_ctrl's expected behavior.
module bit_counter_ctrl_tb ();

	// bit_counter_ctrl port definitions
	logic clk, reset, A_is_0, s;
	// 		 clock, reset, A is logically 0, start
	logic result_e0, load_A, shift_A, done;
	//   reset result as 0, load A, logical shift right, done
	
	// module instantiation
	bit_counter_ctrl dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 clk <= 0;
	 forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	initial begin
		reset = 1; A_is_0 = 0; s = 0; @(posedge clk);
		reset = 0; 				  			@(posedge clk);  // stay at S_1
									  s = 1; @(posedge clk);  // move to S_2
												@(posedge clk);  // stay at S_2
					  A_is_0 = 1; 		   @(posedge clk);  // move to S_3
									  s = 1; @(posedge clk);  // stay at S_3
												@(posedge clk);  // stay at S_3
									  s = 0; @(posedge clk);  // move to S_1
												@(posedge clk);  // stay at S_1
		$stop;
					  
	end  // initial
	
endmodule  // bit_counter_ctrl_tb