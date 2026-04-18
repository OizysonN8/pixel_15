`timescale 1 ps / 1 ps
/*
Test Bench of task1. Ensures every address can be written to and read from
*/
module task1_tb ();
  logic [4:0] address; // Address
  logic       clock;
  logic [2:0] data;    // DataIn
  logic       wren;    // Write
  logic [2:0] q;       // DataOut
  
  // Instantiate Device under Test
  // Can test task1 or task2
  // task1 dut (.*); // uncomment to test task1
  task2 dut (.clk(clock), .wren(wren), .addr(address), .din(data), .dout(q)); // test task2
  
  // Set up the clock
	parameter CLOCK_PERIOD=50;
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock;
	end // initial
	
	logic [31:0][2:0] expected; // expected values in RAM
	logic [31:0]      written;  // track which addresses were written to
	integer           count;    // How many addresses were successfully reached

	initial begin
		 // Initialize expected and written
		 for (int i = 0; i < 32; i++) begin
			  written[i] = 0;
			  expected[i] = ~i[2:0]; // bitwise not of index
			  // ensures expected must be updated when writing; see line 41
		 end // closes for loop

		 // Write to every address with a selected pattern
		 wren <= 1;
		 repeat(2) @(posedge clock);
		 for (int i = 0; i < 32; i++) begin
			  address <= i;
			  data <= i[2:0]; // each register gets a unique value
			  // the below signals use blocking assignments since they don't
			  // represent actual signals
			  expected[i] = i[2:0]; // record what we wrote
			  written[i] = 1;
			  @(posedge clock);
		 end // closes for loop

		 // Read back and compare against expected
		 wren <= 0;
		 repeat(3) @(posedge clock);
		 count = 0;
		 for (int i = 0; i < 32; i++) begin
			  address <= i;
			  repeat(2) @(posedge clock);
			  if (!written[i]) begin
					$display("Address %0h was never written to", i);
			  end else if (q !== expected[i]) begin
					$display("Mismatch at address %0h: expected %0b, got %0b", i, expected[i], q);
			  end else begin
					count = count + 1;
			  end
		 end

		 $display("RAM was able to reach %0d / 32 addresses", count);
		 $stop;
	end


endmodule // task1_tb