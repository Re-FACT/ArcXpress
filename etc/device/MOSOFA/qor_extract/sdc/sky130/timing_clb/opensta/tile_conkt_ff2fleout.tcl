# Configure all the output selector to drive FF output to FLE output
#set_case_analysis 1 grid_clb_*__*_/*fle*/feedthrough_mem_in[29]
#set_case_analysis 1 grid_clb_*__*_/*fle*/feedthrough_mem_in[30]
# Configure all the output selector to drive FF output to FLE output
foreach bit {29 30} {
  set pins [get_pins -hierarchical "*feedthrough_mem_in\[$bit\]" -filter {full_name=~grid_clb_*fle*}]
  if { [llength $pins] == 0 } {
    puts "Error: no feedthrough_mem_in\[$bit\] pin found under grid_clb_*"
  } else {
    set_case_analysis 1 $pins
    foreach p $pins { puts "case 1: [get_full_name $p]" }
  }
}
