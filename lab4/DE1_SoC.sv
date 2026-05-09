module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);

	output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0]  LEDR;
	input  logic [3:0]  KEY;
	input  logic [9:0]  SW;
	input logic         CLOCK_50;
	
	// turn off unused 7 segment displays
	assign HEX2 = 7'b1111111;
	assign HEX3 = 7'b1111111;
	assign HEX4 = 7'b1111111;
	assign HEX5 = 7'b1111111;
	
	logic [6:0] disp_task1;
	logic [13:0] disp_task2;
	
	task1 (disp_task1, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);  // (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50)
	task2 (disp_task2[6:0], disp_task2[13:7], HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50);  // (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, CLOCK_50)
	
	assign HEX0 = SW[9]? disp_task2[6:0] : disp_task1;  // HIGH: task2, LOW: task1
	assign HEX1 = SW[9]? disp_task2[13:7] : 7'b1111111;  // HIGH: task2, LOW: task1

endmodule  // DE1_SoC