onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /board_renderer_datapath_tb/dut/clk
add wave -noupdate /board_renderer_datapath_tb/dut/clear_screen
add wave -noupdate /board_renderer_datapath_tb/dut/draw_back
add wave -noupdate /board_renderer_datapath_tb/dut/draw_fsquare
add wave -noupdate /board_renderer_datapath_tb/dut/draw_sel
add wave -noupdate /board_renderer_datapath_tb/dut/draw_sel_square
add wave -noupdate /board_renderer_datapath_tb/dut/incr_i
add wave -noupdate -radix decimal /board_renderer_datapath_tb/dut/num_rows
add wave -noupdate /board_renderer_datapath_tb/dut/tile_info
add wave -noupdate -radix unsigned /board_renderer_datapath_tb/dut/x0
add wave -noupdate -radix unsigned /board_renderer_datapath_tb/dut/x1
add wave -noupdate -radix unsigned /board_renderer_datapath_tb/dut/y0
add wave -noupdate -radix unsigned /board_renderer_datapath_tb/dut/y1
add wave -noupdate /board_renderer_datapath_tb/dut/isSel
add wave -noupdate /board_renderer_datapath_tb/dut/wasSel
add wave -noupdate /board_renderer_datapath_tb/dut/finished
add wave -noupdate -radix decimal /board_renderer_datapath_tb/dut/i
add wave -noupdate -radix unsigned /board_renderer_datapath_tb/dut/s
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1504 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 286
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {851 ps} {1587 ps}
