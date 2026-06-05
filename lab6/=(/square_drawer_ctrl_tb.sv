// Testbench for square drawer controller.
module square_drawer_ctrl_tb ();

	// port definitions
	logic clk, reset, start, line_rdy, line_done, y0c_geq_y1c;
	logic copy_inputs, line_start, incr_y0, ready, done;
	
	// module instantiation with ports
	square_drawer_ctrl dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		reset = 1; start = 0; line_rdy = 0; line_done = 0; y0c_geq_y1c = 0; @(posedge clk);  // (x)
		reset = 0;														  					  @(posedge clk);  // S_Start
					  start = 1;										  					  @(posedge clk);  // S_Start, copy_values
																								  @(posedge clk);  // S_Check
									 line_rdy = 1;											  @(posedge clk);  // S_Check
																								  @(posedge clk);  // S_Beg, line_start
																								  @(posedge clk);  // S_Draw
														line_done = 1; 					  @(posedge clk);  // S_Draw, incr_y0
																								  @(posedge clk);  // S_Check
																								  @(posedge clk);  // S_Beg, line_start
																			y0c_geq_y1c = 1; @(posedge clk);  // S_Draw, incr_y0
																								  @(posedge clk);  // S_Done, done
					  start = 0;										  					  @(posedge clk);  // S_Done, done
		
		$stop;
	end  // initial
	
endmodule  // square_drawer_ctrl_tb