# Requires the Qref/OpenSTA deep_pins helper.
# Note: This only works for the post-layout netlists of MPW1109!!!
# Only enable the timing paths in tile[2][2]
# Note that in the disable_timing.tcl, use the deep_pins. So unset disable timing on pins only. 
set wire_len 1
set start_x 1
set end_x [expr {1 + $start_x + $wire_len}]

for {set ix $start_x} {$ix < $end_x} {incr ix} {

    foreach pattern {
        {fpga_core_inst/*tile_%d__1_/sb*/chanx_right_out*}
        {fpga_core_inst/*tile_%d__1_/cbx*/chanx_left_in*}
        {fpga_core_inst/*tile_%d__1_/cbx*/chanx_right_out*}
    } {
        set pins [deep_pins [format $pattern $ix]]

        if {[llength $pins] > 0} {
            unset_disable_timing $pins
        }
    }
}
