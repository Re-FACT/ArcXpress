# Note: This only works for the post-layout netlists of MPW1109!!!
# Disable all the switch block inputs, so that we can break the timing loops
set_disable_timing [deep_pins {sb*/chan*_in[*]}]
# Disable all the timing paths between configuration blocks and datapaths
set_disable_timing [deep_pins {*/*config_group_mem*/*mem_out*}]
# IMPORTANT: DO NOT DO THIS! Disable all the config enable signal
#set_case_analysis 0 [get_ports config_enable*]
# TODO: Configure all the crossbar to connect between CLB input and FLE inputs
