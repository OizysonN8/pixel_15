// Test bench for Quartus IP ram32x8 module
`timescale 1 ps / 1 ps
module ram32x8_tb ();

	logic	[4:0]  address;
	logic	  clock;
	logic	[7:0]  data;
	logic	  wren;
	logic	[7:0]  q;
  
  ram32x8 dut (.*);
  
  // Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock;
	end
	
	// Cycle through every address
	// Should contain contents of annoying.mif
	initial begin
		data = 8'b00000000; wren = 0; @(posedge clock);  // read entire RAM to verify its contents
		for (int i = 0; i < 32; i++) begin
			address = i; @(posedge clock);
		end
												@(posedge clock);
								  wren = 1; @(posedge clock);  // write to some addresses
		for (int j = 0; j < 10; j += 2) begin
			address = j; data = j; @(posedge clock);
		end
												@(posedge clock);
		$stop;
	end
	
endmodule  // ram32x8_tb