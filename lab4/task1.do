# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./bit_counter_ctrl.sv"
vlog "./bit_counter_datapath.sv"
vlog "./synch.sv"
vlog "./seg7.sv"
vlog "./task1.sv"
vlog "./task1_tb.sv"
vlog "./ram32x8.v"

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work task1_tb

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do task1_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
