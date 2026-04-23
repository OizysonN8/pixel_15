onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /DE1_SoC_tb/dut/CLOCK_50
add wave -noupdate -expand -group {input data} {/DE1_SoC_tb/dut/SW[3]}
add wave -noupdate -expand -group {input data} {/DE1_SoC_tb/dut/SW[2]}
add wave -noupdate -expand -group {input data} {/DE1_SoC_tb/dut/SW[1]}
add wave -noupdate -expand -group {input address} {/DE1_SoC_tb/dut/SW[8]}
add wave -noupdate -expand -group {input address} {/DE1_SoC_tb/dut/SW[7]}
add wave -noupdate -expand -group {input address} {/DE1_SoC_tb/dut/SW[6]}
add wave -noupdate -expand -group {input address} {/DE1_SoC_tb/dut/SW[5]}
add wave -noupdate -expand -group {input address} {/DE1_SoC_tb/dut/SW[4]}
add wave -noupdate {/DE1_SoC_tb/dut/SW[9]}
add wave -noupdate {/DE1_SoC_tb/dut/KEY[3]}
add wave -noupdate {/DE1_SoC_tb/dut/KEY[0]}
add wave -noupdate {/DE1_SoC_tb/dut/SW[0]}
add wave -noupdate -expand -group {memory address} /DE1_SoC_tb/dut/HEX5
add wave -noupdate -expand -group {memory address} /DE1_SoC_tb/dut/HEX4
add wave -noupdate -expand -group {read address (q only)} /DE1_SoC_tb/dut/HEX3
add wave -noupdate -expand -group {read address (q only)} /DE1_SoC_tb/dut/HEX2
add wave -noupdate /DE1_SoC_tb/dut/HEX1
add wave -noupdate /DE1_SoC_tb/dut/HEX0
add wave -noupdate /DE1_SoC_tb/dut/count
add wave -noupdate /DE1_SoC_tb/dut/dout
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 197
configure wave -valuecolwidth 57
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
WaveRestoreZoom {10827 ps} {12365 ps}
