# Note: This only works for the post-layout netlists of Mock TO4!!!
# Only enable the timing paths in tile[1][2]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/sb*/chany_top_out*]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/sb*/chany_bottom_out*]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/cby*/chany_top_in*]
remove_disable_timing [get_pins fpga_core_inst/tile_1__2_/cby*/chany_bottom_in*]
