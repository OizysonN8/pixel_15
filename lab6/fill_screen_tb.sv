`timescale 1 ps / 1 ps
module fill_screen_tb ();

    // DUT ports — updated to match new fill_screen interface
    logic        start_screen, reset, clk;
    logic [23:0] data_in;
    logic        ready, done;           // removed: write (no longer a port)
    logic [7:0]  R, G, B;
    logic [9:0]  scan_x, scan_y;        // CHANGED: scan inputs instead of x/y outputs
    logic [18:0] addr_next;             // CHANGED: renamed from addr, pre-fetched

    fill_screen dut (.*);

    // 50MHz clock
    parameter T = 20;
    initial begin
        clk <= 0;
        forever #(T/2) clk <= ~clk;
    end

    localparam [23:0] WHITE    = 24'hFFFFFF;
    localparam [23:0] RED      = 24'hED1C24;
    localparam [23:0] BLUE     = 24'h00B7EF;
    localparam [23:0] BLACK    = 24'h000000;
    localparam [23:0] SENTINEL = 24'hFFFFFF;

    function automatic [23:0] make_entry(input [9:0] ex, input [9:0] ey, input [3:0] col);
        return {ex, ey, col};
    endfunction

    // Small ROM — entries must be in raster order (sorted by y then x)
    // Entry 0: (0,   0)   RED
    // Entry 1: (5,   3)   BLUE
    // Entry 2: (639, 479) BLACK
    // Entry 3: SENTINEL
    logic [23:0] rom [0:3];
    initial begin
        rom[0] = make_entry(10'd0,   10'd0,   4'b0001);
        rom[1] = make_entry(10'd5,   10'd3,   4'b0101);
        rom[2] = make_entry(10'd639, 10'd479, 4'b0111);
        rom[3] = SENTINEL;
    end

    // CHANGED: ROM model now indexed by addr_next (pre-fetched address)
    always_comb data_in = rom[addr_next < 4 ? addr_next : 3];

    task tick; @(posedge clk); #(T/4); endtask
    task reset_dut;
        reset = 1; start_screen = 0;
        scan_x = 0; scan_y = 0;
        tick; tick;
        reset = 0;
    endtask

    // CHANGED: helper task to advance scan position raster-order
    task advance_scan;
        if (scan_x == 10'd639) begin
            scan_x <= 10'd0;
            scan_y <= scan_y + 10'd1;
        end else begin
            scan_x <= scan_x + 10'd1;
        end
    endtask

    logic pixel0_correct, pixel_5_3_correct, pixel_last_correct;

    initial begin
        {start_screen, reset} = '0;
        {scan_x, scan_y} = '0;
        {pixel0_correct, pixel_5_3_correct, pixel_last_correct} = '0;

        // ----------------------------------------------------------------
        // Test 1: reset behaviour
        // ----------------------------------------------------------------
        reset_dut();
        assert(ready) else $error("Should be ready after reset");
        assert(!done) else $error("Should not be done after reset");

        // ----------------------------------------------------------------
        // Test 2: stays idle without start_screen
        // ----------------------------------------------------------------
        repeat (5) tick;
        assert(ready) else $error("Should stay idle without start_screen");

        // ----------------------------------------------------------------
        // Test 3: starts on start_screen assertion
        // ----------------------------------------------------------------
        start_screen = 1; tick;
        assert(!ready) else $error("Should leave idle once started");

        // ----------------------------------------------------------------
        // Test 4: sweep all 307200 scan positions, check colours
        // CHANGED: testbench now drives scan_x/scan_y and checks R/G/B
        // combinationally rather than watching write pulses
        // ----------------------------------------------------------------
        scan_x = 0; scan_y = 0;
        fork
            begin : watchdog
                repeat (640*480 + 1000) @(posedge clk);
                $error("Watchdog: fill_screen did not complete in time");
                disable run_loop;
            end
            begin : run_loop
                repeat (640*480) begin
                    @(posedge clk); #(T/4);

                    // Check colour at current scan position
                    if (scan_x == 10'd0 && scan_y == 10'd0) begin
                        pixel0_correct = ({R,G,B} == RED);
                        assert({R,G,B} == RED)
                            else $error("Pixel (0,0): expected RED, got %h", {R,G,B});
                    end else if (scan_x == 10'd5 && scan_y == 10'd3) begin
                        pixel_5_3_correct = ({R,G,B} == BLUE);
                        assert({R,G,B} == BLUE)
                            else $error("Pixel (5,3): expected BLUE, got %h", {R,G,B});
                    end else if (scan_x == 10'd639 && scan_y == 10'd479) begin
                        pixel_last_correct = ({R,G,B} == BLACK);
                        assert({R,G,B} == BLACK)
                            else $error("Pixel (639,479): expected BLACK, got %h", {R,G,B});
                    end else begin
                        assert({R,G,B} == WHITE)
                            else $error("Pixel (%0d,%0d): expected WHITE, got %h",
                                        scan_x, scan_y, {R,G,B});
                    end

                    advance_scan();
                end
                disable watchdog;
            end
        join

        assert(pixel0_correct)     else $error("Never saw correct RED at (0,0)");
        assert(pixel_5_3_correct)  else $error("Never saw correct BLUE at (5,3)");
        assert(pixel_last_correct) else $error("Never saw correct BLACK at (639,479)");

        // ----------------------------------------------------------------
        // Test 5: done asserts after sentinel reached
        // ----------------------------------------------------------------
        tick;
        assert(done) else $error("Should be done after full scan");

        // ----------------------------------------------------------------
        // Test 6: holds done while start_screen high
        // ----------------------------------------------------------------
        repeat (5) tick;
        assert(done) else $error("Should stay in done while start_screen high");

        // ----------------------------------------------------------------
        // Test 7: returns to idle when start_screen deasserted
        // ----------------------------------------------------------------
        start_screen = 0; tick;
        assert(ready) else $error("Should return to idle after start_screen low");
        assert(!done) else $error("Should not be done after returning to idle");

        // ----------------------------------------------------------------
        // Test 8: can restart cleanly
        // ----------------------------------------------------------------
        scan_x = 0; scan_y = 0;
        start_screen = 1; tick;
        assert(!ready) else $error("Should be active again on restart");

        repeat (5) tick;
        $display("All tests passed.");
        $stop();
    end

endmodule 