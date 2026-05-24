onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /line_drawer_tb/clk
add wave -noupdate -expand -group {External Inputs} /line_drawer_tb/reset
add wave -noupdate -expand -group {External Inputs} /line_drawer_tb/start
add wave -noupdate -expand -group {Data In} -radix decimal /line_drawer_tb/x0
add wave -noupdate -expand -group {Data In} -radix decimal /line_drawer_tb/y0
add wave -noupdate -expand -group {Data In} -radix decimal /line_drawer_tb/x1
add wave -noupdate -expand -group {Data In} -radix decimal /line_drawer_tb/y1
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/copy_inputs
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/swap_axis
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/swap_values
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/initialize
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/set_xy
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/set_xy_swapped
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/y_step_1
add wave -noupdate -expand -group {Control Signals} -radix binary /line_drawer_tb/dut/ctrler/y_step_neg1
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/update_error
add wave -noupdate -expand -group {Control Signals} /line_drawer_tb/dut/ctrler/incr_x
add wave -noupdate -expand -group {Status Signals} /line_drawer_tb/dut/ctrler/is_steep
add wave -noupdate -expand -group {Status Signals} /line_drawer_tb/dut/ctrler/x0_gt_x1
add wave -noupdate -expand -group {Status Signals} /line_drawer_tb/dut/ctrler/y0_lt_y1
add wave -noupdate -expand -group {Status Signals} /line_drawer_tb/dut/ctrler/error_ge_0
add wave -noupdate -expand -group {Status Signals} /line_drawer_tb/dut/ctrler/x_lt_x1
add wave -noupdate -expand -group {Data Out} -radix decimal /line_drawer_tb/draw_x
add wave -noupdate -expand -group {Data Out} -radix decimal /line_drawer_tb/draw_y
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_tb/dut/data/x0c
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_tb/dut/data/x1c
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_tb/dut/data/y0c
add wave -noupdate -expand -group {Data In (Copies)} -radix decimal /line_drawer_tb/dut/data/y1c
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/deltay
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/deltax
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/inter_deltay
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/error
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/y_step
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/diffx
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/diffy
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/abs_diffx
add wave -noupdate -expand -group {Intermediate Signals} /line_drawer_tb/dut/data/abs_diffy
add wave -noupdate -expand -group {Intermediate Signals} -radix decimal /line_drawer_tb/dut/data/y
add wave -noupdate -expand -group {Intermediate Signals} -radix decimal /line_drawer_tb/dut/data/x
add wave -noupdate -expand -group {Status Indicators} /line_drawer_tb/write
add wave -noupdate -expand -group {Status Indicators} /line_drawer_tb/done
add wave -noupdate -expand -group {Controller State} /line_drawer_tb/dut/ctrler/ps
add wave -noupdate -expand -group {Controller State} /line_drawer_tb/dut/ctrler/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {139256 ps} 0}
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
WaveRestoreZoom {139186 ps} {139938 ps}
