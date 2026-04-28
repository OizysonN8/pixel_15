/* Test bench for ???
 *
 */
module test_tb ();

	parameter NUM_DIN = 20;
	logic [23:0] din, dout;
	logic clk;
	
	// FIR dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
		clk <= 0;
		forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	initial
		rand logic [23:0] ran_din;
		integer avg;
	   for (int i = 0; i < 8; i++) begin
			din <= ran_din + i;
			avg += (ran_din + i) / 8;
			@(posedge clk); 
	   end // for loop
		
		for (int y = 0; y < NUM_DIN - 8; y++) begin
			assert(dout == avg);
			din <= ran_din + i;
			avg -= (ran_din + i) / 8;
			avg += (ran_din + i + 8) / 8;
			@(posedge clk);
		end // for loop

		$stop; // pause simulation
	end // initial

endmodule // test