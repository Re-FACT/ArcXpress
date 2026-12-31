# Note: This only works for the post-layout netlists of MPW1109!!!
# Disable all the switch block outputs so that no signals can escape from CLB
if {[llength [get_cells -quiet -filter "ref_name =~ sb*"]] && [llength [get_pins -quiet sb*/chan*_out]]} {
  set_disable_timing [get_pins sb*/chan*_out]
}
if {[llength [get_cells -quiet -filter "ref_name =~ cb*"]] && [llength [get_pins -quiet cb*/chan*_in]]} {
  set_disable_timing [get_pins cb*/chan*_in]
}
