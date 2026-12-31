# Configure all the output selector to drive FF output to FLE output
#set_case_analysis 0 grid_clb_*__*_/*fle*/*feedthrough_mem_in[29]
#set_case_analysis 1 grid_clb_*__*_/*fle*/*feedthrough_mem_in[30]
# Configure all the output selector to drive FF output to FLE output
foreach {bit value} {29 0  30 1} {
  set pins [get_pins -hierarchical "*feedthrough_mem_in\[$bit\]" -filter {full_name=~grid_clb_*fle*}]
  if { [llength $pins] == 0 } {
    puts "Error: no feedthrough_mem_in\[$bit\] pin found under grid_clb_*"
  } else {
    set_case_analysis $value $pins
    puts "Set [llength $pins] pins of bit $bit to $value"
  }
}
