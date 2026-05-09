// Test bench that verifies bit_counter_datapath's expected behavior.
module bit_counter_datapath_tb ();
	
	localparam WIDTH = 4;
	localparam RESULT_WIDTH = $clog2(WIDTH); // Compile time logarithmic calculation
	// bit_counter_datapath port definitions
	logic clk, s, result_e0, shift_A;
	logic [WIDTH-1:0] A;
	logic [RESULT_WIDTH-1:0] result;
	logic A_is_0; // there's an a naught and A (two different variables)
	
	// module instantiation
	bit_counter_datapath #(WIDTH) dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
	 clk <= 0;
	 forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	initial begin
		A = 4'b0110; s = 0; result_e0 = 0; shift_A = 0; @(posedge clk);  
								  result_e0 = 1; 					@(posedge clk);  // load A
						 s = 1;					  shift_A = 1;	@(posedge clk);  // shift A
																		@(posedge clk);  // shift A
								  result_e0 = 0; 					@(posedge clk);  // shift A even if result isn't zero. result should increment
													  shift_A = 0;	@(posedge clk);  // stop shifting A. result should increment.
																		
											
		$stop;
		
	end  // initial
	
endmodule  // bit_counter_datapath_tb
	
	