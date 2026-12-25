// =============================================================================
// extra_isa_cov.sv  -  COV-034..037  cg_extra_isa  (Zba, Zbb, Zbs, Zbc, Zicond, Zcb)
// =============================================================================
`include "cva6_cov_defines.svh"
module extra_isa_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [3:0] {
    EO_NONE, EO_CZERO_EQZ, EO_CZERO_NEZ,
    EO_C_LBU, EO_C_LHU, EO_C_LH, EO_C_SB, EO_C_SH,
    EO_C_ZEXT_B, EO_C_SEXT_B, EO_C_ZEXT_H, EO_C_SEXT_H, EO_C_ZEXT_W, EO_C_NOT, EO_C_MUL
  } extop_e;

  // ---------------------------------------------------------------------------
  // pulp-v1.0.0 cv64a6_imafdc_sv39: RVB=1 (Zba/Zbb/Zbc/Zbs in alu.sv),
  // ZiCondExtEn=1, RVZCB=1 (compressed_decoder.sv). Opcode lists = full
  // ratified RV64 sets, which is what this RTL decodes; replace with the
  // project-frozen list if it differs.
  // WHEN: RETIRE(i); SAMPLE: raw word -> exact opcode, rs1/rs2 values.
  // ---------------------------------------------------------------------------
  covergroup cg_extra_isa with function sample(rv_instr_e mn, int_cls_e ocls, bit ocls_v,
                                                bitpat_e bp, bit bp_v, bit is_zcb, extop_e eo,
                                                bit zz, bit zz_v);
    `CVA6_CG_OPTS("cg_extra_isa")
    // ---- COV-034 Zba --------------------------------------------------------
    cp_zba_opcode : coverpoint mn {
      bins ADD_UW = {I_ADD_UW}; bins SH1ADD = {I_SH1ADD}; bins SH2ADD = {I_SH2ADD}; bins SH3ADD = {I_SH3ADD};
      bins SH1ADD_UW = {I_SH1ADD_UW}; bins SH2ADD_UW = {I_SH2ADD_UW}; bins SH3ADD_UW = {I_SH3ADD_UW};
      bins SLLI_UW = {I_SLLI_UW};
    }
    cp_operand_corner : coverpoint ocls iff (ocls_v) {
      bins zero = {IC_ZERO}; bins all_ones = {IC_ALL_ONES}; bins min_signed = {IC_MIN_S};
      bins max_signed = {IC_MAX_S}; bins non_corner_legal = {IC_ONE, IC_OTHER};
    }
    // ---- COV-035 Zbb --------------------------------------------------------
    cp_zbb_opcode : coverpoint mn {
      bins ANDN = {I_ANDN}; bins ORN = {I_ORN}; bins XNOR = {I_XNOR};
      bins CLZ = {I_CLZ}; bins CLZW = {I_CLZW}; bins CTZ = {I_CTZ}; bins CTZW = {I_CTZW};
      bins CPOP = {I_CPOP}; bins CPOPW = {I_CPOPW};
      bins MAX = {I_MAX}; bins MAXU = {I_MAXU}; bins MIN = {I_MIN}; bins MINU = {I_MINU};
      bins SEXT_B = {I_SEXT_B}; bins SEXT_H = {I_SEXT_H}; bins ZEXT_H = {I_ZEXT_H};
      bins ROL = {I_ROL}; bins ROLW = {I_ROLW}; bins ROR = {I_ROR}; bins RORI = {I_RORI};
      bins RORIW = {I_RORIW}; bins RORW = {I_RORW}; bins ORC_B = {I_ORC_B}; bins REV8 = {I_REV8};
    }
    // ---- COV-036 Zbs / Zbc --------------------------------------------------
    cp_zbs_opcode : coverpoint mn {
      bins BCLR = {I_BCLR}; bins BCLRI = {I_BCLRI}; bins BEXT = {I_BEXT}; bins BEXTI = {I_BEXTI};
      bins BINV = {I_BINV}; bins BINVI = {I_BINVI}; bins BSET = {I_BSET}; bins BSETI = {I_BSETI};
    }
    cp_zbc_opcode : coverpoint mn {
      bins CLMUL = {I_CLMUL}; bins CLMULH = {I_CLMULH}; bins CLMULR = {I_CLMULR};
    }
    cp_bitpattern_class : coverpoint bp iff (bp_v) {
      bins zero = {BP_ZERO}; bins one = {BP_ONE}; bins all_ones = {BP_ALL_ONES};
      bins sparse_single_bit_set = {BP_SPARSE}; bins dense_single_bit_clear = {BP_DENSE};
      bins non_corner_legal = {BP_OTHER};
    }
    // ---- COV-037 Zicond / Zcb ----------------------------------------------
    cp_extension : coverpoint is_zcb iff (eo != EO_NONE) {
      bins Zicond = {1'b0};
      bins Zcb    = {1'b1};
    }
    cp_exact_opcode : coverpoint eo {
      bins CZERO_EQZ = {EO_CZERO_EQZ}; bins CZERO_NEZ = {EO_CZERO_NEZ};
      bins C_LBU = {EO_C_LBU}; bins C_LHU = {EO_C_LHU}; bins C_LH = {EO_C_LH};
      bins C_SB = {EO_C_SB}; bins C_SH = {EO_C_SH};
      bins C_ZEXT_B = {EO_C_ZEXT_B}; bins C_SEXT_B = {EO_C_SEXT_B};
      bins C_ZEXT_H = {EO_C_ZEXT_H}; bins C_SEXT_H = {EO_C_SEXT_H};
      bins C_ZEXT_W = {EO_C_ZEXT_W}; bins C_NOT = {EO_C_NOT}; bins C_MUL = {EO_C_MUL};
    }
    cp_operand_zero_class : coverpoint zz iff (zz_v) {
      bins zero    = {1'b1};
      bins nonzero = {1'b0};
    }
  endgroup

  cg_extra_isa cg_extra_isa_i = new();

  function automatic extop_e eo_of(cov_rec_t r);
    if (r.mn == I_CZERO_EQZ) return EO_CZERO_EQZ;
    if (r.mn == I_CZERO_NEZ) return EO_CZERO_NEZ;
    if (!r.is_c) return EO_NONE;
    case (r.cmn)
      C_LBU: return EO_C_LBU;  C_LHU: return EO_C_LHU;  C_LH: return EO_C_LH;
      C_SB:  return EO_C_SB;   C_SH:  return EO_C_SH;
      C_ZEXT_B: return EO_C_ZEXT_B; C_SEXT_B: return EO_C_SEXT_B;
      C_ZEXT_H: return EO_C_ZEXT_H; C_SEXT_H: return EO_C_SEXT_H;
      C_ZEXT_W: return EO_C_ZEXT_W; C_NOT: return EO_C_NOT; C_MUL: return EO_C_MUL;
      default: return EO_NONE;
    endcase
  endfunction

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        extop_e   eo;
        bit       zba, zbb, zbsc, two_src;
        r    = cif.ret[i];
        eo   = eo_of(r);
        zba  = r.mn inside {[I_ADD_UW:I_SLLI_UW]};
        zbb  = r.mn inside {[I_ANDN:I_REV8]};
        zbsc = r.mn inside {[I_BCLR:I_CLMULR]};
        if (r.valid && (zba || zbb || zbsc || eo != EO_NONE)) begin
          two_src = !(r.mn inside {I_SLLI_UW, I_CLZ, I_CLZW, I_CTZ, I_CTZW, I_CPOP, I_CPOPW, I_SEXT_B, I_SEXT_H,
                                   I_ZEXT_H, I_RORI, I_RORIW, I_ORC_B, I_REV8, I_BCLRI, I_BEXTI, I_BINVI, I_BSETI});
          cg_extra_isa_i.sample(r.mn, int_cls(r.opa), r.ops_vld && (zba || zbb),
                                bitpat(r.opa), r.ops_vld && zbsc,
                                r.is_c, eo, r.opb == '0, r.ops_vld && r.mn inside {I_CZERO_EQZ, I_CZERO_NEZ});
          if (r.ops_vld && two_src)
            cg_extra_isa_i.sample(r.mn, int_cls(r.opb), zba || zbb, bitpat(r.opb), zbsc,
                                  r.is_c, eo, r.opb == '0, 1'b0);
        end
      end
    end
  end

endmodule
