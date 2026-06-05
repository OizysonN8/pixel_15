onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /board_renderer_tb/dut/clk
add wave -noupdate /board_renderer_tb/dut/reset
add wave -noupdate /board_renderer_tb/dut/num_rows
add wave -noupdate /board_renderer_tb/dut/tile_info
add wave -noupdate /board_renderer_tb/dut/write
add wave -noupdate /board_renderer_tb/dut/all_done
add wave -noupdate -radix unsigned /board_renderer_tb/dut/draw_x
add wave -noupdate -radix unsigned /board_renderer_tb/dut/draw_y
add wave -noupdate /board_renderer_tb/dut/ct/ps
add wave -noupdate /board_renderer_tb/dut/ct/ns
add wave -noupdate /board_renderer_tb/dut/ct/square_start
add wave -noupdate /board_renderer_tb/dut/sd/start
add wave -noupdate /board_renderer_tb/dut/sd/write
add wave -noupdate /board_renderer_tb/dut/sd/done
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/draw_x
add wave -noupdate /board_renderer_tb/dut/sd/line_done
add wave -noupdate /board_renderer_tb/dut/sd/y0c_geq_y1c
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/x0
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/y0
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/x1
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/y1
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/x0c
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/y0c
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/x1c
add wave -noupdate -radix unsigned /board_renderer_tb/dut/sd/y1c
add wave -noupdate /board_renderer_tb/dut/sd/ct/ps
add wave -noupdate /board_renderer_tb/dut/sd/ct/ns
add wave -noupdate -radix unsigned /board_renderer_tb/dut/dp/x0
add wave -noupdate -radix unsigned /board_renderer_tb/dut/dp/x1
add wave -noupdate -radix unsigned /board_renderer_tb/dut/dp/y0
add wave -noupdate -radix unsigned /board_renderer_tb/dut/dp/y1
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {4340 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 265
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
WaveRestoreZoom {4108 ps} {4902 ps}
