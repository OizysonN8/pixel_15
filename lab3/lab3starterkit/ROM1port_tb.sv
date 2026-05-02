// Test bench for Quartus IP ROM1port
`timescale 1 ps / 1 ps
module ROM1port_tb ();

  logic	[15:0]  address;
  logic	  		  clock;
  logic	[23:0]  q;
  
  ROM1port dut (.*);
  
  // Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock;
	end
	
	// Cycle through every address
	// Should contain contents of annoying.mif
	initial begin
		for (int i = 0; i < 48000; i++) begin
			address = i; @(posedge clock);
		end
					     @(posedge clock);
						  @(posedge clock);
		$stop;
	end
	
endmodule  // ROM1port_tb
  
  