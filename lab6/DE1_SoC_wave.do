onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /DE1_SoC_tb/dut/CLOCK_50
add wave -noupdate /DE1_SoC_tb/dut/CLOCK_25
add wave -noupdate /DE1_SoC_tb/dut/KEY
add wave -noupdate /DE1_SoC_tb/dut/SW
add wave -noupdate /DE1_SoC_tb/dut/state/ct/randomize
add wave -noupdate /DE1_SoC_tb/dut/state/dp/init_addr_rand
add wave -noupdate /DE1_SoC_tb/dut/state/dp/incr_addr
add wave -noupdate /DE1_SoC_tb/dut/state/dp/lfsr_in
add wave -noupdate /DE1_SoC_tb/dut/state/dp/tile_num_out
add wave -noupdate /DE1_SoC_tb/dut/state/dp/addr_eq_15
add wave -noupdate /DE1_SoC_tb/dut/state/dp/wren
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/random_four/out
add wave -noupdate /DE1_SoC_tb/dut/state/ct/ps
add wave -noupdate /DE1_SoC_tb/dut/state/ct/ns
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/state/dp/addr_temp
add wave -noupdate /DE1_SoC_tb/dut/state/dp/valid
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/state/dp/addr_sel
add wave -noupdate /DE1_SoC_tb/dut/re/addr_sel
add wave -noupdate /DE1_SoC_tb/dut/state/dp/option_num
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/top_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/top_not_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/load_top
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/r_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/r_not_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/load_r
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/bot_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/bot_not_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/load_bot
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/l_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/l_not_valid
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/load_l
add wave -noupdate -expand -group {Validity Control Signals} /DE1_SoC_tb/dut/state/dp/set_sel_top
add wave -noupdate /DE1_SoC_tb/dut/pos_to_num/wren
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/pos_to_num/waddr
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/pos_to_num/wout
add wave -noupdate -radix unsigned /DE1_SoC_tb/dut/pos_to_num/win
add wave -noupdate -radix unsigned -childformat {{{/DE1_SoC_tb/dut/pos_to_num/memory_array[15]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[14]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[13]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[12]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[11]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[10]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[9]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[8]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[7]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[6]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[5]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[4]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[3]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[2]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[1]} -radix unsigned} {{/DE1_SoC_tb/dut/pos_to_num/memory_array[0]} -radix unsigned}} -expand -subitemconfig {{/DE1_SoC_tb/dut/pos_to_num/memory_array[15]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[14]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[13]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[12]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[11]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[10]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[9]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[8]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[7]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[6]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[5]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[4]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[3]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[2]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[1]} {-height 15 -radix unsigned} {/DE1_SoC_tb/dut/pos_to_num/memory_array[0]} {-height 15 -radix unsigned}} /DE1_SoC_tb/dut/pos_to_num/memory_array
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {9484 ps} 0}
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
WaveRestoreZoom {9270 ps} {10117 ps}
