/* Test bench for FIR module (FIR Filter)
 * Creates random audio input
 */
module FIR_tb ();

	// NEED TO UPDATE SIGNALS TO REFLECT FIR
	parameter WIDTH = 24;
	parameter N = 1;
	parameter NUM_TRIALS = 4; // Number of times sample sequence is fed
	logic [23:0] in, out;
	logic reset, clk;
	parameter sample = 2**N;
	
	FIR dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial begin
		clk <= 0;
		forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end
	
	initial begin
		logic [sample-1:0][WIDTH-1:0] ran_in;
		automatic integer avg = 0;
		integer random = $urandom();
		
		for (int x = 0; x < sample; x++) begin
			ran_in[x] = random + x*2; // Fills each element manually
		end
		
		reset <= 1; @(posedge clk);
		reset <= 0; 
		
	   for (int i = 0; i < sample; i++) begin
			in <= ran_in[i];
			avg += (ran_in[i]) / sample;
			@(posedge clk); 
	   end // for loop
		
		for (int y = 0; y < (NUM_TRIALS * sample); y++) begin
			assert(out == avg);
			in <= ran_in[y % sample];
			avg -= (ran_in[(y + 1) % sample]) / sample;
			avg += (ran_in[y % sample]) / sample;
			@(posedge clk);
		end // for loop

		$stop; // pause simulation
	end // initial

endmodule // test