onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /ram16x4rw_tb/dut/clk
add wave -noupdate /ram16x4rw_tb/dut/wren
add wave -noupdate /ram16x4rw_tb/dut/raddr
add wave -noupdate /ram16x4rw_tb/dut/waddr
add wave -noupdate /ram16x4rw_tb/dut/win
add wave -noupdate /ram16x4rw_tb/dut/rout
add wave -noupdate /ram16x4rw_tb/dut/wout
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ps} {1 ns}
