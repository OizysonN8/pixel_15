module rendering_engine (
    input  logic        clk, reset,
    input  logic [1:0]  game_state,
    input  logic [5:0][4:0] tile_info,
    input  logic [9:0]  scan_x,
    input  logic [9:0]  scan_y,
    output logic [7:0]  R, G, B
);

    logic ss_start;
    logic [7:0]  ss_R, ss_G, ss_B;
    logic [13:0] ss_addr_next;
    logic [23:0] ss_data_in;

    start_screen_rom ss_rom (
        .address (ss_addr_next),
        .clock   (clk),
        .q       (ss_data_in)
    );

    fill_screen fill_scrn (
        .start_screen (ss_start),
        .reset        (reset),
        .clk          (clk),
        .data_in      (ss_data_in),
        .scan_x       (scan_x),
        .scan_y       (scan_y),
        .R            (ss_R),   .G (ss_G),   .B (ss_B),
        .addr_next    (ss_addr_next)
    );

    assign ss_start = (game_state == 2'b00);

    always_comb begin
        R = 8'hFF; G = 8'hFF; B = 8'hFF; // default white

        case (game_state)
            2'b00: begin // start screen
                R = ss_R; G = ss_G; B = ss_B;
            end
            // 2'b01: end screen — add later
            // 2'b10: gameplay  — add later
            default: ;
        endcase
    end

endmodule // rendering_engine