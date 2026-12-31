# Note: This only works for the post-layout netlists of Mock TO4!!!
# Only enable the timing paths in tile[1][2]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/sb*/chanx_left_out*]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/sb*/chanx_right_out*]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/cbx*/chanx_left_in*]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/cbx*/chanx_right_in*]
