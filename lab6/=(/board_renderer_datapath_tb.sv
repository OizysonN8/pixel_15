// test bench for board renderer datapath.
module board_renderer_datapath_tb ();

	// port definitions
	logic clk, clear_screen, draw_back, draw_fsquare, draw_sel, draw_sel_square, incr_i;
	logic [2:0] num_rows;
	logic [5:0][22:0] tile_info;  // num_rows^2 rows
	logic [10:0] x0, x1, y0, y1; // data in
	logic isSel, wasSel, finished;
	logic [5:0] i;  // num_rows bits
	// isSel dependent on hard code
	// wasSel dependent on asmd
	
	// module instantiation
	board_renderer_datapath dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	// intermediate vars
	logic [5:0] arr;
	assign clear_screen = arr[0];
	assign draw_back = arr[1];
	assign draw_fsquare = arr[2]; 
	assign draw_sel = arr[3]; 
	assign draw_sel_square = arr[4]; 
	assign incr_i = arr[5];
	
	initial begin
		for (int j = 0; j < 2; j++) begin
			tile_info[j][10:0] = 11'd95 + j*(460/2);
			tile_info[j][21:11] = 11'd15;
			tile_info[j][22] = 1'b0;
		end
		for (int k = 2; k < 4; k++) begin
			tile_info[k][10:0] = 11'd95 + (k-2)*(460/2);
			tile_info[k][21:11] = 11'd15 + (460/2);
			tile_info[k][22] = 1'b0;
		end
		tile_info[0][22] = 1'b1;
		for (int l = 4; l < 64; l++) begin
			tile_info[l][10:0] = 11'd0;
			tile_info[l][21:11] = 11'd0;
			tile_info[l][22] = 1'b0;
		end
		num_rows = 3'b010; @(posedge clk);
		for (int o = 1; o < 64; o*=2) begin
				arr = o; @(posedge clk);
			end
		for (int m = 0; m < 3; m++) begin
			for (int n = 8; n < 64; n*=2) begin
				arr = n; @(posedge clk);
			end
		end
		$stop;
	end  // initial
	
endmodule  // board_renderer_datapath_tb