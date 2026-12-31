# --------------------------------------------------
# Disable switch block channel inputs to break timing loops
# --------------------------------------------------

set sb_cells [get_cells -quiet -hierarchical {sb*}]

if {[llength $sb_cells] > 0} {

    set sb_chan_inputs [deep_pins {sb*/chan*_out[*]}]

    if {[llength $sb_chan_inputs] > 0} {
        puts "INFO: Disabling timing on [llength $sb_chan_inputs] switch block channel outputs"
        set_disable_timing $sb_chan_inputs
    } else {
        puts "WARNING: No switch block channel outputs found"
    }

} else {
    puts "INFO: No switch block instances found. Skipping."
}


# --------------------------------------------------
# Disable connection block channel inputs
# --------------------------------------------------

set cb_cells [get_cells -quiet -hierarchical {cb*}]

if {[llength $cb_cells] > 0} {

    set cb_pins [deep_pins {cb*/chan*_in[*]}]

    if {[llength $cb_pins] > 0} {
        puts "INFO: Disabling timing on [llength $cb_pins] connection block channel inputs"
        set_disable_timing $cb_pins
    } else {
        puts "WARNING: No connection block channel inputs found"
    }

} else {
    puts "INFO: No connection block instances found. Skipping."
}
