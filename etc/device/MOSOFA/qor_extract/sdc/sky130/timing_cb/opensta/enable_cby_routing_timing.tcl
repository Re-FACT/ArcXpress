# Note: This only works for the post-layout netlists of Mock TO4!!!
# Only enable the timing paths in tile[1][2]
set pins [deep_pins {fpga_core_inst/tile_1__2_/sb*/chany_top_out*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile_1__2_/sb*/chany_bottom_out*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile_1__2_/cby*/chany_top_in*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile_1__2_/cby*/chany_bottom_in*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
