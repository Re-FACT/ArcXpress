# Note: This only works for the post-layout netlists of Mock TO4!!!
# Only enable the timing paths in tile[1][2]
set pins [deep_pins {fpga_core_inst/tile_1__2_/sb*/chanx_left_out*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile_1__2_/sb*/chanx_right_out*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile_1__2_/cbx*/chanx_left_in*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
set pins [deep_pins {fpga_core_inst/tile_1__2_/cbx*/chanx_right_in*}]
if {[llength $pins] > 0} {
    unset_disable_timing $pins
}
