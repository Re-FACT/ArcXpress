`default_nettype none

module ibuf (soc_in_i, 
            fpga_in_o
           );

input  wire soc_in_i;      // SoC-to-eFPGA
output wire fpga_in_o;     // eFPGA side input

 assign fpga_in_o = soc_in_i;

endmodule

`default_nettype wire
