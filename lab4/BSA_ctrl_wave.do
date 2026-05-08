onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /BSA_ctrl_tb/dut/clk
add wave -noupdate /BSA_ctrl_tb/dut/reset
add wave -noupdate /BSA_ctrl_tb/dut/Start
add wave -noupdate /BSA_ctrl_tb/dut/init_max
add wave -noupdate /BSA_ctrl_tb/dut/init_min
add wave -noupdate /BSA_ctrl_tb/dut/com_n
add wave -noupdate /BSA_ctrl_tb/dut/A_at_addr
add wave -noupdate /BSA_ctrl_tb/dut/max_eq_min
add wave -noupdate /BSA_ctrl_tb/dut/A_l_dout
add wave -noupdate /BSA_ctrl_tb/dut/max_eq_n_pls_1
add wave -noupdate /BSA_ctrl_tb/dut/min_eq_n_sub_1
add wave -noupdate /BSA_ctrl_tb/dut/Found
add wave -noupdate /BSA_ctrl_tb/dut/Done
add wave -noupdate /BSA_ctrl_tb/dut/ps
add wave -noupdate /BSA_ctrl_tb/dut/ns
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
