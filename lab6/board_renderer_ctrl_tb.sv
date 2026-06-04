module board_renderer_ctrl_tb ();
	
	// port definitions
	logic clk, reset, square_ready, square_done, write, isSel, x1_leg_545, y1_leg_464;
	logic square_start, draw_sel, draw_sel_square, move_next_square, move_next_row;
	
	// module instantiation with ports
	board_renderer_ctrl dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin
		reset = 1; square_ready = 0; square_done = 0; write = 0; isSel = 0; x1_leg_545 = 0; y1_leg_464 = 0; @(posedge clk);
		reset = 1; square_ready = 0; square_done = 0; write = 0; isSel = 0; x1_leg_545 = 0; y1_leg_464 = 0; @(posedge clk);
	end  // initial
	
endmodule  // board_renderer_ctrl_tb