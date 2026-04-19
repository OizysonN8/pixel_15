/* Top-level module that defines the I/Os for the DE-1 SoC board
 * Implements combined task2 and task3, toggled by SW[9] (0=task2, 1=task3)
 * task2: a single port 32x3 RAM module with a button input (KEY[0]) clock
 * task3: a dual port 32x3 RAM wherein the raddress is cycled by a 5-bit counter
 */
module DE1_SoC (
    output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, // 7-seg displays
	 output logic [9:0]  LEDR,
    input  logic [3:0]  KEY,
    input  logic [9:0]  SW,
    input logic CLOCK_50
	 );
	 
	 logic [2:0] ram1_out; // output from task2 ram module
	 logic [2:0] ram2_out; // output from task3 ram module (ram32x3port2)
	 logic [2:0] dout; // ram output to be displayed on hex1
	 logic [4:0] count; // Current read address for task3 ram module
	 logic [31:0] divided_clocks; // Clock cycles slower than CLOCK_50
	 logic RST; // Reset signal for incrementing count
	 logic task2Clock; // User triggered clock signal for task2 ram
	 logic counterEnable; // Enable signal for counter increment
	 
	 // read address busses for hex 3 and 2
	 logic [6:0] HEX3_inter;
	 logic [6:0] HEX2_inter;
	 
	 // Make a task2Clock signal synchronized 
	 synch s2 (.reset(1'b0), .clk(CLOCK_50), .in(~KEY[0]), .out(task2Clock)); 
	 
	 // Instantiated task 2 and 3 w/ wren conflict prevention
	 // ram32x3port2 (task3) can write when SW[9]=1, task2 ram can write when SW[9]=0
	 task2 ram1 (.clk(task2Clock), .wren((SW[0] & ~SW[9])), .addr(SW[8:4]), .din(SW[3:1]), .dout(ram1_out));
	 ram32x3port2 ram2 (.clock(CLOCK_50), .data(SW[3:1]), .rdaddress(count), .wraddress(SW[8:4]),
							.wren((SW[0] & SW[9])), .q(ram2_out));
	 
	 // Decide read output
	 mux2_1_3bit mx1 (.words_in({ram2_out, ram1_out}), .sel(SW[9]), .word_out(dout));
	 
	 // Determine read address when task3 toggled
	 clock_divider cd (.clock(CLOCK_50), .divided_clocks(divided_clocks)); // Make a 0.75 hz clock
	 // Generate a pulse to send to counter every divided clock cycle (every ~1.33 seconds)
	 pulseGenerator pg (.reset(RST), .clk(CLOCK_50), .in(divided_clocks[25]), .out(counterEnable));
	 // Make a synchronized reset signal for below counter
	 synch s1 (.reset(1'b0), .clk(CLOCK_50), .in(~KEY[3]), .out(RST));
	 // Increment a count 0 to 31 to use as read address
	 fiveBitCounter fbc (.clk(CLOCK_50), .enable(counterEnable), .reset(RST), .out(count));
	 
	 // Decide HEX3 and HEX2 output
	 // (display raddress when in task2, or nothing when in task3)
	 mux2_1_7bit mx3 (.words_in({HEX3_inter, 7'b1111111}), .sel(SW[9]), .word_out(HEX3));
	 mux2_1_7bit mx2 (.words_in({HEX2_inter, 7'b1111111}), .sel(SW[9]), .word_out(HEX2));
	 
	 // Hex display logic
	 // display write address on hexes 5 and 4
	 seg7 hFive({3'b000, SW[8]}, HEX5);
	 seg7 hFour(SW[7:4], HEX4);
	 // display write data on hex 1
	 seg7 hOne({1'b0, SW[3:1]}, HEX1);
	 // display read address on hexes 3 and 2 when task3 toggled
	 seg7 hThree({3'b000, count[4]}, HEX3_inter);
	 seg7 hTwo(count[3:0], HEX2_inter);
	 // display read output onn hex 1
	 seg7 hZero({1'b0, dout}, HEX0); 
	 
endmodule