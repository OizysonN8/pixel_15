onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /board_renderer_ctrl_tb/dut/clk
add wave -noupdate /board_renderer_ctrl_tb/dut/reset
add wave -noupdate /board_renderer_ctrl_tb/dut/square_ready
add wave -noupdate /board_renderer_ctrl_tb/dut/square_done
add wave -noupdate /board_renderer_ctrl_tb/dut/write
add wave -noupdate /board_renderer_ctrl_tb/dut/isSel
add wave -noupdate /board_renderer_ctrl_tb/dut/finished
add wave -noupdate /board_renderer_ctrl_tb/dut/square_start
add wave -noupdate /board_renderer_ctrl_tb/dut/clear_screen
add wave -noupdate /board_renderer_ctrl_tb/dut/draw_back
add wave -noupdate /board_renderer_ctrl_tb/dut/draw_fsquare
add wave -noupdate /board_renderer_ctrl_tb/dut/draw_sel
add wave -noupdate /board_renderer_ctrl_tb/dut/draw_sel_square
add wave -noupdate /board_renderer_ctrl_tb/dut/incr_i
add wave -noupdate /board_renderer_ctrl_tb/dut/wasSel
add wave -noupdate /board_renderer_ctrl_tb/dut/all_done
add wave -noupdate /board_renderer_ctrl_tb/dut/ps
add wave -noupdate /board_renderer_ctrl_tb/dut/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {178 ps} 0}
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
WaveRestoreZoom {512 ps} {1289 ps}
