/* Module that fills the screen using a ROM module that holds encodings for each
 * pixel's desired colour.
 *
 * ROM format: {x[9:0], y[9:0], colour[3:0]} = 24 bits per entry.
 * Sentinel:   all 1s (24'hFFFFFF) marks end of ROM data.
 * White (background) output for all pixels not listed in the ROM.
 * scan_x/scan_y driven externally by video_driver via rendering_engine.
 * ROM entries must be in raster order (sorted by y, then x).
 *
 * ROM latency: address input is registered, so addr_next is fed to the ROM
 * one cycle ahead so that data_in is valid for the current comparison.
 *
 * Palette:
 *   4'b0000 = WHITE   (ffffff) -- not stored, used as fill default
 *   4'b0001 = RED     (ed1c24)
 *   4'b0010 = ORANGE  (ff7e00)
 *   4'b0011 = YELLOW  (fff200)
 *   4'b0100 = GREEN   (a8d61d)
 *   4'b0101 = BLUE    (00b7ef)
 *   4'b0110 = PURPLE  (6f3198)
 *   4'b0111 = BLACK   (000000)
 */
module fill_screen (
    input  logic        start_screen, reset, clk,
    input  logic [23:0] data_in,    // {x[9:0], y[9:0], colour[3:0]} from ROM
    input  logic [9:0]  scan_x,     // scan position from video_driver
    input  logic [9:0]  scan_y,     // scan position from video_driver
    output logic        ready, done,
    output logic [7:0]  R, G, B,
    output logic [13:0] addr_next   // pre-fetched address to ROM (registered input)
);

    logic [13:0] addr;              // current ROM pointer (internal)
    logic        sentinel, pixel_match;
    logic        incr_addr, load;

    // palette decode
    logic [9:0]  rom_x;
    logic [9:0]  rom_y;
    logic [3:0]  rom_colour;
    logic [23:0] palette_rgb;

    assign rom_x      = data_in[23:14];
    assign rom_y      = data_in[13:4];
    assign rom_colour = data_in[3:0];

    assign sentinel    = &data_in;
    assign pixel_match = (scan_x == rom_x) && (scan_y == rom_y) && !sentinel;

    always_comb
        case (rom_colour)
            4'b0001: palette_rgb = 24'hED1C24; // RED
            4'b0010: palette_rgb = 24'hFF7E00; // ORANGE
            4'b0011: palette_rgb = 24'hFFF200; // YELLOW
            4'b0100: palette_rgb = 24'hA8D61D; // GREEN
            4'b0101: palette_rgb = 24'h00B7EF; // BLUE
            4'b0110: palette_rgb = 24'h6F3198; // PURPLE
            4'b0111: palette_rgb = 24'h000000; // BLACK
            default: palette_rgb = 24'hFFFFFF; // WHITE (miss)
        endcase


    // controller

    enum logic [1:0] {S_Idle, S_Active, S_Done} ps, ns;

    always_ff @(posedge clk) begin
        if (reset) ps <= S_Idle;
        else       ps <= ns;
    end

    always_comb
        case (ps)
            S_Idle:   ns = start_screen ? S_Active : S_Idle;
            S_Active: ns = sentinel     ? S_Done   : S_Active;
            S_Done:   ns = start_screen ? S_Done   : S_Idle;
            default:  ns = S_Idle;
        endcase

    assign ready     = (ps == S_Idle);
    assign done      = (ps == S_Done);
    assign incr_addr = (ps == S_Active) && pixel_match;
    assign load      = (ps == S_Idle)   && start_screen;

    // combinational RGB — responds to scan_x/scan_y within the same cycle
    assign R = (ps == S_Active && pixel_match) ? palette_rgb[23:16] : 8'hFF;
    assign G = (ps == S_Active && pixel_match) ? palette_rgb[15:8]  : 8'hFF;
    assign B = (ps == S_Active && pixel_match) ? palette_rgb[7:0]   : 8'hFF;


    // datapath

    always_ff @(posedge clk) begin
        if (load)           addr <= 14'b0;
        else if (incr_addr) addr <= addr + 14'b1;
    end

    // pre-fetch: feed ROM the next address one cycle early so data_in is
    // valid by the time pixel_match needs it
    assign addr_next = incr_addr ? addr + 14'b1 : addr;

endmodule // fill_screen