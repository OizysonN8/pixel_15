// Test bench for top-level module that defines the I/Os for the DE-1 SoC board.
`timescale 1 ps / 1 ps
module DE1_SoC_tb ();

  // Outputs
  logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
  logic [9:0]  LEDR;
  // Inputs
  logic [3:0]  KEY;
  logic [9:0]  SW;
  logic [35:0] GPIO_1;
  logic CLOCK_50;

  // DE1_SoC module instantiation
  DE1_SoC dut(.*);

  // Set up the CLOCK_50
  parameter CLOCK_50_PERIOD=100;
  initial begin
    CLOCK_50 <= 0;
    forever #(CLOCK_50_PERIOD/2) CLOCK_50 <= ~CLOCK_50;
  end
	
// do twice
// let counter iterate through everything
// wren = SW[0]
// input data = SW[3:1]
// address = SW[8:4]
// switch = SW[9]


// memory address = HEX[5:4] becomes write address in quartus module
// read address = HEX[3:2] Quartus module only
// input data = HEX1
// output data = HEX0
  initial begin
		
		// initialize visited to all 0's
		// key = 0 when pressed, 1 otherwise
		KEY <= 4'b0111; KEY[2:0] <= 0; SW <= '0; 			  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		KEY[3] <= 1;								              @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		// sysvlog module
		// Write to first, middle, and last address
											SW[0] <= 1'b1;			  @(posedge CLOCK_50);
											SW[8:4] <= 5'b00000;	  @(posedge CLOCK_50);
											SW[3:1] <= 3'b111; 	  @(posedge CLOCK_50);
		KEY[0] <= 0;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);  // still display written value
		KEY[0] <= 1;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		// read middle address														  
											SW[0] <= 1'b0;			  @(posedge CLOCK_50);							  
											SW[8:4] <= 5'b01111;	  @(posedge CLOCK_50);
		KEY[0] <= 0;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		KEY[0] <= 1;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		// write to middle address																  
											SW[3:1] <= 3'b110; 	  @(posedge CLOCK_50);							  
											SW[0] <= 1'b1;			  @(posedge CLOCK_50);
		KEY[0] <= 0;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		KEY[0] <= 1;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  
		// read last address																  
											SW[0] <= 1'b0;			  @(posedge CLOCK_50);							  
											SW[8:4] <= 5'b11111;	  @(posedge CLOCK_50);
		KEY[0] <= 0;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		KEY[0] <= 1;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		// write last address																  
											SW[3:1] <= 3'b101; 	  @(posedge CLOCK_50);							  
											SW[0] <= 1'b1;			  @(posedge CLOCK_50);
		KEY[0] <= 0;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		KEY[0] <= 1;												  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		// library module
		// verify .mif values are in memory
		KEY[3] <= 0;					SW[9] <= 1'b1; 	     @(posedge CLOCK_50);
		KEY[3] <= 1;								              @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
																		  @(posedge CLOCK_50);
		for (int i = 0; i < 32; i++) begin
																		    @(posedge CLOCK_50);
																			 @(posedge CLOCK_50);
		end
		// same thing: write to first, middle, and last address
		KEY[3] <= 0;										 	     @(posedge CLOCK_50);
		KEY[3] <= 1;								              @(posedge CLOCK_50);
											SW[8:0] <= 9'b000000001;@(posedge CLOCK_50);  // SW[8:4] <= 5'b00000, SW[3:1] <= 3'b000, SW[0] <= 1'b1;
																			@(posedge CLOCK_50);
																			@(posedge CLOCK_50);
											SW[8:0] <= 9'b011111111;@(posedge CLOCK_50);  // SW[8:4] <= 5'b01111, SW[3:1] <= 3'b111, SW[0] <= 1'b1;
																			@(posedge CLOCK_50);
																			@(posedge CLOCK_50);
											SW[8:0] <= 9'b111111111;@(posedge CLOCK_50);  // SW[8:4] <= 5'b11111, SW[3:1] <= 3'b111, SW[0] <= 1'b1;
											SW[0] <= 1'b0; 			@(posedge CLOCK_50);
																			@(posedge CLOCK_50);
		for (int i = 0; i < 29; i++) begin
																		    @(posedge CLOCK_50);
																			 @(posedge CLOCK_50);
		end								
		 $stop;
  end

endmodule // DE1_SoC_tb
	
	 
	 