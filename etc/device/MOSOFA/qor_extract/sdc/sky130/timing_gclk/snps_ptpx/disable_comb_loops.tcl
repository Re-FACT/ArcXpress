# Disable all the switch block outputs so that no signals can escape from CLB
for { set index 0 } {$index < 32} {incr index} {
#  set_disable_timing [get_pins fpga_core_inst/tile*/sb*/chan*_out[$index]]
#  set_disable_timing [get_pins fpga_core_inst/tile*/cb*/chan*_in[$index]]
#  set_disable_timing [get_pins fpga_core_inst/tile*/chan*_out[$index]]
#  set_disable_timing [get_pins fpga_core_inst/tile*/chan*_in[$index]]
}
#set_disable_timing [get_pins fpga_core_inst/tile*/cb*/*grid*]

# disable all the crossbar outputs so that no combinational loops are seen inside CLBs
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_in*]
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_out*]
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_cin*]
set_disable_timing [get_pins fpga_core_inst/tile*/grid_clb*/*fle*/fle_cout*]
