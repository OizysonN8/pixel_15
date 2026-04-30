onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /FIR_tb/dut/clk
add wave -noupdate /FIR_tb/WIDTH
add wave -noupdate /FIR_tb/N
add wave -noupdate /FIR_tb/NUM_TRIALS
add wave -noupdate /FIR_tb/sample
add wave -noupdate /FIR_tb/reset
add wave -noupdate /FIR_tb/in
add wave -noupdate /FIR_tb/out
add wave -noupdate /FIR_tb/dut/data_in
add wave -noupdate /FIR_tb/dut/data_out
add wave -noupdate /FIR_tb/dut/inter_one
add wave -noupdate /FIR_tb/dut/inter_two
add wave -noupdate /FIR_tb/dut/full
add wave -noupdate /FIR_tb/dut/rd
add wave -noupdate /FIR_tb/dut/wr
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {54 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 204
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
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {1160 ps}
