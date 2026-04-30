/* A 24-bit adder with a cary out signal
 *
 */
module twentyfourAdder (
    input  logic [23:0] a, b,
    output logic [23:0] out,
    output logic        cy
);

    logic [24:0] inter_c;
    assign inter_c[0] = 1'b0; // intermediate carry signals
    assign cy = inter_c[24];

	 // generates twenty four 1-bit adders
    genvar i; // generate variable
    generate
        for (i = 0; i < 24; i++) begin : eachDigit
            oneBitAdd digit (
                .a(a[i]), .b(b[i]),
                .ci(inter_c[i]),
                .s(out[i]),
                .co(inter_c[i+1])
            );
        end // end generating for loop
    endgenerate // end generate

endmodule