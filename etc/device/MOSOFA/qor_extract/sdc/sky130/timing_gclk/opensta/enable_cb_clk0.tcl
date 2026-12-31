# Enable clock mux in each CBY to drive I/O or CLB. use the following command to get dedicated SRAM ports
#set all_cby_nets [lindex [get_object_name [get_nets -of_objects [get_pins "cb*/pin_clk*" -hierarchical]]]]
#foreach cby_net $all_cby_nets {
#  if {[llength [get_cells -of_objects [all_connected $cby_net] -filter "ref_name == cby_3_"]]} {
#   set_case_analysis 1 [get_pins [lindex [get_object_name [get_cells -of_objects [all_connected $cby_net] -filter "ref_name == cby_3_"]] 0]/*ipin_31*/sram[0]]
#   set_case_analysis 1 [get_pins [lindex [get_object_name [get_cells -of_objects [all_connected $cby_net] -filter "ref_name == cby_3_"]] 0]/*ipin_31*/sram[1]]
#   set_case_analysis 1 [get_pins [lindex [get_object_name [get_cells -of_objects [all_connected $cby_net] -filter "ref_name == cby_3_"]] 0]/*ipin_31*/sram[2]]
#   set_case_analysis 1 [get_pins [lindex [get_object_name [get_cells -of_objects [all_connected $cby_net] -filter "ref_name == cby_3_"]] 0]/*ipin_31*/sram[3]]
#   set_case_analysis 1 [get_pins [lindex [get_object_name [get_cells -of_objects [all_connected $cby_net] -filter "ref_name == cby_3_"]] 0]/*ipin_31*/sram[4]]
# } else {
#   continue
# }
#}

