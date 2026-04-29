# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./twentyfourAdder.sv"
vlog "./ROM1port.v"
vlog "./reg_file.sv"
vlog "./read_write.sv"
vlog "./part3.v"
vlog "./FIR_tb.sv"
vlog "./FIR.sv"
vlog "./fifo.sv"
vlog "./fifo_ctrl.sv"
vlog "./fifo_ctrl.sv"
vlog "./oneBitAdd.sv"


# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work FIR_tb

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do FIR_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
