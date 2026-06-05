// square drawer controller datapath.
module square_drawer_datapath (clk, copy_inputs, incr_y0, x0, x1, y0, y1, y0c_geq_y1c, x0c, x1c, y0c, y1c);

	// port definitions
	input logic clk, copy_inputs, incr_y0;
	input logic [10:0] x0, x1, y0, y1; // data in
	output logic y0c_geq_y1c;
	output logic [10:0] x0c, x1c, y0c, y1c; // copies of data in
	
	assign y0c_geq_y1c = y0c >= y1c;
	
	// datapath RTL logic
	always_ff @(posedge clk) begin
		if (copy_inputs) begin
			x0c = x0;
			x1c = x1;
			y0c = y0;
			y1c = y1;
		end
		if (incr_y0) begin
			y0c = y0c + 1'b1;
	   end
	end  // always_ff
	
endmodule  // square_drawer_datapath