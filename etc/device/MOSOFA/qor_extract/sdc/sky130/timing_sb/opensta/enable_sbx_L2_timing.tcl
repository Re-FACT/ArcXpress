# Requires the Qref/OpenSTA deep_pins helper.
# Note: This only works for the post-layout netlists of MPW1109!!!

set wire_len 2
set start_x 1
set end_x [expr {$start_x + $wire_len}]

for {set ix $start_x} {$ix <= $end_x} {incr ix} {

    puts "========================================"
    puts "Enabling timing for tile_${ix}__1_"
    puts "========================================"

    foreach pattern {
        {fpga_core_inst/*tile_%d__1_/sb*/chanx_right_out*[*]}
        {fpga_core_inst/*tile_%d__1_/sb*/chanx_left_in*[*]}
        {fpga_core_inst/*tile_%d__1_/cbx*/chanx_left_in*[*]}
        {fpga_core_inst/*tile_%d__1_/cbx*/chanx_right_out*[*]}
    } {
        set full_pattern [format $pattern $ix]
        set pins [deep_pins $full_pattern]

        puts "Pattern: $full_pattern"
        puts "Matched pins: [llength $pins]"

        if {[llength $pins] > 0} {
            unset_disable_timing $pins
        } else {
            puts "WARNING: No pins matched!"
        }
    }
}
