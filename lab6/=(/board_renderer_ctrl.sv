// board renderer controller.
module board_renderer_ctrl (clk, reset, square_ready, square_done, write, isSel, finished, wasSel,
										square_start, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i, all_done);

	// port definitions
	input logic clk, reset, square_ready, square_done, write, isSel, finished, wasSel;
	output logic square_start, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i, all_done;
	
	// states
	enum logic [2:0] {S_WClear, S_Clear, S_WBoard, S_Board, S_InitSquare, S_Det, S_WSquare, S_Square} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		if(reset)
			ps <= S_WClear;
		else
			ps <= ns;
	end  // always_ff
	
	// next state logic
	always_comb
		case (ps)
			S_WClear: ns = square_ready? S_Clear : S_WClear;
			S_Clear: ns = square_done? S_WBoard : S_Clear;
			S_WBoard: ns = square_ready? S_Board : S_WBoard;
			S_Board: ns = square_done? S_InitSquare : S_Board;
			S_InitSquare: ns = S_Det;
			S_Det: ns = S_WSquare;
			S_WSquare: ns = square_ready? S_Square : S_WSquare;
			S_Square: ns = square_done? (wasSel? S_Square : (finished? S_Clear : S_Det)) : S_Square;
		endcase
	// always_comb
	
	assign square_start = ps == S_Clear | ps == S_Board | ps == S_Square;
	assign clear_screen = ps == S_WClear;
	assign draw_back = ps == S_Board;
	assign draw_fsquare = ps == S_InitSquare;
	assign draw_sel = isSel & ps == S_Det;
	assign draw_sel_square = square_done & wasSel & ps == S_Square;
	assign incr_i = square_done & ~wasSel & ~finished & ps == S_Square;
	assign all_done = square_done & ~wasSel & finished & ps == S_Square;
	
endmodule  // board_renderer_ctrl