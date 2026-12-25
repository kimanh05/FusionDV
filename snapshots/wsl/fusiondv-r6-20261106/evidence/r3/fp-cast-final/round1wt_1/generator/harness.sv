module fp_cast_formal(input logic [63:0] base, input logic [11:0] offset);
  logic [63:0] result;
  fpnew_pkg::status_t status;
  logic valid;
  always_comb begin
    assume (base >= 64'hffffffff80000000 && base <= 64'hffffffff80000007 && offset == 12'd1);
    cover (base == 64'hffffffff80000000 && valid
           && result == 64'hc1e0000000000000 && status == '0);
  end
  fpnew_cast_multi #(.FpFmtConfig(6'b110000), .IntFmtConfig(4'b0011)) dut (
    .clk_i(1'b0), .rst_ni(1'b1), .operands_i(base), .is_boxed_i('1),
    .rnd_mode_i(fpnew_pkg::RNE), .op_i(fpnew_pkg::I2F), .op_mod_i(1'b0),
    .src_fmt_i(fpnew_pkg::FP64), .dst_fmt_i(fpnew_pkg::FP64),
    .int_fmt_i(fpnew_pkg::INT32), .tag_i(1'b0), .mask_i(1'b1), .aux_i(1'b0),
    .in_valid_i(1'b1), .in_ready_o(), .flush_i(1'b0),
    .result_o(result), .status_o(status), .extension_bit_o(), .tag_o(), .mask_o(), .aux_o(),
    .out_valid_o(valid), .out_ready_i(1'b1), .busy_o()
  );
endmodule
