# Target programming clock frequency at 10MHz
if {[llength [get_ports "prog_clk"]]} { 
  create_clock -name PROG_CLK -period 100 -waveform {0.0 50.0} [get_ports "prog_clk"]
}
# Turn off any configuration circuitry
if {[llength [get_ports "config_enable"]]} { 
  set_case_analysis 0 [get_ports "config_enable"]
}
#set_switching_activity -base_clock PROG_CLK -static_probability 0.5 -toggle_rate 0.5 [get_ports "ccff_head"]
if {[llength [get_ports "ccff_head"]]} { 
  set_switching_activity -base_clock PROG_CLK -static_probability 0 -toggle_rate 0 [get_ports "ccff_head"]
}
