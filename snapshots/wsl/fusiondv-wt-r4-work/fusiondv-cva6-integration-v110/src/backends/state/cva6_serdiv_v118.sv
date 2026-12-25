// Formal unit environment, NOT a full-core model or ISA equivalence proof.
// Package shims supply only the unused config type and transaction-ID width.
package config_pkg;
  typedef struct packed {logic unused;} cva6_cfg_t;
  localparam cva6_cfg_t cva6_cfg_empty = '0;
endpackage
package ariane_pkg;
  localparam TRANS_ID_BITS = 3;
endpackage
module cva6_serdiv_formal(input logic clk_i, input logic [63:0] operand_a, operand_b);
  logic [5:0] cycle = 0;
  always @(posedge clk_i) if (cycle != 63) cycle <= cycle + 1;
  wire rst_n = cycle != 0;
  wire valid = cycle == 1;
  wire ready, done;
  wire [63:0] result;
  wire [2:0] id;
  serdiv #(.WIDTH(64), .STABLE_HANDSHAKE(0)) dut (
    .clk_i(clk_i), .rst_ni(rst_n), .id_i(3'b0),
    .op_a_i(operand_a), .op_b_i(operand_b), .opcode_i(2'b00),
    .in_vld_i(valid), .in_rdy_o(ready), .flush_i(1'b0),
    .out_vld_o(done), .out_rdy_i(1'b1), .id_o(id), .res_o(result));
  always @(posedge clk_i) begin
    if (cycle > 0) begin
      assume(operand_a == $past(operand_a));
      assume(operand_b == $past(operand_b));
    end
    assume(operand_a >= 16 && operand_a <= 255);
    assume(operand_b >= 2 && operand_b <= 15);
    // Non-shortcut unsigned division must visit DIVIDE then FINISH.
    cover(cycle > 3 && dut.state_q == 2 && done && result != 0);
  end
endmodule
