// Top-level module that defines the I/Os for the DE-1 SoC board
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, GPIO_1, CLOCK_50);
    output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	 output logic [9:0]  LEDR;
    input  logic [3:0]  KEY;
    input  logic [9:0]  SW;
    output logic [35:0] GPIO_1;
    input logic CLOCK_50;
	 
	 /* Set up system base clock to 1526 Hz (50 MHz / 2**(14+1))
	    ===========================================================*/
	 logic [31:0] clk;
	 
	 clock_divider divider (.clock(CLOCK_50), .divided_clocks(clk));
	 // TASK 2 AND 3
	 // module task2 (input logic clk, wren, input logic [4:0] addr, input logic [2:0] din, output logic [2:0] dout);
	 logic [2:0] ram1_out;
	 logic [2:0] ram2_out;
	 logic [2:0] dout;
	 logic [4:0] count;
	 logic [31:0] divided_clocks;
	 logic RST;                   // reset - toggle this on startup
	 logic task2Clock;
	 logic counterEnable;
	 
	 pulseGenerator pg (.reset(RST), .clk(CLOCK_50), .in(divided_clocks[25]), .out(counterEnable));
	 synch s1 (.reset(1'b0), .clk(CLOCK_50), .in(~KEY[3]), .out(RST));
	 synch s2 (.reset(1'b0), .clk(CLOCK_50), .in(~KEY[0]), .out(task2Clock)); 
	 
	 // Decide output
	 mux2_1_3bit mx1 (.words_in({ram2_out, ram1_out}), .sel(SW[9]), .word_out(dout));
	 
	 // Determine count
	 clock_divider cd (.clock(CLOCK_50), .divided_clocks(divided_clocks));
	 fiveBitCounter fbc (.clk(CLOCK_50), .enable(counterEnable), .reset(RST), .out(count));
	 
	 // Instantiated task 2 and 3 w/ wren conflict prevention
	 task2 ram1 (.clk(task2Clock), .wren((SW[0] & ~SW[9])), .addr(SW[8:4]), .din(SW[3:1]), .dout(ram1_out));
	 ram32x3port2 ram2 (.clock(CLOCK_50), .data(SW[3:1]), .rdaddress(count), .wraddress(SW[8:4]),
							.wren((SW[0] & SW[9])), .q(ram2_out));
	 
	 // Decide HEX3 and HEX2 output (display raddress or nothing)
	 logic [6:0] HEX3_inter;
	 logic [6:0] HEX2_inter;
	 mux2_1_7bit mx3 (.words_in({HEX3_inter, 7'b1111111}), .sel(SW[9]), .word_out(HEX3));
	 mux2_1_7bit mx2 (.words_in({HEX2_inter, 7'b1111111}), .sel(SW[9]), .word_out(HEX2));
	 
	 // write address
	 seg7 hFive({3'b000, SW[8]}, HEX5);
	 seg7 hFour(SW[7:4], HEX4);
	 // write data
	 seg7 hOne({1'b0, SW[3:1]}, HEX1);
	 // read address (cycle read addresses once per second)
	 seg7 hThree({3'b000, count[4]}, HEX3_inter);
	 seg7 hTwo(count[3:0], HEX2_inter);
	 // word content/dataout
	 seg7 hZero({1'b0, dout}, HEX0); 
	 
	 // "no test bench or waveforms are needed for this module"
	 
endmodule