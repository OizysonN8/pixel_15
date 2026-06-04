module board_renderer_ctrl (clk, reset, square_ready, square_done, write, isSel, x1_leg_545, y1_leg_464, 
										square_start, draw_sel, draw_sel_square, move_next_square, move_next_row);

	// port definitions
	input logic clk, reset, square_ready, square_done, write, isSel, x1_leg_545, y1_leg_464;
	output logic square_start, draw_sel, draw_sel_square, move_next_square, move_next_row;
	
	// intermediate logic
	logic wasSel;
	
	// states
	enum logic [2:0] {S_Clear, S_Board, S_InitSquare, S_Det, S_Square} ps, ns;
	
	// controller logic with synchronous reset
	always_ff @(posedge clk) begin
		if(reset)
			ps <= S_Clear;
		else
			ps <= ns;
	end  // always_ff
	
	// next state logic
	always_comb
		case (ps)
			S_Clear: ns = square_done? S_Board : S_Clear;
			S_Board: ns = square_done? S_InitSquare : S_Board;
			S_InitSquare: ns = S_Det;
			S_Det: ns = S_Square;
			S_Square: ns = square_done? (wasSel? S_Square : (x1_leg_545? (y1_leg_464? S_Clear : S_Det) : S_Det)) : S_Square;
		endcase
	// always_comb
	
	assign square_start = ps == S_Clear & ps == S_Board & ps == S_Square;
	assign draw_sel = isSel & ps == S_Det;
	assign draw_sel_square = square_done & wasSel & ps == S_Square;
	assign move_next_square = square_done & ~wasSel & ~x1_leg_545 & ps == S_Square;
	assign move_next_row = square_done & ~wasSel & x1_leg_545 & ~y1_leg_464 & ps == S_Square;
	
endmodule  // board_renderer_ctrl