# Note: This only works for the post-layout netlists of MPW1109!!!
# Disable all the switch block inputs, so that we can break the timing loops
if {[llength [get_cells -quiet -filter "ref_name =~ sb*"]] && [llength [get_pins -quiet "sb*/chan*_in"]]} { 
  set_disable_timing [get_pins -quiet sb*/chan*_in]
}
# Disable all the timing paths between configuration blocks and datapaths
if {[llength [get_pins */*config_group_mem*/mem_out*]]} {
  set_disable_timing [get_pins */*config_group_mem*/mem_out*]
}
# IMPORTANT: DO NOT DO THIS! Disable all the config enable signal
#set_case_analysis 0 [get_ports config_enable*]
# TODO: Configure all the crossbar to connect between CLB input and FLE inputs
