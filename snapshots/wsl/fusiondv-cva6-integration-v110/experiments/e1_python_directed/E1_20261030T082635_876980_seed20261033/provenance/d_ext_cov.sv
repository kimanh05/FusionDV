// =============================================================================
// d_ext_cov.sv  -  COV-025..029  double-precision (.D)
//   cg_d_ext_mem, cg_d_ext_arith, cg_d_ext_fma, cg_d_ext_misc, cg_d_ext_conv
// =============================================================================
`include "cva6_cov_defines.svh"
module d_ext_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // Sampling identical to f_ext_cov.sv (see header there), FP64 payloads.

  // ---- COV-025 / FL-019 -----------------------------------------------------
  covergroup cg_d_ext_mem with function sample(rv_instr_e mn, logic [63:0] v);
    `CVA6_CG_OPTS("cg_d_ext_mem")
    cp_d_mem_opcode : coverpoint mn {
      bins FLD = {I_FLD};
      bins FSD = {I_FSD};
    }
    cp_f64_value_class : coverpoint v iff (mn inside {I_FLD, I_FSD}) {
      bins pos_zero = {64'h0000_0000_0000_0000};
      bins neg_zero = {64'h8000_0000_0000_0000};
      bins pos_one  = {64'h3FF0_0000_0000_0000};
      bins neg_one  = {64'hBFF0_0000_0000_0000};
      bins pos_inf  = {64'h7FF0_0000_0000_0000};
      bins neg_inf  = {64'hFFF0_0000_0000_0000};
      bins qnan     = {64'h7FF8_0000_0000_0001};
      bins snan     = {64'h7FF0_0000_0000_0001};
    }
  endgroup

  // ---- COV-026 / FL-020 -----------------------------------------------------
  covergroup cg_d_ext_arith with function sample(rv_instr_e mn, logic [2:0] rm, fp_cls_e cls, bit cls_v, logic [4:0] ff);
    `CVA6_CG_OPTS("cg_d_ext_arith")
    cp_d_arith_opcode : coverpoint mn {
      bins FADD_D = {I_FADD_D}; bins FSUB_D = {I_FSUB_D}; bins FMUL_D = {I_FMUL_D};
      bins FDIV_D = {I_FDIV_D}; bins FSQRT_D = {I_FSQRT_D};
    }
    cp_rounding_mode : coverpoint rm iff (mn inside {[I_FADD_D:I_FSQRT_D]}) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    cp_f64_value_class : coverpoint cls iff (cls_v) {
      bins pos_zero = {FC_POS_ZERO}; bins neg_zero = {FC_NEG_ZERO};
      bins pos_one  = {FC_POS_ONE};  bins neg_one  = {FC_NEG_ONE};
      bins pos_inf  = {FC_POS_INF};  bins neg_inf  = {FC_NEG_INF};
      bins qnan     = {FC_QNAN};     bins snan     = {FC_SNAN};
      bins smallest_subnormal = {FC_SUBN_MIN};
    }
    cp_fflag : coverpoint ff iff (mn inside {[I_FADD_D:I_FSQRT_D]}) {
      wildcard bins NV = {5'b1????};
      wildcard bins DZ = {5'b?1???};
      wildcard bins OF = {5'b??1??};
      wildcard bins UF = {5'b???1?};
      wildcard bins NX = {5'b????1};
      bins          none = {5'b00000};
    }
  endgroup

  // ---- COV-027 / FL-021 -----------------------------------------------------
  covergroup cg_d_ext_fma with function sample(rv_instr_e mn, logic [2:0] rm, bit disc);
    `CVA6_CG_OPTS("cg_d_ext_fma")
    cp_d_fma_opcode : coverpoint mn {
      bins FMADD_D = {I_FMADD_D}; bins FMSUB_D = {I_FMSUB_D};
      bins FNMSUB_D = {I_FNMSUB_D}; bins FNMADD_D = {I_FNMADD_D};
    }
    cp_rounding_mode : coverpoint rm iff (mn inside {[I_FMADD_D:I_FNMADD_D]}) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    cp_fused_discriminator : coverpoint disc iff (mn inside {[I_FMADD_D:I_FNMADD_D]}) {
      bins case_where_fused_result_differs_from_mul_then_add = {1'b1};
    }
  endgroup

  // ---- COV-028 / FL-022 -----------------------------------------------------
  covergroup cg_d_ext_misc with function sample(rv_instr_e mn, fp_cls_e cls, bit cls_v);
    `CVA6_CG_OPTS("cg_d_ext_misc")
    cp_d_misc_opcode : coverpoint mn {
      bins FEQ_D = {I_FEQ_D}; bins FLT_D = {I_FLT_D}; bins FLE_D = {I_FLE_D};
      bins FCLASS_D = {I_FCLASS_D}; bins FMIN_D = {I_FMIN_D}; bins FMAX_D = {I_FMAX_D};
      bins FSGNJ_D = {I_FSGNJ_D}; bins FSGNJN_D = {I_FSGNJN_D}; bins FSGNJX_D = {I_FSGNJX_D};
    }
    cp_f64_special_class : coverpoint cls iff (cls_v) {
      bins pos_zero = {FC_POS_ZERO}; bins neg_zero = {FC_NEG_ZERO};
      bins pos_inf  = {FC_POS_INF};  bins neg_inf  = {FC_NEG_INF};
      bins qnan     = {FC_QNAN};     bins snan     = {FC_SNAN};
      bins finite_nonzero = {FC_POS_ONE, FC_NEG_ONE, FC_SUBN_MIN, FC_SUBN_OTHER, FC_NORM_OTHER};
    }
  endgroup

  // ---- COV-029 / FL-023 -----------------------------------------------------
  covergroup cg_d_ext_conv with function sample(rv_instr_e mn, bit sgn, bit sgn_v, logic [2:0] rm, bit rm_v,
                                                 int unsigned bnd, bit bnd_v);
    `CVA6_CG_OPTS("cg_d_ext_conv")
    cp_d_conv_opcode : coverpoint mn {
      bins FCVT_W_D  = {I_FCVT_W_D};  bins FCVT_WU_D = {I_FCVT_WU_D};
      bins FCVT_L_D  = {I_FCVT_L_D};  bins FCVT_LU_D = {I_FCVT_LU_D};
      bins FCVT_D_W  = {I_FCVT_D_W};  bins FCVT_D_WU = {I_FCVT_D_WU};
      bins FCVT_D_L  = {I_FCVT_D_L};  bins FCVT_D_LU = {I_FCVT_D_LU};
      bins FCVT_S_D  = {I_FCVT_S_D};  bins FCVT_D_S  = {I_FCVT_D_S};
      bins FMV_X_D   = {I_FMV_X_D};   bins FMV_D_X   = {I_FMV_D_X};
    }
    cp_int_signedness : coverpoint sgn iff (sgn_v) {
      bins signed_int   = {1'b1};
      bins unsigned_int = {1'b0};
    }
    // rounding-sensitive only: D->int, L/LU->D, S.D  (W/WU->D and D.S are exact)
    cp_rounding_mode : coverpoint rm iff (rm_v) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    cp_boundary_class : coverpoint bnd iff (bnd_v) {
      bins zero                        = {0};
      bins min_in_range                = {1};
      bins max_in_range                = {2};
      bins just_below_min_or_above_max = {3};
    }
    cross_conv_opcode_boundary : cross cp_d_conv_opcode, cp_boundary_class {
      ignore_bins no_int  = binsof(cp_d_conv_opcode) intersect {I_FMV_X_D, I_FMV_D_X, I_FCVT_S_D, I_FCVT_D_S};
      ignore_bins i2f_oor = binsof(cp_d_conv_opcode) intersect {I_FCVT_D_W, I_FCVT_D_WU, I_FCVT_D_L, I_FCVT_D_LU} &&
                            binsof(cp_boundary_class.just_below_min_or_above_max);
    }
  endgroup

  cg_d_ext_mem   cg_d_ext_mem_i   = new();
  cg_d_ext_arith cg_d_ext_arith_i = new();
  cg_d_ext_fma   cg_d_ext_fma_i   = new();
  cg_d_ext_misc  cg_d_ext_misc_i  = new();
  cg_d_ext_conv  cg_d_ext_conv_i  = new();

  function automatic bit fma_disc_d(rv_instr_e mn, logic [63:0] a, logic [63:0] b, logic [63:0] c, logic [63:0] res);
    real p, u;
    if (is_nan64(a) || is_nan64(b) || is_nan64(c) || is_nan64(res)) return 1'b0;
    p = $bitstoreal(a) * $bitstoreal(b);              // product rounded once to FP64
    case (mn)
      I_FMADD_D:  u =  p + $bitstoreal(c);
      I_FMSUB_D:  u =  p - $bitstoreal(c);
      I_FNMSUB_D: u = -p + $bitstoreal(c);
      default:    u = -p - $bitstoreal(c);
    endcase
    return $realtobits(u) != res;
  endfunction

  function automatic logic [3:0] bnd_mask(rv_instr_e mn, logic [63:0] src, logic [63:0] res, logic [4:0] ff);
    logic [3:0] m; m = '0;
    case (mn)
      I_FCVT_W_D, I_FCVT_WU_D, I_FCVT_L_D, I_FCVT_LU_D: begin
        if (is_nan64(src)) return '0;
        if (src[62:0] == '0) begin m[0] = 1'b1; return m; end
        if (ff[4])           begin m[3] = 1'b1; return m; end
        case (mn)
          I_FCVT_W_D:  begin m[1] = (res == 64'hFFFF_FFFF_8000_0000); m[2] = (res == 64'h0000_0000_7FFF_FFFF); end
          I_FCVT_WU_D: begin m[1] = (res == 64'h0);                   m[2] = (res == 64'hFFFF_FFFF_FFFF_FFFF); end
          I_FCVT_L_D:  begin m[1] = (res == 64'h8000_0000_0000_0000); m[2] = (res == 64'h7FFF_FFFF_FFFF_FFFF); end
          default:     begin m[1] = (res == 64'h0);                   m[2] = (res == 64'hFFFF_FFFF_FFFF_FFFF); end
        endcase
      end
      I_FCVT_D_W:  begin m[0] = (src[31:0] == 0); m[1] = (src[31:0] == 32'h8000_0000); m[2] = (src[31:0] == 32'h7FFF_FFFF); end
      I_FCVT_D_WU: begin m[0] = (src[31:0] == 0); m[1] = (src[31:0] == 0);             m[2] = (src[31:0] == 32'hFFFF_FFFF); end
      I_FCVT_D_L:  begin m[0] = (src == 0); m[1] = (src == 64'h8000_0000_0000_0000); m[2] = (src == 64'h7FFF_FFFF_FFFF_FFFF); end
      I_FCVT_D_LU: begin m[0] = (src == 0); m[1] = (src == 0); m[2] = (src == 64'hFFFF_FFFF_FFFF_FFFF); end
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
    // COV-025 (C.FLD/C.FLDSP/C.FSD/C.FSDSP counted as FLD/FSD)
    if (r.mn == I_FLD) cg_d_ext_mem_i.sample(r.mn, r.result);
    if (r.mn == I_FSD && r.ops_vld) cg_d_ext_mem_i.sample(r.mn, r.opb);
    // COV-026
    if (r.mn inside {[I_FADD_D:I_FSQRT_D]}) begin
      cg_d_ext_arith_i.sample(r.mn, r.rm_eff, FC_NORM_OTHER, 1'b0, r.fflags);
      if (r.ops_vld) for (int k = 0; k < 3; k++)
        if (sv[k]) cg_d_ext_arith_i.sample(r.mn, r.rm_eff, f64_cls(src[k]), 1'b1, r.fflags);
    end
    // COV-027
    if (r.mn inside {[I_FMADD_D:I_FNMADD_D]})
      cg_d_ext_fma_i.sample(r.mn, r.rm_eff,
                            r.ops_vld && r.rm_eff == 3'd0 && fma_disc_d(r.mn, r.opa, r.opb, r.imm, r.result));
    // COV-028
    if (r.mn inside {I_FEQ_D, I_FLT_D, I_FLE_D, I_FCLASS_D, I_FMIN_D, I_FMAX_D, I_FSGNJ_D, I_FSGNJN_D, I_FSGNJX_D}) begin
      cg_d_ext_misc_i.sample(r.mn, FC_NORM_OTHER, 1'b0);
      if (r.ops_vld) for (int k = 0; k < 3; k++)
        if (sv[k]) cg_d_ext_misc_i.sample(r.mn, f64_cls(src[k]), 1'b1);
    end
    // COV-029
    if (r.mn inside {I_FCVT_W_D, I_FCVT_WU_D, I_FCVT_L_D, I_FCVT_LU_D, I_FCVT_D_W, I_FCVT_D_WU,
                     I_FCVT_D_L, I_FCVT_D_LU, I_FCVT_S_D, I_FCVT_D_S, I_FMV_X_D, I_FMV_D_X}) begin
      bit         is_int, sgn, rm_s;
      logic [3:0] bm;
      is_int = r.mn inside {I_FCVT_W_D, I_FCVT_WU_D, I_FCVT_L_D, I_FCVT_LU_D, I_FCVT_D_W, I_FCVT_D_WU, I_FCVT_D_L, I_FCVT_D_LU};
      sgn    = r.mn inside {I_FCVT_W_D, I_FCVT_L_D, I_FCVT_D_W, I_FCVT_D_L};
      rm_s   = r.mn inside {I_FCVT_W_D, I_FCVT_WU_D, I_FCVT_L_D, I_FCVT_LU_D, I_FCVT_D_L, I_FCVT_D_LU, I_FCVT_S_D};
      bm     = r.ops_vld ? bnd_mask(r.mn, r.opa, r.result, r.fflags) : '0;
      cg_d_ext_conv_i.sample(r.mn, sgn, is_int, r.rm_eff, rm_s, 0, 1'b0);
      for (int k = 0; k < 4; k++)
        if (bm[k]) cg_d_ext_conv_i.sample(r.mn, sgn, is_int, r.rm_eff, rm_s, k, 1'b1);
    end
  endtask

  always `CVA6_COV_EDGE begin
    if (cif.rst_n)
      for (int i = 0; i < NCP; i++)
        if (cif.ret[i].valid && is_dp_mn(cif.ret[i].mn))
          sample_rec(cif.ret[i]);
  end

endmodule
