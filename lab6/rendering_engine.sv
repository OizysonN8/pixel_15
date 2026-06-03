/*
 *
 */
module rendering_engine (
    input  logic        clk, reset,
    input  logic [1:0]  game_state,
    input  logic [5:0][4:0] tile_info,
    output logic [7:0]  R, G, B,
    output logic [10:0] x, y,
    output logic        pixel_write
);

    // start screen signals
    logic ss_start, ss_ready, ss_done, ss_write;
    logic [7:0]  ss_R, ss_G, ss_B;
    logic [11:0] ss_x, ss_y;
    logic [18:0] ss_addr;
    logic [23:0] ss_data_in;

    start_screen_rom u_start_screen_rom (
        .address (ss_addr),
        .clock   (clk),
        .q       (ss_data_in)
    );

    fill_screen u_fill_screen (
        .start_screen (ss_start),
        .reset        (reset),
        .clk          (clk),
        .data_in      (ss_data_in),
        .ready        (ss_ready),
        .done         (ss_done),
        .write        (ss_write),
        .R            (ss_R),   .G (ss_G),   .B (ss_B),
        .x            (ss_x),   .y (ss_y),
        .addr         (ss_addr)
    );

    assign ss_start = (game_state == 2'b00);

    always_comb begin
        R = 8'h00; G = 8'h00; B = 8'h00;
        x = 11'h0; y = 11'h0;
        pixel_write = 1'b0;

        case (game_state)
            2'b00: begin // start screen
                R = ss_R; G = ss_G; B = ss_B;
                x = 11'(ss_x); y = 11'(ss_y);
                pixel_write = ss_write;
            end
            // 2'b01: end screen — add later
            // 2'b10: gameplay  — add later
            default: ; // outputs already defaulted above
        endcase
    end

endmodule // rendering_engine