// =============================================================================
// m_ext_cov.sv  -  COV-013 / COV-014  cg_m_ext
// =============================================================================
`include "cva6_cov_defines.svh"
module m_ext_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(i) of an M-extension instruction (ex_stage_i.i_mult)
  // SAMPLE: rs1/rs2 values captured at mult_valid (fu_data.operand_a/b)
  // divisor_zero    : rs2 == 0          (W forms: rs2[31:0] == 0)
  // signed_overflow : rs1 == MIN && rs2 == -1 for DIV/REM (64-bit) and
  //                   DIVW/REMW (32-bit), never for unsigned variants
  // ---------------------------------------------------------------------------
  covergroup cg_m_ext with function sample(rv_instr_e mn, int_cls_e ocls, bit ocls_v, bit divz, bit ovf);
    `CVA6_CG_OPTS("cg_m_ext")
    // ---- COV-013 ------------------------------------------------------------
    cp_mul_opcode : coverpoint mn {
      bins MUL = {I_MUL}; bins MULH = {I_MULH}; bins MULHU = {I_MULHU};
      bins MULHSU = {I_MULHSU}; bins MULW = {I_MULW};
    }
    cp_operand_corner : coverpoint ocls iff (ocls_v) {
      bins zero        = {IC_ZERO};
      bins one         = {IC_ONE};
      bins all_ones    = {IC_ALL_ONES};
      bins min_signed  = {IC_MIN_S};
      bins max_signed  = {IC_MAX_S};
      bins other_legal = {IC_OTHER};
    }
    // ---- COV-014 ------------------------------------------------------------
    cp_div_opcode : coverpoint mn {
      bins DIV  = {I_DIV};  bins DIVU  = {I_DIVU};  bins REM  = {I_REM};  bins REMU  = {I_REMU};
      bins DIVW = {I_DIVW}; bins DIVUW = {I_DIVUW}; bins REMW = {I_REMW}; bins REMUW = {I_REMUW};
    }
    cp_divisor_zero : coverpoint divz iff (mn inside {[I_DIV:I_REMU], [I_DIVW:I_REMUW]}) {
      bins divisor_nonzero = {1'b0};
      bins divisor_zero    = {1'b1};
    }
    cp_signed_overflow_case : coverpoint ovf iff (mn inside {I_DIV, I_REM, I_DIVW, I_REMW}) {
      bins no_overflow     = {1'b0};
      bins signed_overflow = {1'b1};
    }
    // added: CLOSE requires divide-by-zero for EVERY div/rem opcode and
    // overflow for every signed variant
    cross_div_opcode_divisor_zero : cross cp_div_opcode, cp_divisor_zero;
    cross_div_opcode_signed_overflow : cross cp_div_opcode, cp_signed_overflow_case {
      ignore_bins unsigned_ops = binsof(cp_div_opcode) intersect {I_DIVU, I_REMU, I_DIVUW, I_REMUW};
    }
  endgroup

  cg_m_ext cg_m_ext_i = new();

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        bit is_mul, is_div, is_w, divz, ovf;
        r      = cif.ret[i];
        is_mul = r.mn inside {I_MUL, I_MULH, I_MULHSU, I_MULHU, I_MULW};
        is_div = r.mn inside {[I_DIV:I_REMU], [I_DIVW:I_REMUW]};
        if (r.valid && r.ops_vld && (is_mul || is_div)) begin
          is_w = r.mn inside {I_MULW, I_DIVW, I_DIVUW, I_REMW, I_REMUW};
          divz = is_w ? (r.opb[31:0] == '0) : (r.opb == '0);
          ovf  = is_w ? (r.opa[31:0] == 32'h8000_0000 && r.opb[31:0] == 32'hFFFF_FFFF)
                      : (r.opa == 64'h8000_0000_0000_0000 && r.opb == 64'hFFFF_FFFF_FFFF_FFFF);
          cg_m_ext_i.sample(r.mn, int_cls(r.opa), is_mul, divz, ovf);
          cg_m_ext_i.sample(r.mn, int_cls(r.opb), is_mul, divz, ovf);
        end
      end
    end
  end

endmodule
