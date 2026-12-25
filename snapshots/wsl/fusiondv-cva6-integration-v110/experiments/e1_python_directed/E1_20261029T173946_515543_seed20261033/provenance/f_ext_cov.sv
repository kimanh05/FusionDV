// =============================================================================
// f_ext_cov.sv  -  COV-020..024  single-precision (.S)
//   cg_f_ext_mem, cg_f_ext_arith, cg_f_ext_fma, cg_f_ext_misc, cg_f_ext_conv
// =============================================================================
`include "cva6_cov_defines.svh"
module f_ext_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(i)
  // SAMPLE: exact FP opcode from the raw word; FP source operands captured at
  //         fpu_valid (fu_data.operand_a/operand_b/imm, selected with
  //         ariane_pkg::is_rs1_fpr/is_rs2_fpr/is_imm_fpr); rounding mode =
  //         instr rm or fcsr.frm when rm==DYN; accrued flags =
  //         commit_instr_i[i].ex.cause[4:0] (FPU flags, written to fflags at
  //         commit); result = wdata_o[i] with we_fpr_o[i]/we_gpr_o[i].
  //         FP32 values are taken from bits [31:0] (NaN-boxed in the FPR).
  // ---------------------------------------------------------------------------

  // ---- COV-020 / FL-019 -----------------------------------------------------
  covergroup cg_f_ext_mem with function sample(rv_instr_e mn, logic [31:0] v, bit nanbox);
    `CVA6_CG_OPTS("cg_f_ext_mem")
    cp_f_mem_opcode : coverpoint mn {
      bins FLW = {I_FLW};
      bins FSW = {I_FSW};
    }
    cp_f32_value_class : coverpoint v iff (mn inside {I_FLW, I_FSW}) {
      bins pos_zero = {32'h0000_0000};
      bins neg_zero = {32'h8000_0000};
      bins pos_one  = {32'h3F80_0000};
      bins neg_one  = {32'hBF80_0000};
      bins pos_inf  = {32'h7F80_0000};
      bins neg_inf  = {32'hFF80_0000};
      bins qnan     = {32'h7FC0_0001};
      bins snan     = {32'h7F80_0001};
    }
    cp_flw_nanbox : coverpoint nanbox iff (mn == I_FLW) {
      bins upper32_all_ones = {1'b1};
    }
  endgroup

  // ---- COV-021 / FL-020 -----------------------------------------------------
  covergroup cg_f_ext_arith with function sample(rv_instr_e mn, logic [2:0] rm, fp_cls_e cls, bit cls_v, logic [4:0] ff);
    `CVA6_CG_OPTS("cg_f_ext_arith")
    cp_f_arith_opcode : coverpoint mn {
      bins FADD_S = {I_FADD_S}; bins FSUB_S = {I_FSUB_S}; bins FMUL_S = {I_FMUL_S};
      bins FDIV_S = {I_FDIV_S}; bins FSQRT_S = {I_FSQRT_S};
    }
    cp_rounding_mode : coverpoint rm iff (mn inside {[I_FADD_S:I_FSQRT_S]}) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    cp_f32_value_class : coverpoint cls iff (cls_v) {
      bins pos_zero = {FC_POS_ZERO}; bins neg_zero = {FC_NEG_ZERO};
      bins pos_one  = {FC_POS_ONE};  bins neg_one  = {FC_NEG_ONE};
      bins pos_inf  = {FC_POS_INF};  bins neg_inf  = {FC_NEG_INF};
      bins qnan     = {FC_QNAN};     bins snan     = {FC_SNAN};
      bins smallest_subnormal = {FC_SUBN_MIN};
    }
    cp_fflag : coverpoint ff iff (mn inside {[I_FADD_S:I_FSQRT_S]}) {
      wildcard bins NV = {5'b1????};
      wildcard bins DZ = {5'b?1???};
      wildcard bins OF = {5'b??1??};
      wildcard bins UF = {5'b???1?};
      wildcard bins NX = {5'b????1};
      bins          none = {5'b00000};
    }
  endgroup

  // ---- COV-022 / FL-021 -----------------------------------------------------
  covergroup cg_f_ext_fma with function sample(rv_instr_e mn, logic [2:0] rm, bit disc);
    `CVA6_CG_OPTS("cg_f_ext_fma")
    cp_f_fma_opcode : coverpoint mn {
      bins FMADD_S = {I_FMADD_S}; bins FMSUB_S = {I_FMSUB_S};
      bins FNMSUB_S = {I_FNMSUB_S}; bins FNMADD_S = {I_FNMADD_S};
    }
    cp_rounding_mode : coverpoint rm iff (mn inside {[I_FMADD_S:I_FNMADD_S]}) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    // RNE only: DUT result differs from round(round(a*b) +/- c)
    cp_fused_discriminator : coverpoint disc iff (mn inside {[I_FMADD_S:I_FNMADD_S]}) {
      bins case_where_fused_result_differs_from_mul_then_add = {1'b1};
    }
  endgroup

  // ---- COV-023 / FL-022 -----------------------------------------------------
  covergroup cg_f_ext_misc with function sample(rv_instr_e mn, fp_cls_e cls, bit cls_v);
    `CVA6_CG_OPTS("cg_f_ext_misc")
    cp_f_misc_opcode : coverpoint mn {
      bins FEQ_S = {I_FEQ_S}; bins FLT_S = {I_FLT_S}; bins FLE_S = {I_FLE_S};
      bins FCLASS_S = {I_FCLASS_S}; bins FMIN_S = {I_FMIN_S}; bins FMAX_S = {I_FMAX_S};
      bins FSGNJ_S = {I_FSGNJ_S}; bins FSGNJN_S = {I_FSGNJN_S}; bins FSGNJX_S = {I_FSGNJX_S};
    }
    cp_f32_special_class : coverpoint cls iff (cls_v) {
      bins pos_zero = {FC_POS_ZERO}; bins neg_zero = {FC_NEG_ZERO};
      bins pos_inf  = {FC_POS_INF};  bins neg_inf  = {FC_NEG_INF};
      bins qnan     = {FC_QNAN};     bins snan     = {FC_SNAN};
      bins finite_nonzero = {FC_POS_ONE, FC_NEG_ONE, FC_SUBN_MIN, FC_SUBN_OTHER, FC_NORM_OTHER};
    }
  endgroup

  // ---- COV-024 / FL-023 -----------------------------------------------------
  // boundary: F->I uses the DUT result + NV flag (min/max representable reached
  // without NV, or NV for an out-of-range non-NaN input); I->F uses the integer
  // source (INT_MIN / INT_MAX / UINT_MAX).  I->F cannot be out of range.
  covergroup cg_f_ext_conv with function sample(rv_instr_e mn, bit sgn, bit sgn_v, logic [2:0] rm, bit rm_v,
                                                 int unsigned bnd, bit bnd_v);
    `CVA6_CG_OPTS("cg_f_ext_conv")
    cp_f_conv_opcode : coverpoint mn {
      bins FCVT_W_S  = {I_FCVT_W_S};  bins FCVT_WU_S = {I_FCVT_WU_S};
      bins FCVT_L_S  = {I_FCVT_L_S};  bins FCVT_LU_S = {I_FCVT_LU_S};
      bins FCVT_S_W  = {I_FCVT_S_W};  bins FCVT_S_WU = {I_FCVT_S_WU};
      bins FCVT_S_L  = {I_FCVT_S_L};  bins FCVT_S_LU = {I_FCVT_S_LU};
      bins FMV_X_W   = {I_FMV_X_W};   bins FMV_W_X   = {I_FMV_W_X};
    }
    cp_int_signedness : coverpoint sgn iff (sgn_v) {
      bins signed_int   = {1'b1};
      bins unsigned_int = {1'b0};
    }
    cp_rounding_mode : coverpoint rm iff (rm_v) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    cp_boundary_class : coverpoint bnd iff (bnd_v) {
      bins zero                        = {0};
      bins min_in_range                = {1};
      bins max_in_range                = {2};
      bins just_below_min_or_above_max = {3};
    }
    // added: "every exact-op bin + all applicable boundary bins"
    cross_conv_opcode_boundary : cross cp_f_conv_opcode, cp_boundary_class {
      ignore_bins fmv      = binsof(cp_f_conv_opcode) intersect {I_FMV_X_W, I_FMV_W_X};
      ignore_bins i2f_oor  = binsof(cp_f_conv_opcode) intersect {I_FCVT_S_W, I_FCVT_S_WU, I_FCVT_S_L, I_FCVT_S_LU} &&
                             binsof(cp_boundary_class.just_below_min_or_above_max);
    }
  endgroup

  cg_f_ext_mem   cg_f_ext_mem_i   = new();
  cg_f_ext_arith cg_f_ext_arith_i = new();
  cg_f_ext_fma   cg_f_ext_fma_i   = new();
  cg_f_ext_misc  cg_f_ext_misc_i  = new();
  cg_f_ext_conv  cg_f_ext_conv_i  = new();

  // ---------------------------------------------------------------------------
  function automatic bit fma_disc_s(rv_instr_e mn, logic [31:0] a, logic [31:0] b, logic [31:0] c, logic [31:0] res);
    shortreal fa, fb, fc, p, u;
    if (is_nan32(a) || is_nan32(b) || is_nan32(c) || is_nan32(res)) return 1'b0;
    fa = $bitstoshortreal(a); fb = $bitstoshortreal(b); fc = $bitstoshortreal(c);
    p  = shortreal'(real'(fa) * real'(fb));           // product rounded once to FP32
    case (mn)
      I_FMADD_S:  u = shortreal'( real'(p) + real'(fc));
      I_FMSUB_S:  u = shortreal'( real'(p) - real'(fc));
      I_FNMSUB_S: u = shortreal'(-real'(p) + real'(fc));
      default:    u = shortreal'(-real'(p) - real'(fc));
    endcase
    return $shortrealtobits(u) != res;
  endfunction

  // returns bitmask {out, max, min, zero}
  function automatic logic [3:0] bnd_mask(rv_instr_e mn, logic [63:0] src, logic [63:0] res, logic [4:0] ff);
    logic [3:0] m; m = '0;
    case (mn)
      I_FCVT_W_S, I_FCVT_WU_S, I_FCVT_L_S, I_FCVT_LU_S: begin
        if (is_nan32(src[31:0])) return '0;
        if (src[30:0] == '0) begin m[0] = 1'b1; return m; end
        if (ff[4])           begin m[3] = 1'b1; return m; end
        case (mn)
          I_FCVT_W_S:  begin m[1] = (res == 64'hFFFF_FFFF_8000_0000); m[2] = (res == 64'h0000_0000_7FFF_FFFF); end
          I_FCVT_WU_S: begin m[1] = (res == 64'h0);                   m[2] = (res == 64'hFFFF_FFFF_FFFF_FFFF); end
          I_FCVT_L_S:  begin m[1] = (res == 64'h8000_0000_0000_0000); m[2] = (res == 64'h7FFF_FFFF_FFFF_FFFF); end
          default:     begin m[1] = (res == 64'h0);                   m[2] = (res == 64'hFFFF_FFFF_FFFF_FFFF); end
        endcase
      end
      I_FCVT_S_W:  begin m[0] = (src[31:0] == 0); m[1] = (src[31:0] == 32'h8000_0000); m[2] = (src[31:0] == 32'h7FFF_FFFF); end
      I_FCVT_S_WU: begin m[0] = (src[31:0] == 0); m[1] = (src[31:0] == 0);             m[2] = (src[31:0] == 32'hFFFF_FFFF); end
      I_FCVT_S_L:  begin m[0] = (src == 0); m[1] = (src == 64'h8000_0000_0000_0000); m[2] = (src == 64'h7FFF_FFFF_FFFF_FFFF); end
      I_FCVT_S_LU: begin m[0] = (src == 0); m[1] = (src == 0); m[2] = (src == 64'hFFFF_FFFF_FFFF_FFFF); end
      default: ;
    endcase
    return m;
  endfunction

  task automatic sample_rec(cov_rec_t r);
    logic [63:0] src [3];
    bit          sv  [3];
    sv[0] = ariane_pkg::is_rs1_fpr(r.op); src[0] = r.opa;
    sv[1] = ariane_pkg::is_rs2_fpr(r.op); src[1] = r.opb;
    sv[2] = ariane_pkg::is_imm_fpr(r.op); src[2] = r.imm;
    // COV-020
    if (r.mn == I_FLW) cg_f_ext_mem_i.sample(r.mn, r.result[31:0], r.result[63:32] == 32'hFFFF_FFFF);
    if (r.mn == I_FSW && r.ops_vld) cg_f_ext_mem_i.sample(r.mn, r.opb[31:0], 1'b0);
    // COV-021
    if (r.mn inside {[I_FADD_S:I_FSQRT_S]}) begin
      cg_f_ext_arith_i.sample(r.mn, r.rm_eff, FC_NORM_OTHER, 1'b0, r.fflags);
      if (r.ops_vld) for (int k = 0; k < 3; k++)
        if (sv[k]) cg_f_ext_arith_i.sample(r.mn, r.rm_eff, f32_cls(src[k][31:0]), 1'b1, r.fflags);
    end
    // COV-022
    if (r.mn inside {[I_FMADD_S:I_FNMADD_S]})
      cg_f_ext_fma_i.sample(r.mn, r.rm_eff,
                            r.ops_vld && r.rm_eff == 3'd0 && fma_disc_s(r.mn, r.opa[31:0], r.opb[31:0], r.imm[31:0], r.result[31:0]));
    // COV-023
    if (r.mn inside {I_FEQ_S, I_FLT_S, I_FLE_S, I_FCLASS_S, I_FMIN_S, I_FMAX_S, I_FSGNJ_S, I_FSGNJN_S, I_FSGNJX_S}) begin
      cg_f_ext_misc_i.sample(r.mn, FC_NORM_OTHER, 1'b0);
      if (r.ops_vld) for (int k = 0; k < 3; k++)
        if (sv[k]) cg_f_ext_misc_i.sample(r.mn, f32_cls(src[k][31:0]), 1'b1);
    end
    // COV-024
    if (r.mn inside {I_FCVT_W_S, I_FCVT_WU_S, I_FCVT_L_S, I_FCVT_LU_S,
                     I_FCVT_S_W, I_FCVT_S_WU, I_FCVT_S_L, I_FCVT_S_LU, I_FMV_X_W, I_FMV_W_X}) begin
      bit         is_cvt, sgn;
      logic [3:0] bm;
      is_cvt = !(r.mn inside {I_FMV_X_W, I_FMV_W_X});
      sgn    = r.mn inside {I_FCVT_W_S, I_FCVT_L_S, I_FCVT_S_W, I_FCVT_S_L};
      bm     = r.ops_vld ? bnd_mask(r.mn, r.opa, r.result, r.fflags) : '0;
      cg_f_ext_conv_i.sample(r.mn, sgn, is_cvt, r.rm_eff, is_cvt, 0, 1'b0);
      for (int k = 0; k < 4; k++)
        if (bm[k]) cg_f_ext_conv_i.sample(r.mn, sgn, is_cvt, r.rm_eff, is_cvt, k, 1'b1);
    end
  endtask

  always `CVA6_COV_EDGE begin
    if (cif.rst_n)
      for (int i = 0; i < NCP; i++)
        if (cif.ret[i].valid && is_fp_mn(cif.ret[i].mn) && !is_dp_mn(cif.ret[i].mn))
          sample_rec(cif.ret[i]);
  end

endmodule
