module DE1_SoCbeta (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW,
                CLOCK_50, VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
    output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
    output logic [9:0] LEDR;
    input logic [3:0] KEY;
    input logic [9:0] SW;

    input CLOCK_50;
    output [7:0] VGA_R, VGA_G, VGA_B;
    output VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS;

    logic reset;
    logic [9:0] x;
    logic [8:0] y;
    logic [7:0] r, g, b;

    // rendering engine outputs
    logic [7:0]  re_R, re_G, re_B;
    logic [10:0] re_x, re_y;
    logic        re_pixel_write;
	 logic [3:0] relative_pos;
	 
	 // board_renderer br (CLOCK_50, 3'b100, x, y, relative_pos);

    video_driver #(.WIDTH(640), .HEIGHT(480))
        v1 (.CLOCK_50, .reset, .x, .y, .r, .g, .b,
            .VGA_R, .VGA_G, .VGA_B, .VGA_BLANK_N,
            .VGA_CLK, .VGA_HS, .VGA_SYNC_N, .VGA_VS);
/*
    rendering_engine re (
        .clk        (CLOCK_50),
        .reset      (reset),
        .game_state (2'b00),    // hardcoded to start screen for now
        .tile_info  ('0),
        .R          (re_R),   .G (re_G),   .B (re_B),
        .x          (re_x),   .y (re_y),
        .pixel_write(re_pixel_write)
    );
*/
    // feed rendering engine output to video driver
    always_ff @(posedge CLOCK_50) begin
        r <= re_R;
        g <= re_G;
        b <= re_B;
    end

    assign HEX0 = '1; assign HEX1 = '1; assign HEX2 = '1;
    assign HEX3 = '1; assign HEX4 = '1; assign HEX5 = '1;
    assign reset = 0;

endmodule  // DE1_SoCbeta