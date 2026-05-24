// star animation
module drawer (clk, reset, ready, done, start, draw, x0, y0, x1, y1);
	
	// inputs and outputs
	input logic clk;
	input logic reset, ready, done;
	output logic start, draw;
	output logic [10:0] x1, x0, y1, y0;
	// FSM states
	enum logic [3:0] {ONE = 4'b0000, TWO = 4'b0001, THREE = 4'b0010, FOUR = 4'b0011, FIVE = 4'b0100, SIX = 4'b0101, SEVEN = 4'b0110, EIGHT = 4'b0111, NINE = 4'b1000, TEN = 4'b1001, ERASE = 4'b1010, INCR = 4'b1011, RESTART = 4'b1100, HOLD = 4'b1101} ps, ns;
	// declaration of arrays and binary logic
	logic [10:0] x_star_values [4:0];
	logic [10:0] y_star_values [4:0];
	logic [10:0] x_sparkle_values [9:0];
	logic [10:0] y_sparkle_values [9:0];
	logic [10:0] changer;
	logic draw_star;
	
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
	assign x_sparkle_values[2] = 11'd339 - changer;
	assign x_sparkle_values[3] = 11'd304 - changer;
	assign x_sparkle_values[4] = 11'd341 + changer;
	assign x_sparkle_values[5] = 11'd376 + changer;
	assign x_sparkle_values[6] = 11'd320;
	assign x_sparkle_values[7] = 11'd320;
	assign x_sparkle_values[8] = 11'd339 - changer;
	assign x_sparkle_values[9] = 11'd304 - changer;
	
	assign y_sparkle_values[0] = -(11'd1)*(x_sparkle_values[0]-11'd320) + 11'd240;
	assign y_sparkle_values[1] = -(11'd1)*(x_sparkle_values[1]-11'd320) + 11'd240;
	assign y_sparkle_values[2] = 11'd240;
	assign y_sparkle_values[3] = 11'd240;
	assign y_sparkle_values[4] = (11'd1)*(x_sparkle_values[4]-11'd320) + 11'd240;
	assign y_sparkle_values[5] = (11'd1)*(x_sparkle_values[5]-11'd320) + 11'd240;
	assign y_sparkle_values[6] = 11'd259 - changer;
	assign y_sparkle_values[7] = 11'd224 - changer;
	assign y_sparkle_values[8] = -(11'd1)*(x_sparkle_values[8]-11'd320) + 11'd240;
	assign y_sparkle_values[9] = -(11'd1)*(x_sparkle_values[9]-11'd320) + 11'd240;
	
	// draw star or sparkles
	assign draw_star = ps < SIX? 1'b1 : 1'b0;  // now drawing star
	// start signal to drawer
	assign start = ready? 1'b1 : 1'b0;  // start drawing when we aren't changing values
	
	// start and end points
	assign x0 = (draw_star? x_star_values[ps] : x_sparkle_values[(ps-SIX)*2]); // x start point: draw star or sparkles
	assign y0 = (draw_star? y_star_values[ps] : y_sparkle_values[(ps-SIX)*2]); // y start point: draw star or sparkles
	assign x1 = (draw_star? (ps == FIVE? x_star_values[0] : x_star_values[ps + 1]) : x_sparkle_values[(ps-SIX)*2 + 1]);  // x end point: draw star or sparkles
	assign y1 = (draw_star? (ps == FIVE? y_star_values[0] : y_star_values[ps + 1]) : y_sparkle_values[(ps-SIX)*2 + 1]);  // y end point: draw star or sparkles
	
	always_comb begin  // state decider
		case(ps)
			HOLD: ns = ONE;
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
		default: ns = ps;
		endcase
	end
	
	// clock
	always_ff @(posedge clk) begin
		// reset
		if (reset) begin
			ps = ONE;
			changer = 11'd0;
			draw = 1'b1;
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
	end  // always_ff
endmodule