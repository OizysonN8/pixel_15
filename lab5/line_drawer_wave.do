onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /line_drawer_tb/clk
add wave -noupdate -expand -group {Input Signals} /line_drawer_tb/start
add wave -noupdate -expand -group {Input Signals} /line_drawer_tb/reset
add wave -noupdate -expand -group {Input Data} /line_drawer_tb/x0
add wave -noupdate -expand -group {Input Data} /line_drawer_tb/y0
add wave -noupdate -expand -group {Input Data} /line_drawer_tb/x1
add wave -noupdate -expand -group {Input Data} /line_drawer_tb/y1
add wave -noupdate -expand -group {Status Indicators} /line_drawer_tb/write
add wave -noupdate -expand -group {Status Indicators} /line_drawer_tb/done
add wave -noupdate -expand -group {Output Data} /line_drawer_tb/x
add wave -noupdate -expand -group {Output Data} /line_drawer_tb/y
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {278 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ps} {1 ns}
