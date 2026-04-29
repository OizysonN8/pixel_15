/* Test bench for FIR module (FIR Filter)
 *
 */
module FIR_tb ();

	// NEED TO UPDATE SIGNALS TO REFLECT FIR
	parameter WIDTH = 24;
	parameter SIZE = 8;
	parameter NUM_DIN = 16;
	logic [23:0] din, dout;
	logic reset, clk;
	
	//FIR dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
		clk <= 0;
		forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	initial begin
		logic [SIZE-1:0][WIDTH-1:0] ran_din;
		integer avg = 0;
		
		for (int x = 0; x < SIZE; x++) begin
			ran_din[x] = $urandom(); // Fills each element manually
		end
		
	   for (int i = 0; i < SIZE; i++) begin
			din <= ran_din + i;
			avg += (ran_din + i) / 8;
			@(posedge clk); 
	   end // for loop
		
		for (int y = 0; y < NUM_DIN - SIZE; y++) begin
			assert(dout == avg);
			din <= ran_din + y;
			avg -= (ran_din + y) / SIZE;
			avg += (ran_din + y + SIZE) / SIZE;
			@(posedge clk);
		end // for loop

		$stop; // pause simulation
	end // initial

endmodule // test