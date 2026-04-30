module oneBitAdd_tb ();
	logic a, b, ci, s, co;

	oneBitAdd dut (.a, .b, .ci, .s, .co);
	
	logic [2:0] values;
	assign a = values[0];
	assign b = values[1];
	assign ci = values[2];

	initial begin
		for (int i = 0; i < 8; i++) begin
			values[2:0] = i; #50;
		end
		 $stop;  // pause the simulation
   end
endmodule    // oneBitAdd_tb