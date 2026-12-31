# --------------------------------------------------
# Disable switch block channel inputs to break timing loops
# --------------------------------------------------

set sb_cells [get_cells -quiet -hierarchical {sb*}]

if {[llength $sb_cells] > 0} {

    set sb_chan_inputs [deep_pins {sb*/chan*_in[*]}]

    if {[llength $sb_chan_inputs] > 0} {
        puts "INFO: Disabling timing on [llength $sb_chan_inputs] switch block channel inputs"
        set_disable_timing $sb_chan_inputs
    } else {
        puts "WARNING: No switch block channel inputs found"
    }

} else {
    puts "INFO: No switch block instances found. Skipping."
}

# --------------------------------------------------
# Disable timing paths from configuration memory
# to the datapath
# --------------------------------------------------

set config_mem_outputs [deep_pins {*/*config_group_mem*/mem_out*}]

if {[llength $config_mem_outputs] > 0} {
    puts "INFO: Disabling timing on [llength $config_mem_outputs] configuration memory outputs"
    set_disable_timing $config_mem_outputs
} else {
    puts "WARNING: No configuration memory outputs found"
}

# --------------------------------------------------
# IMPORTANT: DO NOT enable the following constraint!
# --------------------------------------------------

# set_case_analysis 0 [get_ports config_enable*]
