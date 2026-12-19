`timescale 1ns/1ps
//-----------------------------------------------------
// Function    : Configuration chain flip-flop
//     - introduce CFGE to gate CCFF output for
//       un-wanted toggling during configuration
//-----------------------------------------------------
//
`default_nettype wire

module EFPGA_CCFF (RESET_B, CFGE, D, Q, CFGQN, CFGQ, CLK);

input RESET_B;
input CFGE;
input D;
output Q;
output CFGQN;
output CFGQ;
input CLK;

reg q_reg;

always @(posedge CLK or negedge RESET_B) begin
  if (~RESET_B) begin
    q_reg <= 1'b0;
  end else begin
    q_reg <= D;
  end
end

assign Q = q_reg;
assign CFGQ = CFGE ? Q : 0;
assign CFGQN = ~CFGQ;

endmodule

`default_nettype wire
