onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /board_renderer_tb/dut/num_rows
add wave -noupdate -radix unsigned /board_renderer_tb/dut/x
add wave -noupdate -radix unsigned /board_renderer_tb/dut/y
add wave -noupdate -radix unsigned /board_renderer_tb/relative_pos
add wave -noupdate /board_renderer_tb/dut/within_board
add wave -noupdate /board_renderer_tb/dut/on_tile
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {15359476 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 227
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
WaveRestoreZoom {0 ps} {862 ps}
