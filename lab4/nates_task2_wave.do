onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /task2_tb/HEX0
add wave -noupdate /task2_tb/HEX1
add wave -noupdate /task2_tb/KEY
add wave -noupdate /task2_tb/SW
add wave -noupdate /task2_tb/dut/c/ps
add wave -noupdate /task2_tb/dut/c/ns
add wave -noupdate /task2_tb/dut/dp/low
add wave -noupdate /task2_tb/dut/dp/mid
add wave -noupdate /task2_tb/dut/dp/high
add wave -noupdate /task2_tb/dut/c/Start
add wave -noupdate /task2_tb/dut/dp/max_eq_min
add wave -noupdate /task2_tb/dut/dp/A_lt_din
add wave -noupdate /task2_tb/dut/dp/A_at_addr
add wave -noupdate /task2_tb/dut/dp/com_n
add wave -noupdate /task2_tb/dut/dp/max_eq_n_sub_1
add wave -noupdate /task2_tb/dut/dp/min_eq_n_pls_1
add wave -noupdate /task2_tb/dut/dp/A_inter
add wave -noupdate /task2_tb/dut/dp/din
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {870 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 229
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
WaveRestoreZoom {693 ps} {1452 ps}
