// test bench for board renderer controller.
module board_renderer_ctrl_tb ();
	
	// port definitions
	logic clk, reset, square_ready, square_done, write, isSel, finished, wasSel;
	logic square_start, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i, all_done;
	
	// module instantiation with ports
	board_renderer_ctrl dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		reset = 1; square_ready = 0; square_done = 0; write = 0; isSel = 0; finished = 0; wasSel = 0; @(posedge clk);
		reset = 0;																												 @(posedge clk);  // S_WClear
					  square_ready = 1;																						 @(posedge clk);  // S_WClear
					  square_ready = 0;  																	 				 @(posedge clk);  // S_Clear, clear_screen
											  square_done = 1;																 @(posedge clk);  // S_Clear, clear_screen
																																	 @(posedge clk);  // S_WBoard
					  square_ready = 1;																						 @(posedge clk);  // S_WBoard
					  square_ready = 0; square_done = 0;																 @(posedge clk);  // S_Board, draw_back
											  square_done = 1;																 @(posedge clk);  // S_Board, draw_back
											  square_done = 0;																 @(posedge clk);  // S_InitSquare, draw_fsquare
																																	 @(posedge clk);  // S_Det
																																	 @(posedge clk);  // S_WSquare
					  square_ready = 1;																						 @(posedge clk);  // S_WSquare
					  square_ready = 0;																						 @(posedge clk);  // S_Square
											  square_done = 1;												 				 @(posedge clk);  // S_Square, incr_i
																					isSel = 1;					 				 @(posedge clk);  // S_Det, draw_sel
																																	 @(posedge clk);  // S_WSquare
					  square_ready = 1;																						 @(posedge clk);  // S_WSquare	
					  square_ready = 0;																		 wasSel = 1; @(posedge clk);  // S_Square, draw_sel_square	
																								  finished = 1; wasSel = 0; @(posedge clk);  // S_Square	
																																	 @(posedge clk);  // S_Clear, clear_screen
		$stop;
	end  // initial
	
endmodule  // board_renderer_ctrl_tb