`timescale 1 ps / 1 ps
module DE1_SoC_tb ();

  logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
  logic [9:0]  LEDR;
  logic [3:0]  KEY;
  logic [9:0]  SW;
  logic [35:0] GPIO_1;
  logic CLOCK_50;

  DE1_SoC dut(.*);

  // Set up the CLOCK_50
  parameter CLOCK_50_PERIOD=50;
  initial begin
    CLOCK_50 <= 0;
    forever #(CLOCK_50_PERIOD/2) CLOCK_50 <= ~CLOCK_50;
  end

  logic [31:0][2:0] visited; // Which bits have been written to and read from
  integer count;
	
// do twice
// let counter iterate through everything
// wren = SW[0]
// input data = SW[3:1]
// address = SW[8:4]


// memory address = HEX[5:4]
// read address = HEX[3:2] Quartus module only
// input data = HEX1
// output data = HEX0
  initial begin
		// initialize visited to all 0's
		KEY[3] <= 1; KEY[0] <= 0; SW[0] <= 0; SW[9] <= 0; @(posedge CLOCK_50);
		KEY[3] <= 0;								              @(posedge CLOCK_50);
		for (int i = 0; i < 32; i++) begin
			for (int j = 0; j < 3; j++) begin
				visited[i][j] = 1'b0; @(posedge CLOCK_50);
			end
		end
		
		// Write to every address
		SW[3:1] <= 3'b111; SW[0] <= 0; 
		for (int i = 0; i < 32; i++) begin
			SW[8:4] <= i; @(posedge CLOCK_50);
			SW[0] <= 1; @(posedge CLOCK_50);
			SW[0] <= 0; @(posedge CLOCK_50);
		end
		
		// Read from every address
		for (int i = 0; i < 32; i++) begin
			SW[8:4] <= i; @(posedge CLOCK_50);
			for (int j = 0; j < 3; j++) begin
				visited[i][j] <= HEX0; @(posedge CLOCK_50);
			end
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

endmodule // DE1_SoC_tb
	
	 
	 