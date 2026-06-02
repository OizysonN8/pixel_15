onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /square_drawer_ctrl_tb/dut/clk
add wave -noupdate /square_drawer_ctrl_tb/dut/reset
add wave -noupdate /square_drawer_ctrl_tb/dut/start
add wave -noupdate /square_drawer_ctrl_tb/dut/line_rdy
add wave -noupdate /square_drawer_ctrl_tb/dut/line_done
add wave -noupdate /square_drawer_ctrl_tb/dut/y0c_geq_y1c
add wave -noupdate /square_drawer_ctrl_tb/dut/copy_inputs
add wave -noupdate /square_drawer_ctrl_tb/dut/line_start
add wave -noupdate /square_drawer_ctrl_tb/dut/incr_y0
add wave -noupdate /square_drawer_ctrl_tb/dut/ready
add wave -noupdate /square_drawer_ctrl_tb/dut/done
add wave -noupdate /square_drawer_ctrl_tb/dut/ps
add wave -noupdate /square_drawer_ctrl_tb/dut/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {905 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 262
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
WaveRestoreZoom {339 ps} {1221 ps}
