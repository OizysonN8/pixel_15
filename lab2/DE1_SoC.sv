// Top-level module that defines the I/Os for the DE-1 SoC board
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, GPIO_1, CLOCK_50);
    output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	 output logic [9:0]  LEDR;
    input  logic [3:0]  KEY;
    input  logic [9:0]  SW;
    output logic [35:0] GPIO_1;
    input logic CLOCK_50;

	 // Turn off HEX displays
    // assign HEX0 = '1;
    // assign HEX1 = '1;
    // assign HEX2 = '1;
    assign HEX3 = '1;
    // assign HEX4 = '1;
    // assign HEX5 = '1;
	 
	 
	 /* Set up system base clock to 1526 Hz (50 MHz / 2**(14+1))
	    ===========================================================*/
	 logic [31:0] clk;
	 logic SYSTEM_CLOCK;
	 
	 clock_divider divider (.clock(CLOCK_50), .divided_clocks(clk));
	 
	 assign SYSTEM_CLOCK = clk[14]; // 1526 Hz clock signal	 
	 
	 /* If you notice flickering, set SYSTEM_CLOCK faster.
	    However, this may reduce the brightness of the LED board. */
	
	 
	 /* Set up LED board driver
	    ================================================================== */
	 logic [15:0][15:0]RedPixels; // 16 x 16 array representing red LEDs
    logic [15:0][15:0]GrnPixels; // 16 x 16 array representing green LEDs
	 logic RST;                   // reset - toggle this on startup
	 
	 assign RST = ~KEY[0];
	 
	 /* Standard LED Driver instantiation - set once and 'forget it'. 
	    See LEDDriver.sv for more info. Do not modify unless you know what you are doing! */
	 LEDDriver Driver (.CLK(SYSTEM_CLOCK), .RST, .EnableCount(1'b1), .RedPixels, .GrnPixels, .GPIO_1);
	 
	 // TASK 2 AND 3
	 // module task2 (input logic clk, wren, input logic [4:0] addr, input logic [2:0] din, output logic [2:0] dout);
	 logic [2:0] dout;
	 
	 task2 ram(KEY[3], SW[0], SW[8:4], SW[3:1], dout);
	 if (SW[9]) begin
	   //  To do: use task 3 ram module
		
	 end
	 else begin
	   // To do: adapt task 2 stuff
	 end
	 // write address
	 seg7 hFive({3'b000, SW[8]}, HEX5);
	 seg7 hFour(SW[7:4], HEX4);
	 // write data
	 seg7 hOne({1'b0, SW[3:1]}, HEX1);
	 // read address (cycle read addresses once per second)
	 // To do: DOES NOT COMPILE: fill in the left parameters of these functions
	 seg7 hThree(, HEX3);
	 seg7 hTwo(, HEX2);
	 // word content/dataout
	 seg7 hZero({1'b0, dout}, HEX0); 
	 // To do left: use CLOCK_50 to synchronize system and KEY3 as reset signal
	 
	 
	 
	 
	 // "no test bench or waveforms are needed for this module"
	 
	 /* LED board test submodule - paints the board with a static pattern.
	    Replace with your own code driving RedPixels and GrnPixels.
		 
	 	 KEY0      : Reset
		 =================================================================== */
	 LED_test test (.RST(~KEY[0]), .RedPixels, .GrnPixels);
	 
endmodule