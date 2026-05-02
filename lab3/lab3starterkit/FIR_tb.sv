/* Test bench for FIR module (FIR Filter)
 * Generates random audio input and compares the FIR output to its own calculated avg
 * No input or output signals
 */ 
module FIR_tb ();

	parameter WIDTH = 24; // Data width
	parameter N_BITS = 3; // Average across 2^N_BITS clock cycles
	parameter SAMPLE = 2**N_BITS; // Used for test benching, not fed to module
	parameter NUM_TRIALS = 4; // Number of times SAMPLE sequence is fed
	logic [23:0] in, out; // data in and out
	logic reset, clk;
	
	// module instantiation
	FIR #(WIDTH, N_BITS) dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial clk = 0;
	always #(CLOCK_PERIOD/2) clk = ~clk;
	
	initial begin
		logic [SAMPLE-1:0][WIDTH-1:0] ran_in; // Inputs 
		// Automatic keyword prevents static error since these are locally declared
		automatic integer avg = 0; // current average (testbench's output)
		automatic integer random = $urandom(); // Generate initial random input
		
		for (int x = 0; x < SAMPLE; x++) begin
			ran_in[x] = random + x*SAMPLE; // Fills each element manually
			// Each input is +SAMPLE greater than the other one to prevent
			// consecutive inputs from averaging to the same value.
		end // end for loop
		
		reset <= 1; @(posedge clk); // reset
		reset <= 0; 
		
		// Feed initial #(SAMPLE) inputs
	   for (int i = 0; i < SAMPLE; i++) begin
			in <= ran_in[i];
			avg += (ran_in[i]) / SAMPLE;
			@(posedge clk); 
	   end // for loop
		
		// Feed #(SAMPLE) inputs for #(NUM_TRIALS)
		for (int y = 0; y < (NUM_TRIALS * SAMPLE); y++) begin
			avg -= (ran_in[y % SAMPLE]) / SAMPLE; // Oldest leaving (SAMPLE e.g. 2^N clock cycles ago)
			avg += (ran_in[y % SAMPLE]) / SAMPLE; // Newest entering (same value)
			in <= ran_in[y % SAMPLE];
			@(posedge clk);
			// Testbench and FIR output should be equivalent
			assert(out == avg[23:0]) else
				$error("FAIL at y=%0d: out=%0d, expected avg=%0d", y, out, avg[23:0]);
		end // end for loop

		$stop; // pause simulation
	end // initial

endmodule // FIR_tb