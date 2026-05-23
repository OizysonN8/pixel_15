onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/clk
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/reset
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/start
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/is_steep
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/x0_gt_x1
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/y0_lt_y1
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/x_lt_x1
add wave -noupdate -expand -group {Input Values} /line_drawer_ctrl_tb/dut/error_ge_0
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/copy_inputs
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/swap_axis
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/swap_values
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/initialize
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/y_step_1
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/y_step_neg1
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/init_xy
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/init_xy_swapped
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/write
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/update_error
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/incr_x
add wave -noupdate -expand -group {Output Values} /line_drawer_ctrl_tb/dut/done
add wave -noupdate -expand -group {State Variables} /line_drawer_ctrl_tb/dut/ps
add wave -noupdate -expand -group {State Variables} /line_drawer_ctrl_tb/dut/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {41 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 291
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
WaveRestoreZoom {350 ps} {1508 ps}
