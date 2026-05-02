/* Test bench for FIR module (FIR Filter)
 * Creates random audio input
 */
module FIR_tb ();

	// NEED TO UPDATE SIGNALS TO REFLECT FIR
	parameter WIDTH = 24;
	parameter N = 3;
	parameter NUM_TRIALS = 4; // Number of times SAMPLE sequence is fed
	logic [23:0] in, out;
	logic reset, clk;
	parameter SAMPLE = 2**N;
	
	FIR #(WIDTH, N) dut (.*);
	
	// Set up the clock
	parameter CLOCK_PERIOD=100;
	initial clk = 0;
	always #(CLOCK_PERIOD/2) clk = ~clk;
	
	initial begin
		logic [SAMPLE-1:0][WIDTH-1:0] ran_in;
		automatic integer avg = 0;
		automatic integer random = $urandom();
		
		for (int x = 0; x < SAMPLE; x++) begin
			ran_in[x] = random + x*SAMPLE; // Fills each element manually
		end
		
		reset <= 1; @(posedge clk);
		reset <= 0; 
		
	   for (int i = 0; i < SAMPLE; i++) begin
			in <= ran_in[i];
			avg += (ran_in[i]) / SAMPLE;
			@(posedge clk); 
	   end // for loop
		
		for (int y = 0; y < (NUM_TRIALS * SAMPLE); y++) begin
			// avg is stable: what leaves == what enters (same cyclic index)
			avg -= (ran_in[y % SAMPLE]) / SAMPLE;          // Oldest leaving
			avg += (ran_in[y % SAMPLE]) / SAMPLE;          // Newest entering (same value)
			in <= ran_in[y % SAMPLE];
			@(posedge clk);
			assert(out == avg[23:0]) else
				$error("FAIL at y=%0d: out=%0d, expected avg=%0d", y, out, avg[23:0]);
		end

		$stop; // pause simulation
	end // initial

endmodule // test