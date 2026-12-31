# Requires the Qref/OpenSTA deep_pins helper.
# Note: This only works for the post-layout netlists of MPW1109!!!
# Disable all the switch block outputs so that no signals can escape from CLB
set pins [deep_pins {fpga_core_inst/tile*/sb*/chan*_out[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile*/cb*/chan*_in[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile*/cb*/*grid*[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}

# disable all the crossbar outputs so that no combinational loops are seen inside CLBs
set pins [deep_pins {fpga_core_inst/tile*/grid_clb*/*fle*/fle_in*[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile*/grid_clb*/*fle*/fle_out*[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile*/grid_clb*/*fle*/fle_cin*[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile*/grid_clb*/*fle*/fle_cout*[*]}]
if {[llength $pins] > 0} {
    set_disable_timing $pins
}
