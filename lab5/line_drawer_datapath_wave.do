onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /line_drawer_datapath_tb/clk
add wave -noupdate -expand -group {Data In} /line_drawer_datapath_tb/dut/x0
add wave -noupdate -expand -group {Data In} /line_drawer_datapath_tb/dut/x1
add wave -noupdate -expand -group {Data In} /line_drawer_datapath_tb/dut/y0
add wave -noupdate -expand -group {Data In} /line_drawer_datapath_tb/dut/y1
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/copy_inputs
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/swap_axis
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/swap_values
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/Initialize
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/y_step_1
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/y_step_neg1
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/init_xy
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/init_xy_swapped
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/update_error
add wave -noupdate -expand -group {Control Signals} /line_drawer_datapath_tb/dut/incr_x
add wave -noupdate -expand -group {Status Signals} /line_drawer_datapath_tb/is_steep
add wave -noupdate -expand -group {Status Signals} /line_drawer_datapath_tb/x0_gt_x1
add wave -noupdate -expand -group {Status Signals} /line_drawer_datapath_tb/y0_lt_y1
add wave -noupdate -expand -group {Status Signals} /line_drawer_datapath_tb/error_ge_0
add wave -noupdate -expand -group {Status Signals} /line_drawer_datapath_tb/x_lt_x1
add wave -noupdate -expand -group {Data Out} -radix decimal /line_drawer_datapath_tb/x
add wave -noupdate -expand -group {Data Out} -radix decimal /line_drawer_datapath_tb/y
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_datapath_tb/dut/x0c
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_datapath_tb/dut/x1c
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_datapath_tb/dut/y0c
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_datapath_tb/dut/y1c
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/deltay
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/deltax
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/inter_deltay
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/error
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/y_step
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/diffx
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/diffy
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/abs_diffx
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_datapath_tb/dut/abs_diffy
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {586 ps} 0}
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
configure wave -gridperiod 100
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {752 ps}
