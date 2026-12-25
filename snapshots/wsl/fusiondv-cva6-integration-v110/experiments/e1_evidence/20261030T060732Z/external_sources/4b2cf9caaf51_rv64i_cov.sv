// =============================================================================
// rv64i_cov.sv  -  COV-006 / COV-007  cg_rv64i_alu
// =============================================================================
`include "cva6_cov_defines.svh"
module rv64i_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(i)
  // SAMPLE: decoded mnemonic (raw word from commit_instr_i[i].ex.tval), source
  //         operand values captured at dispatch (fu_data_id_ex.operand_a/b),
  //         result = commit_stage_i.wdata_o[i].
  // The group is sampled once per *source operand* so that cp_operand_corner /
  // cross_opcode_operand see rs1 and rs2 independently; opcode / W-result bins
  // are idempotent across the two calls.
  // Compressed instructions are counted under their expanded opcode.
  // ---------------------------------------------------------------------------
  covergroup cg_rv64i_alu with function sample(rv_instr_e mn, int_cls_e ocls, bit ocls_v,
                                                int unsigned shamt, logic [63:0] res);
    `CVA6_CG_OPTS("cg_rv64i_alu")
    // ---- COV-006 ------------------------------------------------------------
    cp_opcode : coverpoint mn {
      bins LUI  = {I_LUI};  bins AUIPC = {I_AUIPC};
      bins ADDI = {I_ADDI}; bins SLTI  = {I_SLTI};  bins SLTIU = {I_SLTIU};
      bins XORI = {I_XORI}; bins ORI   = {I_ORI};   bins ANDI  = {I_ANDI};
      bins SLLI = {I_SLLI}; bins SRLI  = {I_SRLI};  bins SRAI  = {I_SRAI};
      bins ADD  = {I_ADD};  bins SUB   = {I_SUB};   bins SLL   = {I_SLL};
      bins SLT  = {I_SLT};  bins SLTU  = {I_SLTU};  bins XOR   = {I_XOR};
      bins SRL  = {I_SRL};  bins SRA   = {I_SRA};   bins OR    = {I_OR};
      bins AND  = {I_AND};
    }
    cp_operand_corner : coverpoint ocls iff (ocls_v) {
      bins zero        = {IC_ZERO};
      bins all_ones    = {IC_ALL_ONES};
      bins min_signed  = {IC_MIN_S};
      bins max_signed  = {IC_MAX_S};
      bins other_legal = {IC_ONE, IC_OTHER};
    }
    cp_shift_amt : coverpoint shamt iff (mn inside {I_SLLI, I_SRLI, I_SRAI, I_SLL, I_SRL, I_SRA}) {
      bins shamt0    = {0};
      bins shamt1    = {1};
      bins shamt_mid = {[2:62]};
      bins shamt_max = {63};
    }
    // legal/meaningful pairs only: LUI/AUIPC have no register source
    cross_opcode_operand : cross cp_opcode, cp_operand_corner {
      ignore_bins no_source = binsof(cp_opcode) intersect {I_LUI, I_AUIPC};
    }
    // ---- COV-007 ------------------------------------------------------------
    cp_w_opcode : coverpoint mn {
      bins ADDIW = {I_ADDIW}; bins SLLIW = {I_SLLIW}; bins SRLIW = {I_SRLIW};
      bins SRAIW = {I_SRAIW}; bins ADDW  = {I_ADDW};  bins SUBW  = {I_SUBW};
      bins SLLW  = {I_SLLW};  bins SRLW  = {I_SRLW};  bins SRAW  = {I_SRAW};
    }
    cp_w_result_bit31 : coverpoint res[31] iff (mn inside {[I_ADDIW:I_SRAW]}) {
      bins bit31_0 = {1'b0};
      bins bit31_1 = {1'b1};
    }
    cp_w_shift_amt : coverpoint shamt iff (mn inside {I_SLLIW, I_SRLIW, I_SRAIW, I_SLLW, I_SRLW, I_SRAW}) {
      bins shamt0    = {0};
      bins shamt1    = {1};
      bins shamt_mid = {[2:30]};
      bins shamt_max = {31};
    }
    cross_w_opcode_result_sign : cross cp_w_opcode, cp_w_result_bit31;
  endgroup

  cg_rv64i_alu cg_rv64i_alu_i = new();

  function automatic bit is_rv64i_alu(rv_instr_e m);
    return m inside {I_LUI, I_AUIPC, [I_ADDI:I_AND]};
  endfunction
  function automatic bit is_rtype(rv_instr_e m);
    return m inside {[I_ADD:I_AND], I_ADDW, I_SUBW, I_SLLW, I_SRLW, I_SRAW};
  endfunction

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t    r;
        int unsigned sh;
        bit          src_ok;
        r = cif.ret[i];
        if (r.valid && (is_rv64i_alu(r.mn) || r.mn inside {[I_ADDIW:I_SRAW]})) begin
          // shift amount: immediate (I-type / C.SLLI..) or rs2[5:0] / rs2[4:0]
          if (is_rtype(r.mn))
            sh = (r.mn inside {[I_ADDIW:I_SRAW]}) ? r.opb[4:0] : r.opb[5:0];
          else if (r.is_c)
            sh = int'(c_imm(r.raw[15:0], r.cmn));
          else
            sh = (r.mn inside {[I_ADDIW:I_SRAW]}) ? r.raw[24:20] : r.raw[25:20];
          // operand corners only for the RV64I (non-W) list with register sources
          src_ok = r.ops_vld && is_rv64i_alu(r.mn) && !(r.mn inside {I_LUI, I_AUIPC});
          cg_rv64i_alu_i.sample(r.mn, int_cls(r.opa), src_ok, sh, r.result);
          if (src_ok && is_rtype(r.mn))
            cg_rv64i_alu_i.sample(r.mn, int_cls(r.opb), 1'b1, sh, r.result);
        end
      end
    end
  end

endmodule
