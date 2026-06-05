onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /square_drawer_tb/dut/clk
add wave -noupdate /square_drawer_tb/dut/reset
add wave -noupdate /square_drawer_tb/dut/start
add wave -noupdate -radix decimal /square_drawer_tb/dut/x0
add wave -noupdate -radix decimal /square_drawer_tb/dut/y0
add wave -noupdate -radix decimal /square_drawer_tb/dut/x1
add wave -noupdate -radix decimal /square_drawer_tb/dut/y1
add wave -noupdate /square_drawer_tb/dut/ready
add wave -noupdate /square_drawer_tb/dut/write
add wave -noupdate /square_drawer_tb/dut/done
add wave -noupdate -radix decimal /square_drawer_tb/dut/draw_x
add wave -noupdate -radix decimal /square_drawer_tb/dut/draw_y
add wave -noupdate -radix decimal /square_drawer_tb/dut/x0c
add wave -noupdate -radix unsigned /square_drawer_tb/dut/y0c
add wave -noupdate -radix decimal /square_drawer_tb/dut/x1c
add wave -noupdate -radix decimal /square_drawer_tb/dut/y1c
add wave -noupdate /square_drawer_tb/dut/line_rdy
add wave -noupdate /square_drawer_tb/dut/line_done
add wave -noupdate /square_drawer_tb/dut/line_start
add wave -noupdate /square_drawer_tb/dut/incr_y0
add wave -noupdate /square_drawer_tb/dut/ct/ps
add wave -noupdate /square_drawer_tb/dut/ct/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {150 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 233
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
WaveRestoreZoom {0 ps} {852 ps}
