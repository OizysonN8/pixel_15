onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /DE1_SoC_tb/dut/CLOCK_50
add wave -noupdate /DE1_SoC_tb/dut/CLOCK_25
add wave -noupdate /DE1_SoC_tb/dut/KEY
add wave -noupdate /DE1_SoC_tb/dut/reset
add wave -noupdate /DE1_SoC_tb/dut/start
add wave -noupdate /DE1_SoC_tb/dut/switch_sel
add wave -noupdate /DE1_SoC_tb/dut/select
add wave -noupdate /DE1_SoC_tb/dut/state/ct/ps
add wave -noupdate /DE1_SoC_tb/dut/state/ct/ns
add wave -noupdate /DE1_SoC_tb/dut/state/tile_num_in
add wave -noupdate /DE1_SoC_tb/dut/state/addr
add wave -noupdate /DE1_SoC_tb/dut/state/ct/curr_gt_prev_by_1
add wave -noupdate /DE1_SoC_tb/dut/state/ct/addr_eq_15
add wave -noupdate /DE1_SoC_tb/dut/state/ct/curr_eq_15
add wave -noupdate /DE1_SoC_tb/dut/pos_to_num/waddr
add wave -noupdate /DE1_SoC_tb/dut/pos_to_num/wout
add wave -noupdate /DE1_SoC_tb/dut/state/ct/randomize
add wave -noupdate /DE1_SoC_tb/dut/state/dp/init_addr_rand
add wave -noupdate /DE1_SoC_tb/dut/state/dp/incr_addr
add wave -noupdate /DE1_SoC_tb/dut/state/dp/lfsr_in
add wave -noupdate /DE1_SoC_tb/dut/state/dp/tile_num_out
add wave -noupdate /DE1_SoC_tb/dut/state/dp/addr_eq_15
add wave -noupdate /DE1_SoC_tb/dut/state/dp/wren
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {481 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 273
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
WaveRestoreZoom {0 ps} {847 ps}
