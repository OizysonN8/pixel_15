onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /game_state_datapath_tb/dut/clk
add wave -noupdate /game_state_datapath_tb/dut/start_timer
add wave -noupdate /game_state_datapath_tb/dut/init_addr_ck
add wave -noupdate /game_state_datapath_tb/dut/init_addr_rand
add wave -noupdate /game_state_datapath_tb/dut/init_addr_find
add wave -noupdate /game_state_datapath_tb/dut/incr_addr
add wave -noupdate /game_state_datapath_tb/dut/load_temp
add wave -noupdate /game_state_datapath_tb/dut/top_valid
add wave -noupdate /game_state_datapath_tb/dut/top_not_valid
add wave -noupdate /game_state_datapath_tb/dut/load_top
add wave -noupdate /game_state_datapath_tb/dut/r_valid
add wave -noupdate /game_state_datapath_tb/dut/r_not_valid
add wave -noupdate /game_state_datapath_tb/dut/load_r
add wave -noupdate /game_state_datapath_tb/dut/bot_valid
add wave -noupdate /game_state_datapath_tb/dut/bot_not_valid
add wave -noupdate /game_state_datapath_tb/dut/load_bot
add wave -noupdate /game_state_datapath_tb/dut/l_valid
add wave -noupdate /game_state_datapath_tb/dut/l_not_valid
add wave -noupdate /game_state_datapath_tb/dut/load_l
add wave -noupdate /game_state_datapath_tb/dut/set_sel_top
add wave -noupdate /game_state_datapath_tb/dut/set_addr_sel
add wave -noupdate /game_state_datapath_tb/dut/incr_sel
add wave -noupdate /game_state_datapath_tb/dut/read
add wave -noupdate /game_state_datapath_tb/dut/read_and_write
add wave -noupdate /game_state_datapath_tb/dut/almost
add wave -noupdate /game_state_datapath_tb/dut/end_turn
add wave -noupdate /game_state_datapath_tb/dut/tile_num_in
add wave -noupdate /game_state_datapath_tb/dut/lfsr_in
add wave -noupdate /game_state_datapath_tb/dut/curr_gt_prev_by_1
add wave -noupdate /game_state_datapath_tb/dut/addr_eq_15
add wave -noupdate /game_state_datapath_tb/dut/curr_eq_15
add wave -noupdate /game_state_datapath_tb/dut/blk_top_row
add wave -noupdate /game_state_datapath_tb/dut/blk_r_col
add wave -noupdate /game_state_datapath_tb/dut/blk_bot_row
add wave -noupdate /game_state_datapath_tb/dut/blk_l_col
add wave -noupdate /game_state_datapath_tb/dut/ck_valid
add wave -noupdate /game_state_datapath_tb/dut/prev
add wave -noupdate /game_state_datapath_tb/dut/addr
add wave -noupdate /game_state_datapath_tb/dut/tile_num_out
add wave -noupdate /game_state_datapath_tb/dut/option_num
add wave -noupdate /game_state_datapath_tb/dut/wren
add wave -noupdate /game_state_datapath_tb/dut/addr_temp
add wave -noupdate /game_state_datapath_tb/dut/valid
add wave -noupdate /game_state_datapath_tb/dut/options
add wave -noupdate /game_state_datapath_tb/dut/addr_sel
add wave -noupdate /game_state_datapath_tb/dut/tile_num_temp
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {5685 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 308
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
WaveRestoreZoom {5201 ps} {5989 ps}
