# Note: This only works for the post-layout netlists of MPW1109!!!
# Disable all the switch block outputs so that no signals can escape from CLB
set_disable_timing [deep_pins {sb*/chan*_out[*]}]
set_disable_timing [deep_pins {cb*/chan*_in[*]}]
