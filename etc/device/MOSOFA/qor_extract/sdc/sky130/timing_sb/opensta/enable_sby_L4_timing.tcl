# Note: This only works for the post-layout netlists of MPW1109!!!
# Only enable the timing paths in tile[2][2]
set wire_len 4
set start_y 2
set end_y [expr 1 + ${start_y} + ${wire_len}]
for {set iy ${start_y}} {$iy < ${end_y} } {incr iy} {
    remove_disable_timing [get_pins fpga_core_inst/*tile_1__${iy}_/sb*/chany_top_out*]
    remove_disable_timing [get_pins fpga_core_inst/*tile_1__${iy}_/cby*/chany_bottom_in*]
}
