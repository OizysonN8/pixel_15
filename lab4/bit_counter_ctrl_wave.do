onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /bit_counter_ctrl_tb/dut/clk
add wave -noupdate /bit_counter_ctrl_tb/dut/reset
add wave -noupdate /bit_counter_ctrl_tb/dut/A_is_0
add wave -noupdate /bit_counter_ctrl_tb/dut/s
add wave -noupdate /bit_counter_ctrl_tb/dut/result_e0
add wave -noupdate /bit_counter_ctrl_tb/dut/load_A
add wave -noupdate /bit_counter_ctrl_tb/dut/shift_A
add wave -noupdate /bit_counter_ctrl_tb/dut/done
add wave -noupdate /bit_counter_ctrl_tb/dut/ps
add wave -noupdate /bit_counter_ctrl_tb/dut/ns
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
configure wave -gridperiod 100
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {1 ns}
