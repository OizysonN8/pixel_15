onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /rendering_engine_tb/reset
add wave -noupdate /rendering_engine_tb/game_state
add wave -noupdate /rendering_engine_tb/addr_sel
add wave -noupdate -radix decimal /rendering_engine_tb/scan_x
add wave -noupdate -radix decimal /rendering_engine_tb/scan_y
add wave -noupdate /rendering_engine_tb/R
add wave -noupdate /rendering_engine_tb/G
add wave -noupdate /rendering_engine_tb/B
add wave -noupdate /rendering_engine_tb/dut/board_r
add wave -noupdate /rendering_engine_tb/dut/board_g
add wave -noupdate /rendering_engine_tb/dut/board_b
add wave -noupdate /rendering_engine_tb/dut/inter_r
add wave -noupdate /rendering_engine_tb/dut/inter_g
add wave -noupdate /rendering_engine_tb/dut/inter_b
add wave -noupdate /rendering_engine_tb/dut/colours
add wave -noupdate /rendering_engine_tb/dut/colour_num
add wave -noupdate /rendering_engine_tb/dut/ss_colour_num
add wave -noupdate /rendering_engine_tb/dut/es_colour_num
add wave -noupdate /rendering_engine_tb/dut/scr_addr
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {30614251 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 245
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
WaveRestoreZoom {30605886 ps} {30723064 ps}
