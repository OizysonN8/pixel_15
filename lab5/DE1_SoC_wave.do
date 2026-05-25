onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /DE1_SoC_tb/dut/CLOCK_50
add wave -noupdate {/DE1_SoC_tb/dut/LEDR[9]}
add wave -noupdate {/DE1_SoC_tb/dut/LEDR[0]}
add wave -noupdate {/DE1_SoC_tb/dut/KEY[1]}
add wave -noupdate -radix decimal /DE1_SoC_tb/dut/x0
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/y0
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/x1
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/y1
add wave -noupdate /DE1_SoC_tb/dut/star/reset
add wave -noupdate /DE1_SoC_tb/dut/star/ready
add wave -noupdate /DE1_SoC_tb/dut/star/start
add wave -noupdate /DE1_SoC_tb/dut/star/ps
add wave -noupdate /DE1_SoC_tb/dut/star/ns
add wave -noupdate /DE1_SoC_tb/dut/lines/ctrler/ps
add wave -noupdate /DE1_SoC_tb/dut/lines/ctrler/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {44369 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 218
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
WaveRestoreZoom {29957 ps} {33725 ps}
