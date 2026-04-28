module oneBitAdd_tb ();
	logic a, b, ci, s, co;

	oneBitAdd dut (.a, .b, .ci, .s, .co);
	
	logic [2:0] bleh;
	assign a = bleh[0];
	assign b = bleh[1];
	assign ci = bleh[2];
	// assign sub = bleh[3];
	
	initial begin
		for (int i = 0; i < 8; i++) begin
			bleh[2:0] = i; #50;
		end
		 $stop;  // pause the simulation
   end
endmodule    // oneBitAdd_tb