// Testbench for line_drawer module
module line_drawer_tb ();

	// inputs
	logic clk, reset, start;
	logic [10:0]	x0, y0, x1, y1;
	// outputs
	logic ready, write, done;
	logic [10:0]	draw_x, draw_y;
	
	line_drawer dut (.*);
	
	// clock
	initial clk = 1;
   always #50 clk = ~clk;
	
	// test cases
	initial begin
		reset = 1; start = 0; x0 = 11'b00000000000; y0 = 11'b00000000000; x1 = 11'b00000000000; y1 = 11'b00000000000; @(posedge clk);
		// gradual tests, x changes more than y
		// positive right, up: num cycles is abs(x1-x0+1)
		reset = 0; x0 = 11'd220; y0 = 11'd413; x1 = 11'd420; y1 = 11'd67;  @(posedge clk);
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		reset = 0; x0 = 11'd319; y0 = 11'd241; x1 = 11'd321; y1 = 11'd239;  @(posedge clk);
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		/*
		reset = 0; x0 = 11'd147; y0 = 11'd340; x1 = 11'd493; y1 = 11'd140;  @(posedge clk);
		start = 1; @(posedge clk);
		start = 0;
		
		/*
		// positive left, up: num cycles is abs(x1-x0+1)
		x0 = 11'b00100000000; y0 = 11'b00000000100; x1 = 11'b00011111100; y1 = 11'b00000000011;  @(posedge clk); // (256, 4) to (252, 3)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		// negative right, down: num cycles is abs(x1-x0+1)
		x0 = 11'b00000000001; y0 = 11'b00000000101; x1 = 11'b00000010000; y1 = 11'b00000000111;  @(posedge clk); // (1, 5) to (16, 7)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		// negative left, down: num cycles is abs(x1-x0+1)
		x0 = 11'b00000010000; y0 = 11'b00000000001; x1 = 11'b00000000010; y1 = 11'b00000000010;  @(posedge clk); // (16, 1) to (2, 2)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		// steep tests, y changes more than x
		// steep positive right, up: num cycles is abs(y1-y0+1)
		x0 = 11'b00000000000; y0 = 11'b00000000100; x1 = 11'b00000000001; y1 = 11'b00000000000;  @(posedge clk); // (0, 4) to (1, 0)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		// steep positive left, up: num cycles is abs(y1-y0+1)
		x0 = 11'b00000000100; y0 = 11'b00011111100; x1 = 11'b00000000010; y1 = 11'b00100000000;  @(posedge clk); // (4, 256) to (2, 252)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		// steep negative right, down: num cycles is abs(y1-y0+1)
		x0 = 11'b00000000001; y0 = 11'b00000000001; x1 = 11'b00000000010; y1 = 11'b00000001000;  @(posedge clk); // (1, 1) to (2, 8)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		// steep negative left, down: num cycles is abs(y1-y0+1)
		x0 = 11'b00000000101; y0 = 11'b00000000100; x1 = 11'b00000000100; y1 = 11'b00000001011;  @(posedge clk); // (5, 4) to (4, 11)
		start = 1; @(posedge clk);
		start = 0;
		
		wait(done);
		*/
		$stop;
	end

endmodule  // line_drawer_tb