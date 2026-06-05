// testbench for board renderer.
module board_renderer_tb ();

	// port definitions
	logic clk, reset; 
	logic [2:0] num_rows;
	logic [5:0][22:0] tile_info;  // num_rows^2 rows
	logic write, all_done;
	logic [10:0] draw_x, draw_y;
	
	// module instantiation
	board_renderer dut (.*);
	
	// clock
	initial clk = 0;
   always #50 clk = ~clk;
	
	initial begin  // k = rows, j = cols
		reset = 1; @(posedge clk);
		reset = 0;
		for (int k = 0; k < 4; k++) begin  // for each row
			for (int j = 0; j < 4; j++) begin  // draw the row
				tile_info[k*4+j][10:0] = 11'd95 + j*(460/4);
				tile_info[k*4+j][21:11] = 11'd15 + k*(460/4);
				tile_info[k*4+j][22] = 1'b0;
			end
		end
		tile_info[0][22] = 1'b1;
		for (int l = 16; l < 64; l++) begin
			tile_info[l][10:0] = 11'd0;
			tile_info[l][21:11] = 11'd0;
			tile_info[l][22] = 1'b0;
		end
		num_rows = 3'b100; @(posedge clk);
		
		wait(all_done); @(posedge clk);
		$stop;
	end
	
endmodule  // board_renderer
	
	