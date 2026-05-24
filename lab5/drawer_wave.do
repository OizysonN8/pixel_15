onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /drawer_tb/dut/clk
add wave -noupdate /drawer_tb/dut/reset
add wave -noupdate /drawer_tb/dut/done
add wave -noupdate /drawer_tb/dut/ready
add wave -noupdate /drawer_tb/dut/start
add wave -noupdate /drawer_tb/dut/draw
add wave -noupdate -radix unsigned /drawer_tb/dut/x0
add wave -noupdate -radix unsigned /drawer_tb/dut/y0
add wave -noupdate -radix unsigned /drawer_tb/dut/x1
add wave -noupdate -radix unsigned /drawer_tb/dut/y1
add wave -noupdate /drawer_tb/dut/ps
add wave -noupdate /drawer_tb/dut/ns
add wave -noupdate /drawer_tb/dut/draw_star
add wave -noupdate -radix unsigned /drawer_tb/dut/changer
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {144 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 100
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {2 ns}
