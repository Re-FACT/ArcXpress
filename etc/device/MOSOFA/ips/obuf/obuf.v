`default_nettype none

module obuf (soc_out_o, fpga_out_i);

input  wire fpga_out_i;    // Output pin from eFPGA internal fabric
output wire soc_out_o;     // eFPGA-to-SoC

  assign soc_out_o = fpga_out_i;

endmodule

`default_nettype wire
