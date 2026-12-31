# Note: This only works for the post-layout netlists of MPW1109!!!
# Only enable the timing paths in tile[2][2]
set wire_len 1
set start_x 1
set end_x [expr 1 + ${start_x} + ${wire_len}]
for {set ix ${start_x}} {$ix < ${end_x} } {incr ix} {
    remove_disable_timing [get_pins fpga_core_inst/*tile_${ix}__1_/sb*/chanx_right_out*]
    remove_disable_timing [get_pins fpga_core_inst/*tile_${ix}__1_/cbx*/chanx_left_in*]
}
