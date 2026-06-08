# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./vga_files/DE1_SoC.sv"
vlog "./synch.sv"
vlog "./game_state.sv"
vlog "./vga_files/CLOCK25_PLL.v"
vlog "./vga_files/video_driver.sv"
vlog "./rendering_engine.sv"
vlog "./ram16x4rw.sv"
vlog "./rom16x24.sv"
vlog "./DE1_SoC_tb.sv"
vlog "./game_state_ctrl.sv"
vlog "./game_state_datapath.sv"
vlog "./vga_files/CLOCK25_PLL/CLOCK25_PLL_0002.v"
vlog "./vga_files/altera_up_avalon_video_vga_timing.v"
vlog "./start_screen_rom.v"
vlog "./end_screen_rom.v"
vlog "./fill_screen.sv"
vlog "./fourLFSR.sv"
vlog "./pulse.sv"


# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work DE1_SoC_tb -Lf altera_mf_ver

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do DE1_SoC_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
