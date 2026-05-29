/* Module implementation of a growing star animation. Functions most similar to
 * an ASMD, with both a "controller" and "datapath" in this module. 
 * inputs:
 * clk - takes DE1-SoC's CLOCK_50
 * reset - resets the ASMD to ONE state. 
 * ready - ready signal from line drawer to symbolize we're ready to draw a line.
 * done - done signal from line drawer to symbolzie we're done drawing a line.
 * outputs:
 * start - start signal to line drawer to start drawing.
 * draw - signal to indicate whether to draw a white line or black line.
 *	x0 	- x coordinate of the first end point
 *	y0 	- y coordinate of the first end point
 *	x1 	- x coordinate of the second end point
 *	y1 	- y coordinate of the second end point
 */
module drawer (clk, reset, ready, done, start, draw, x0, y0, x1, y1);
	
	// inputs and outputs
	input logic clk;
	input logic reset, ready, done;
	output logic start, draw;
	output logic [10:0] x1, x0, y1, y0;
	// FSM states
	enum logic [3:0] {ONE, TWO, THREE, FOUR, FIVE, SIX, SEVEN, EIGHT, NINE, TEN, ERASE, INCR, RESTART, HOLD} ps, ns;
	// declaration of arrays and binary logic
	logic [10:0] x_star_values [4:0];
	logic [10:0] y_star_values [4:0];
	logic [10:0] x_sparkle_values [9:0];
	logic [10:0] y_sparkle_values [9:0];
	logic [10:0] changer;
	logic draw_star;
	logic [7:0] del;
	
	// hard coded star values
	// verilog hated it when I assigned all the variables in one line;
	assign x_star_values[0] = 11'd321 + changer;
	assign x_star_values[1] = 11'd319 - changer;
	assign x_star_values[2] = 11'd321 + changer;
	assign x_star_values[3] = 11'd320;
	assign x_star_values[4] = 11'd319 - changer;
	
	assign y_star_values[0] = 11'd239 - changer; 
	assign y_star_values[1] = 11'd240; 
	assign y_star_values[2] = 11'd241 + changer; 
	assign y_star_values[3] = 11'd239 - changer; 
	assign y_star_values[4] = 11'd241 + changer;
	
	// hard coded sparkle values
	assign x_sparkle_values[0] = 11'd341 + changer;
	assign x_sparkle_values[1] = 11'd376 + changer;
	assign x_sparkle_values[2] = 11'd289 - changer;
	assign x_sparkle_values[3] = 11'd254 - changer;
	assign x_sparkle_values[4] = 11'd341 + changer;
	assign x_sparkle_values[5] = 11'd376 + changer;
	assign x_sparkle_values[6] = 11'd320;
	assign x_sparkle_values[7] = 11'd320;
	assign x_sparkle_values[8] = 11'd299 - changer;
	assign x_sparkle_values[9] = 11'd284 - changer;
	
	assign y_sparkle_values[0] = -(11'd1)*(x_sparkle_values[0]-11'd320) + 11'd240;
	assign y_sparkle_values[1] = -(11'd1)*(x_sparkle_values[1]-11'd320) + 11'd240;
	assign y_sparkle_values[2] = 11'd240;
	assign y_sparkle_values[3] = 11'd240;
	assign y_sparkle_values[4] = (11'd1)*(x_sparkle_values[4]-11'd320) + 11'd240;
	assign y_sparkle_values[5] = (11'd1)*(x_sparkle_values[5]-11'd320) + 11'd240;
	assign y_sparkle_values[6] = 11'd219 - changer;
	assign y_sparkle_values[7] = 11'd184 - changer;
	assign y_sparkle_values[8] = -(11'd1)*(x_sparkle_values[8]-11'd320) + 11'd240;
	assign y_sparkle_values[9] = -(11'd1)*(x_sparkle_values[9]-11'd320) + 11'd240;
	
	// draw star or sparkles
	assign draw_star = ps < SIX? 1'b1 : 1'b0;  // now drawing star
	// start signal to drawer
	assign start = (ready & ps != ERASE & ps != INCR & ps != RESTART & ps != HOLD)? 1'b1 : 1'b0;  // start drawing when we aren't changing values
	
	// start and end points
	assign x0 = (draw_star? x_star_values[ps] : x_sparkle_values[(ps-SIX)*2]); // x start point: draw star or sparkles
	assign y0 = (draw_star? y_star_values[ps] : y_sparkle_values[(ps-SIX)*2]); // y start point: draw star or sparkles
	assign x1 = (draw_star? (ps == FIVE? x_star_values[0] : x_star_values[ps + 1]) : x_sparkle_values[(ps-SIX)*2 + 1]);  // x end point: draw star or sparkles
	assign y1 = (draw_star? (ps == FIVE? y_star_values[0] : y_star_values[ps + 1]) : y_sparkle_values[(ps-SIX)*2 + 1]);  // y end point: draw star or sparkles
	
	always_comb begin  // state decider
		case(ps)
			HOLD: ns = (del == '1)? ONE : HOLD;
			ONE: ns = (done)? TWO : ONE;
			TWO: ns = (done)? THREE : TWO;
			THREE: ns = (done)? FOUR : THREE;
			FOUR: ns = (done)? FIVE : FOUR;
			FIVE: ns = (done)? SIX : FIVE;
			SIX: ns = (done)? SEVEN : SIX;
			SEVEN: ns = (done)? EIGHT : SEVEN;
			EIGHT: ns = (done)? NINE : EIGHT;
			NINE: ns = (done)? TEN : NINE;
			TEN: ns = (done)? (draw? ERASE : ((11'd171 > changer)? INCR : RESTART)) : TEN;
			ERASE: ns = HOLD;
			INCR: ns = HOLD;
			RESTART: ns = HOLD; // HOLD;
		endcase
	end  // always_comb
	
	// clock
	always_ff @(posedge clk) begin
		// reset
		if (reset) begin
			ps = ONE;
			changer = 11'd0;
			draw = 1'b1;
			del = '0;
		end
		else begin
			ps = ns;
		end
		// changer logic
		if (ps == INCR) begin
			draw = 1'b1;
			changer = changer + 11'd1;
		end
		if (ps == RESTART) begin
			draw = 1'b1;
			changer = 11'd0;
		end
		// draw or erase
		if (ps == ERASE) begin
			draw = 1'b0;
		end
		if (ps == HOLD) begin
		    del = del + 1'b1;
		end
	end  // always_ff
endmodule  // drawer