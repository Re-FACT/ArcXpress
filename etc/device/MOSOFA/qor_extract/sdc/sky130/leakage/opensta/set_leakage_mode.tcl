# Create programming clock
create_clock -name PROG_CLK \
    -period 100 \
    -waveform {0.0 50.0} \
    [get_ports "prog_clk"]

# Disable configuration mode
set_case_analysis 0 [get_ports "config_enable"]

# Set configuration chain input activity
set_power_activity \
    -clock PROG_CLK \
    -input_ports [get_ports "ccff_head"] \
    -duty 0 \
    -activity 0
