# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./rendering_engine_tb.sv"
vlog "./rendering_engine.sv"
vlog "./fill_screen.sv"
vlog "./board_renderer.sv"
vlog "./fill_screen.sv"
vlog "./vga_files/CLOCK25_PLL.v"
vlog "./vga_files/clock25_pll/clock25_pll_0002.v"
vlog "./board_renderer_tb.sv"
vlog "./vga_files/de1_soc.sv"
vlog "./ram16x4rw.sv"
vlog "./vga_files/video_driver.sv"
vlog "./vga_files/altera_up_avalon_video_vga_timing.v"
vlog "./rom16x24.sv"
vlog "./start_screen_rom.v"
vlog "./end_screen_rom.v"

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work rendering_engine_tb -Lf altera_mf_ver


# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do rendering_engine_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
