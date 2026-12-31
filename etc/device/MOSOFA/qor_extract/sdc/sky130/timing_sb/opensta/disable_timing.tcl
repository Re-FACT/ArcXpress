# Note: This only works for the post-layout netlists of MPW1109!!!
# Disable all the switch block outputs so that no signals can escape from CLB
set_disable_timing [get_pins fpga_core_inst/tile*/sb*/chan*_out]
set_disable_timing [get_pins fpga_core_inst/tile*/cb*/chan*_in]
set_disable_timing [get_pins fpga_core_inst/tile*/cb*/*grid*]

# disable all the crossbar outputs so that no combinational loops are seen inside CLBs
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_in*]
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_out*]
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_cin*]
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_cout*]
