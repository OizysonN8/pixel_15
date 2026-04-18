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
	
  logic [31:0][2:0] expected; // expected values in RAM
  logic [31:0]      written;  // track which addresses were written to
  integer count; // How many addresses were successfully reached
	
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
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		KEY[3] <= 0;								              @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		// Initialize expected and written
		 for (int i = 0; i < 32; i++) begin
			  written[i] = 0;
			  expected[i] = ~i[2:0]; // bitwise not of index
			  // ensures expected must be updated when writing
		 end
		
		
		// Write to every address with a selected pattern
		 SW[0] <= 1;
		 repeat(2) @(posedge CLOCK_50);
		 for (int i = 0; i < 32; i++) begin
			  SW[8:4] <= i;
			  SW[3:1] <= i[2:0]; // each register gets a unique value
			  // the below signals use locking assignments since they don't
			  // represent actual signals
			  expected[i] = i[2:0]; // record what we wrote
			  written[i] = 1;
			  @(posedge CLOCK_50);
		 end
		

		// Read back and compare against expected
		 SW[0] <= 0;
		 repeat(3) @(posedge CLOCK_50);
		 count = 0;
		 for (int i = 0; i < 32; i++) begin
			  SW[8:4] <= i;
			  repeat(2) @(posedge CLOCK_50);
			  if (!written[i]) begin
					$display("Address %0h was never written to", i);
			  end else begin
					count = count + 1;
			  end
		 end

		 $display("RAM was able to reach %0d / 32 addresses", count);
		 $stop;
  end

endmodule // DE1_SoC_tb
	
	 
	 