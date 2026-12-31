# Target programming clock frequency at 10MHz
if {[llength [get_ports -quiet "prog_clk"]]} {
    create_clock -name PROG_CLK \
                 -period 100 \
                 -waveform {0.0 50.0} \
                 [get_ports "prog_clk"]
}

# Turn off any configuration circuitry
if {[llength [get_ports -quiet "config_enable"]]} {
    set_case_analysis 0 [get_ports "config_enable"]
}

# Configuration chain switching activity
if {[llength [get_ports -quiet "ccff_head"]] &&
    [llength [get_clocks -quiet "PROG_CLK"]]} {

    set_power_activity \
        -clock PROG_CLK \
        -duty 0.5 \
        -activity 0.5 \
        -input_ports [get_ports "ccff_head"]
}
