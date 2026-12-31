# Requires the Qref/OpenSTA deep_pins helper.
# Note: This only works for the post-layout netlists of MPW1109!!!
# Only enable the timing paths in tile[2][2]

set wire_len 1
set start_y 2
set end_y [expr {1 + $start_y + $wire_len}]

for {set iy $start_y} {$iy < $end_y} {incr iy} {

    foreach pattern {
        {fpga_core_inst/*tile_1__%d_/sb*/chany_top_out*}
        {fpga_core_inst/*tile_1__%d_/cby*/chany_bottom_in*}
        {fpga_core_inst/*tile_1__%d_/cby*/chany_top_out*}
    } {
        set pins [deep_pins [format $pattern $iy]]

        if {[llength $pins] > 0} {
            unset_disable_timing $pins
        }
    }
}
