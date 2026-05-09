onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /task2_tb/dut/CLOCK_50
add wave -noupdate /task2_tb/dut/A
add wave -noupdate /task2_tb/dut/din
add wave -noupdate /task2_tb/dut/dout
add wave -noupdate /task2_tb/dut/HEX0
add wave -noupdate /task2_tb/dut/HEX1
add wave -noupdate /task2_tb/dut/SW
add wave -noupdate {/task2_tb/dut/LEDR[9]}
add wave -noupdate {/task2_tb/dut/LEDR[0]}
add wave -noupdate /task2_tb/dut/to_display_zero
add wave -noupdate /task2_tb/dut/to_display_one
add wave -noupdate /task2_tb/dut/reset
add wave -noupdate /task2_tb/dut/Start
add wave -noupdate /task2_tb/dut/A_at_addr
add wave -noupdate /task2_tb/dut/max_eq_min
add wave -noupdate /task2_tb/dut/A_lt_din
add wave -noupdate /task2_tb/dut/max_eq_n_sub_1
add wave -noupdate /task2_tb/dut/min_eq_n_pls_1
add wave -noupdate /task2_tb/dut/initialize
add wave -noupdate /task2_tb/dut/com_n
add wave -noupdate /task2_tb/dut/Found
add wave -noupdate /task2_tb/dut/Done
add wave -noupdate /task2_tb/dut/c/ps
add wave -noupdate /task2_tb/dut/c/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {45 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 197
configure wave -valuecolwidth 60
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
WaveRestoreZoom {0 ps} {996 ps}
