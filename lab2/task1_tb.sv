`timescale 1 ps / 1 ps
/*
Test Bench of task1. Ensures every address can be written to and read from
*/
module task1_tb ();
  logic  [4:0] address;  // Address
  logic        clock;
  logic  [2:0] data;     // DataIn
  logic        wren;     // Write
  logic [2:0] q;        // DataOut
  
  // Instantiate Device under Test
  // task1 dut (.*); // test task1
  task2 dut (.clk(clock), .wren(wren), .addr(address), .din(data), .dout(q)); // test task2
  
  // Set up the clock
	parameter CLOCK_PERIOD=50;
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock;
	end
	
	logic [31:0][2:0] visited; // Which bits have been written to and read from
	integer count;

	initial begin
		// initialize visited to all 0's
		for (int i = 0; i < 32; i++) begin
			for (int j = 0; j < 3; j++) begin
				visited[i][j] = 1'b0;
			end
		end
		
		// Write to every address
		data <= 3'b111; wren <= 0; 
		repeat(3); @(posedge clock);
		for (int i = 0; i < 32; i++) begin
			address <= i;
			wren <= 1; @(posedge clock);
		end
		
		// Read from every address
		for (int i = 0; i < 32; i++) begin
			address <= i;
			for (int j = 0; j < 3; j++) begin
				visited[i][j] <= q[j];
			end
			@(posedge clock);
		end
		
		count = 0;
		for (int i = 0; i < 32; i++) begin
			for (int j = 0; j < 3; j++) begin
				if (~visited[i][j])
					// Display any possible bits that we failed to visit
					$display("Failed to reach bit %0d of address %0h", j, i);
				else
					count = count + 1;
			end
		end
		// Record number of states visited
		$display("ram32x3 was able to reach %0d", count, " bits in memory");
		$stop;  // pause the simulation
	end


endmodule // task1_tb