// =============================================================================
// compressed_cov.sv  -  COV-031..033  cg_compressed
// =============================================================================
`include "cva6_cov_defines.svh"
module compressed_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [1:0] { CI_ZERO, CI_MIN, CI_MAX, CI_NONCORNER } cimm_e;
  typedef enum logic [1:0] { CR_COMPACT, CR_SP, CR_OTHER } creg_e;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(i) with commit_instr_i[i].is_compressed (C.EBREAK: TRAP)
  // SAMPLE: raw 16-bit code = commit_instr_i[i].ex.tval[15:0] (CVA6 decoder
  //         stores the compressed encoding there), PC, branch outcome from
  //         resolved_branch, previous retired instruction length.
  // ---------------------------------------------------------------------------
  covergroup cg_compressed with function sample(c_instr_e c, cimm_e ic, bit ic_v, creg_e rc,
                                                 bit taken, logic [1:0] trans, bit trans_v, bit pc1);
    `CVA6_CG_OPTS("cg_compressed")
    // ---- COV-031 ------------------------------------------------------------
    cp_c_mem_opcode : coverpoint c {
      bins c_lw   = {C_LW};   bins c_ld   = {C_LD};   bins c_sw   = {C_SW};   bins c_sd   = {C_SD};
      bins c_lwsp = {C_LWSP}; bins c_ldsp = {C_LDSP}; bins c_swsp = {C_SWSP}; bins c_sdsp = {C_SDSP};
    }
    cp_c_form : coverpoint c {
      bins compact_register = {C_LW, C_LD, C_SW, C_SD};
      bins SP_based         = {C_LWSP, C_LDSP, C_SWSP, C_SDSP};
    }
    // ---- COV-032 ------------------------------------------------------------
    cp_c_alu_opcode : coverpoint c {
      bins c_nop = {C_NOP}; bins c_addi = {C_ADDI}; bins c_addiw = {C_ADDIW}; bins c_li = {C_LI};
      bins c_lui = {C_LUI}; bins c_addi16sp = {C_ADDI16SP}; bins c_addi4spn = {C_ADDI4SPN};
      bins c_slli = {C_SLLI}; bins c_srli = {C_SRLI}; bins c_srai = {C_SRAI}; bins c_andi = {C_ANDI};
      bins c_mv = {C_MV}; bins c_add = {C_ADD}; bins c_sub = {C_SUB}; bins c_xor = {C_XOR};
      bins c_or = {C_OR}; bins c_and = {C_AND}; bins c_subw = {C_SUBW}; bins c_addw = {C_ADDW};
    }
    cp_c_imm_class : coverpoint ic iff (ic_v) {
      bins zero = {CI_ZERO}; bins min_legal = {CI_MIN}; bins max_legal = {CI_MAX}; bins non_corner_legal = {CI_NONCORNER};
    }
    cp_c_reg_class : coverpoint rc iff (c inside {C_NOP, C_ADDI, C_ADDIW, C_LI, C_LUI, C_ADDI16SP, C_ADDI4SPN, C_SLLI,
                                                   C_SRLI, C_SRAI, C_ANDI, C_MV, C_ADD, C_SUB, C_XOR, C_OR, C_AND,
                                                   C_SUBW, C_ADDW}) {
      bins compact_x8_to_x15 = {CR_COMPACT}; bins SP_x2 = {CR_SP}; bins other_legal_GPR = {CR_OTHER};
    }
    // "only legal opcode x class combinations counted"
    cross_c_alu_imm : cross cp_c_alu_opcode, cp_c_imm_class {
      ignore_bins reg_only  = binsof(cp_c_alu_opcode) intersect {C_MV, C_ADD, C_SUB, C_XOR, C_OR, C_AND, C_SUBW, C_ADDW};
      ignore_bins nz_imm    = binsof(cp_c_alu_opcode) intersect {C_ADDI4SPN, C_LUI, C_ADDI16SP, C_SLLI, C_SRLI, C_SRAI} &&
                              binsof(cp_c_imm_class.zero);
      ignore_bins nop_imm   = binsof(cp_c_alu_opcode) intersect {C_NOP} &&
                              binsof(cp_c_imm_class) intersect {CI_MIN, CI_MAX, CI_NONCORNER};
    }
    cross_c_alu_reg : cross cp_c_alu_opcode, cp_c_reg_class {
      ignore_bins compact_only = binsof(cp_c_alu_opcode) intersect {C_ADDI4SPN, C_SRLI, C_SRAI, C_ANDI, C_SUB, C_XOR,
                                                                    C_OR, C_AND, C_SUBW, C_ADDW} &&
                                 binsof(cp_c_reg_class) intersect {CR_SP, CR_OTHER};
      ignore_bins sp_only      = binsof(cp_c_alu_opcode) intersect {C_ADDI16SP} &&
                                 binsof(cp_c_reg_class) intersect {CR_COMPACT, CR_OTHER};
      ignore_bins nop_x0       = binsof(cp_c_alu_opcode) intersect {C_NOP} &&
                                 binsof(cp_c_reg_class) intersect {CR_COMPACT, CR_SP};
      ignore_bins lui_no_sp    = binsof(cp_c_alu_opcode) intersect {C_LUI} && binsof(cp_c_reg_class.SP_x2);
    }
    // ---- COV-033 ------------------------------------------------------------
    cp_c_ctrl_opcode : coverpoint c {
      bins c_j = {C_J}; bins c_jr = {C_JR}; bins c_jalr = {C_JALR};
      bins c_beqz = {C_BEQZ}; bins c_bnez = {C_BNEZ}; bins c_ebreak = {C_EBREAK};
    }
    cp_branch_outcome : coverpoint taken iff (c inside {C_BEQZ, C_BNEZ}) {
      bins taken = {1'b1}; bins not_taken = {1'b0};
    }
    cp_instr_len_transition : coverpoint trans iff (trans_v) {
      bins len16_to_16 = {2'b11};
      bins len16_to_32 = {2'b10};
      bins len32_to_16 = {2'b01};
    }
    cp_halfword_pc : coverpoint pc1 iff (c inside {C_J, C_JR, C_JALR, C_BEQZ, C_BNEZ, C_EBREAK}) {
      bins PC1_0 = {1'b0};
      bins PC1_1 = {1'b1};
    }
  endgroup

  cg_compressed cg_compressed_i = new();

  function automatic creg_e reg_cls(logic [4:0] r);
    if (r inside {[5'd8:5'd15]}) return CR_COMPACT;
    if (r == 5'd2)               return CR_SP;
    return CR_OTHER;
  endfunction

  bit prev_vld, prev_is_c;

  task automatic do_sample(cov_rec_t r, logic [1:0] tr, bit tr_v);
    cimm_e  ic;
    bit     ic_v, zl;
    longint v, mn, mx;
    ic   = CI_NONCORNER;
    ic_v = 1'b0;
    if (r.is_c && r.cmn inside {C_NOP, C_ADDI, C_ADDIW, C_LI, C_LUI, C_ADDI16SP, C_ADDI4SPN, C_SLLI, C_SRLI, C_SRAI, C_ANDI}) begin
      v = c_imm(r.raw[15:0], r.cmn);
      c_imm_range(r.cmn, mn, mx, zl);
      ic_v = 1'b1;
      if (v == 0)       ic = CI_ZERO;
      else if (v == mn) ic = CI_MIN;
      else if (v == mx) ic = CI_MAX;
      else              ic = CI_NONCORNER;
    end
    cg_compressed_i.sample(r.is_c ? r.cmn : C_NONE, ic, ic_v, reg_cls(r.rd), r.br_taken, tr, tr_v, r.pc[1]);
  endtask

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      prev_vld = 1'b0;
    end else begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid) begin
          do_sample(r, {prev_is_c, r.is_c}, prev_vld);
          prev_vld  = 1'b1;
          prev_is_c = r.is_c;
        end
      end
      // C.EBREAK never retires: observe it at TRAP (breakpoint / debug entry)
      if ((cif.trap.valid || cif.trap.to_debug) && cif.trap.rec.raw_vld && cif.trap.rec.is_c &&
          cif.trap.rec.cmn == C_EBREAK)
        do_sample(cif.trap.rec, 2'b00, 1'b0);
      if (cif.trap.valid || cif.dbg_req_taken) prev_vld = 1'b0;   // stream break
    end
  end

endmodule
