// Routes the external audio or the ROM tone into the audio codec, depending on end-user's choice with SW[9]. HIGH = tone and LOW = external input
// Inputs: Two 50 megahertz clocks (CLOCK_50 and CLOCK2_50), DE1_SoC Keys (KEY), DE1_SoC Switches (SW), and the audio clocks (AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK, and AUD_ADCDAT) 
// Outputs: FPGA I2C clock and audio clocks (FPGA_I2C_SCLK, AUD_XCK, AUD_DACDAT)
// Bidirectional signals: FPGA I2C Sdat dignal FPGA_I2C_SDAT
module part2 (CLOCK_50, CLOCK2_50, KEY, SW, FPGA_I2C_SCLK, FPGA_I2C_SDAT, AUD_XCK, 
		        AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK, AUD_ADCDAT, AUD_DACDAT);

	input CLOCK_50, CLOCK2_50;
	input [0:0] KEY;
	input [9:0] SW;
	// I2C Audio/Video config interface
	output FPGA_I2C_SCLK;
	inout FPGA_I2C_SDAT;
	// Audio CODEC
	output AUD_XCK;
	input AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK;
	input AUD_ADCDAT;
	output AUD_DACDAT;
	
	// Local wires.
	wire read_ready, write_ready, read, write;
	wire [23:0] readdata_left, readdata_right;
	wire [23:0] writedata_left, writedata_right;
	wire reset = ~KEY[0];

	/////////////////////////////////
	// Your code goes here 
	/////////////////////////////////
	
	wire [23:0] read_output;
	reg [17:0] address_counter;
	
	// Instantiate ROM 1 Port holding annoying.mif
	ROM1port rom (.address(address_counter), .clock(CLOCK_50), .q(read_output));

	// Cycle through all addresses of rom
	always @(posedge write_ready) begin
		if (address_counter > 47998)
			address_counter <= 18'b0;
		else
			address_counter = address_counter + 1'b1;
	end // always_ff
	
	// Switch between rom and input from piano noises
	assign writedata_left = SW[9]? read_output : readdata_left;
	assign writedata_right = SW[9]? read_output : readdata_right;
	
	// Determine when to read/write
	assign read = (read_ready && write_ready);
	assign write = (read_ready && write_ready);

/////////////////////////////////////////////////////////////////////////////////
// Audio CODEC interface. 
//
// The interface consists of the following wires:
// read_ready, write_ready - CODEC ready for read/write operation 
// readdata_left, readdata_right - left and right channel data from the CODEC
// read - send data from the CODEC (both channels)
// writedata_left, writedata_right - left and right channel data to the CODEC
// write - send data to the CODEC (both channels)
// AUD_* - should connect to top-level entity I/O of the same name.
//         These signals go directly to the Audio CODEC
// I2C_* - should connect to top-level entity I/O of the same name.
//         These signals go directly to the Audio/Video Config module
/////////////////////////////////////////////////////////////////////////////////
	clock_generator my_clock_gen(
		// inputs
		CLOCK2_50,
		reset,

		// outputs
		AUD_XCK
	);

	audio_and_video_config cfg(
		// Inputs
		CLOCK_50,
		reset,

		// Bidirectionals
		FPGA_I2C_SDAT,
		FPGA_I2C_SCLK
	);

	audio_codec codec(
		// Inputs
		CLOCK_50,
		reset,

		read,	write,
		writedata_left, writedata_right,

		AUD_ADCDAT,

		// Bidirectionals
		AUD_BCLK,
		AUD_ADCLRCK,
		AUD_DACLRCK,

		// Outputs
		read_ready, write_ready,
		readdata_left, readdata_right,
		AUD_DACDAT
	);

endmodule  // part2


