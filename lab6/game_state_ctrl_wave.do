onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /game_state_ctrl_tb/dut/clk
add wave -noupdate /game_state_ctrl_tb/dut/reset
add wave -noupdate /game_state_ctrl_tb/dut/start
add wave -noupdate /game_state_ctrl_tb/dut/curr_gt_prev_by_1
add wave -noupdate /game_state_ctrl_tb/dut/addr_eq_15
add wave -noupdate /game_state_ctrl_tb/dut/curr_eq_15
add wave -noupdate /game_state_ctrl_tb/dut/blk_top_row
add wave -noupdate /game_state_ctrl_tb/dut/blk_r_col
add wave -noupdate /game_state_ctrl_tb/dut/blk_bot_row
add wave -noupdate /game_state_ctrl_tb/dut/blk_l_col
add wave -noupdate /game_state_ctrl_tb/dut/ck_valid
add wave -noupdate /game_state_ctrl_tb/dut/switch_sel
add wave -noupdate /game_state_ctrl_tb/dut/select
add wave -noupdate /game_state_ctrl_tb/dut/start_screen
add wave -noupdate /game_state_ctrl_tb/dut/game_screen
add wave -noupdate /game_state_ctrl_tb/dut/win_screen
add wave -noupdate /game_state_ctrl_tb/dut/start_timer
add wave -noupdate /game_state_ctrl_tb/dut/init_addr_ck
add wave -noupdate /game_state_ctrl_tb/dut/init_addr_find
add wave -noupdate /game_state_ctrl_tb/dut/incr_addr
add wave -noupdate /game_state_ctrl_tb/dut/load_temp
add wave -noupdate /game_state_ctrl_tb/dut/top_valid
add wave -noupdate /game_state_ctrl_tb/dut/top_not_valid
add wave -noupdate /game_state_ctrl_tb/dut/load_top
add wave -noupdate /game_state_ctrl_tb/dut/r_valid
add wave -noupdate /game_state_ctrl_tb/dut/r_not_valid
add wave -noupdate /game_state_ctrl_tb/dut/load_r
add wave -noupdate /game_state_ctrl_tb/dut/bot_valid
add wave -noupdate /game_state_ctrl_tb/dut/bot_not_valid
add wave -noupdate /game_state_ctrl_tb/dut/load_bot
add wave -noupdate /game_state_ctrl_tb/dut/l_valid
add wave -noupdate /game_state_ctrl_tb/dut/l_not_valid
add wave -noupdate /game_state_ctrl_tb/dut/load_l
add wave -noupdate /game_state_ctrl_tb/dut/set_sel_top
add wave -noupdate /game_state_ctrl_tb/dut/set_addr_sel
add wave -noupdate /game_state_ctrl_tb/dut/incr_sel
add wave -noupdate /game_state_ctrl_tb/dut/read
add wave -noupdate /game_state_ctrl_tb/dut/read_and_write
add wave -noupdate /game_state_ctrl_tb/dut/almost
add wave -noupdate /game_state_ctrl_tb/dut/end_turn
add wave -noupdate /game_state_ctrl_tb/dut/randomize
add wave -noupdate /game_state_ctrl_tb/dut/ps
add wave -noupdate /game_state_ctrl_tb/dut/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {12846 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 284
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
WaveRestoreZoom {720 ps} {1460 ps}
