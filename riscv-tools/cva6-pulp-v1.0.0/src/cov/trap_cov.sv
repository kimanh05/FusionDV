// =============================================================================
// trap_cov.sv  -  COV-043/044 cg_trap_vector, COV-045/046 cg_trap_context
// =============================================================================
`include "cva6_cov_defines.svh"
module trap_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [1:0] { TC_MISMATCH, TC_BASE, TC_BASE_4XCAUSE } tchk_e;
  typedef enum logic [1:0] { CF_XEPC, CF_XCAUSE, CF_XTVAL } cfld_e;
  typedef enum logic [2:0] { TV_ZERO, TV_PC, TV_ENC, TV_VA, TV_OTHER } tvc_e;
  typedef enum logic [2:0] { DS_UEXC_M, DS_UEXC_S, DS_UIRQ_M, DS_UIRQ_S, DS_SECALL_M, DS_NONE } dscn_e;

  // ---------------------------------------------------------------------------
  // WHEN : TRAP = commit_stage_i.exception_o.valid (not in Debug Mode, not an
  //        EBREAK that enters Debug Mode).
  // Vector target: the PC of the first instruction that reaches commit after the
  //        trap (architectural handler PC) compared with BASE (Direct, or any
  //        exception) or BASE + 4*cause (Vectored interrupt). BASE/MODE are the
  //        pre-trap mtvec_q / stvec_q of the target privilege.
  //        pulp-v1.0.0 computes {base[63:8], cause, 2'b00} (mtvec is forced
  //        256B-aligned in Vectored mode, stvec is not): a handler PC equal to
  //        that value counts as PC_equals_BASE_plus_4xcause + DEV_044 report
  //        (+define+CVA6_COV_SPEC_STRICT: counted as target_mismatch).
  // Context: csr_regfile_i.{m,s}{epc,cause,tval}_q one cycle after the trap.
  // ---------------------------------------------------------------------------
  covergroup cg_trap_vector with function sample(bit to_s, bit is_irq, bit is_vect, logic [5:0] code, tchk_e tc);
    `CVA6_CG_OPTS("cg_trap_vector")
    // ---- COV-043 / COV-044 --------------------------------------------------
    cp_vector_csr : coverpoint to_s {
      bins mtvec = {1'b0};
      bins stvec = {1'b1};
    }
    cp_trap_kind : coverpoint is_irq {
      bins exception = {1'b0};
      bins interrupt = {1'b1};
    }
    // added: separates the Direct (COV-043) and Vectored (COV-044) obligations
    cp_vector_mode : coverpoint is_vect {
      bins Direct   = {1'b0};
      bins Vectored = {1'b1};
    }
    cp_cause : coverpoint code iff (is_vect && is_irq) {
      bins SSIP_1 = {6'd1}; bins MSIP_3 = {6'd3}; bins STIP_5 = {6'd5};
      bins MTIP_7 = {6'd7}; bins SEIP_9 = {6'd9}; bins MEIP_11 = {6'd11};
    }
    cp_target_check : coverpoint tc {
      bins        PC_equals_BASE              = {TC_BASE};
      bins        PC_equals_BASE_plus_4xcause = {TC_BASE_4XCAUSE};
      ignore_bins target_mismatch             = {TC_MISMATCH};   // checker FAIL
    }
    cross_vector_mode_csr_kind : cross cp_vector_mode, cp_vector_csr, cp_trap_kind;
    cross_vectored_csr_cause   : cross cp_vector_csr, cp_cause {
      // NA: M-level interrupts cannot be delegated (mideleg mask = SSIP|STIP|SEIP)
      `CVA6_COV_NA_BINS m_irq_to_stvec = binsof(cp_vector_csr.stvec) && binsof(cp_cause) intersect {6'd3, 6'd7, 6'd11};
    }
    cross_mode_target_check    : cross cp_vector_mode, cp_target_check;
  endgroup

  covergroup cg_trap_context with function sample(riscv::priv_lvl_t tp, cfld_e fld, bit fld_v,
                                                   tvc_e tvc, bit tvc_v,
                                                   int scr, bit scr_is_s, bit scr_v,
                                                   dscn_e ds);
    `CVA6_CG_OPTS("cg_trap_context")
    // ---- COV-045 ------------------------------------------------------------
    cp_target_priv : coverpoint tp iff (fld_v) {
      bins M = {riscv::PRIV_LVL_M};
      bins S = {riscv::PRIV_LVL_S};
    }
    cp_context_field : coverpoint fld iff (fld_v) {
      bins xepc = {CF_XEPC}; bins xcause = {CF_XCAUSE}; bins xtval = {CF_XTVAL};
    }
    cross_target_priv_context_field : cross cp_target_priv, cp_context_field;
    cp_tval_payload_class : coverpoint tvc iff (tvc_v) {
      bins zero = {TV_ZERO}; bins PC = {TV_PC}; bins instruction_encoding = {TV_ENC}; bins faulting_VA = {TV_VA};
    }
    cp_scratch_pattern : coverpoint scr iff (scr_v) {
      bins pattern_0x0                  = {0};
      bins pattern_0xFFFFFFFFFFFFFFFF   = {1};
      bins walking_1_each_writable_bit[] = {[2:65]};
    }
    cp_scratch_csr : coverpoint scr_is_s iff (scr_v) {
      bins mscratch = {1'b0};
      bins sscratch = {1'b1};
    }
    cross_scratch_csr_pattern : cross cp_scratch_csr, cp_scratch_pattern;
    // ---- COV-046 ------------------------------------------------------------
    cp_delegation_scenario : coverpoint ds {
      bins U_exception_not_delegated_to_M                = {DS_UEXC_M};
      bins U_exception_delegated_to_S                    = {DS_UEXC_S};
      bins U_interrupt_not_delegated_to_M_or_higher_path = {DS_UIRQ_M};
      bins U_interrupt_delegated_to_S                    = {DS_UIRQ_S};
      bins S_ECALL_cause9_forced_to_M                    = {DS_SECALL_M};
    }
  endgroup

  cg_trap_vector  cg_trap_vector_i  = new();
  cg_trap_context cg_trap_context_i = new();

  // ---- pending trap (context resolved next cycle, vector at next commit) ----
  bit          ctx_v, vec_v;
  cov_trap_t   pt;          // the trap
  logic [63:0] exp_pc, exp_rtl;
  bit          vec_to_s, vec_vect;

  function automatic tvc_e tval_class(cov_trap_t t, logic [63:0] tv);
    logic [63:0] enc;
    enc = t.rec.is_c ? {48'd0, t.rec.raw[15:0]} : {32'd0, t.rec.raw};
    if (tv == '0) return TV_ZERO;
    if (!t.is_irq && t.cause inside {64'd0, 64'd1, 64'd4, 64'd5, 64'd6, 64'd7, 64'd12, 64'd13, 64'd15} &&
        tv == t.tval) return TV_VA;
    if (t.rec.raw_vld && tv == enc) return TV_ENC;
    if (tv == t.rec.pc) return TV_PC;
    return TV_OTHER;
  endfunction

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      ctx_v = 1'b0;
      vec_v = 1'b0;
    end else begin
      // ------------------------------------------------ vector target check
      if (vec_v && (cif.ret[0].valid || cif.trap.valid || cif.dbg_req_taken)) begin
        logic [63:0] hpc;
        tchk_e       tc;
        hpc = cif.ret[0].valid ? cif.ret[0].pc : cif.trap.rec.pc;
        if (hpc == exp_pc)                tc = (vec_vect && pt.is_irq) ? TC_BASE_4XCAUSE : TC_BASE;
        else if (vec_vect && pt.is_irq && hpc == exp_rtl) begin
          // pulp-v1.0.0 replaces base[7:2] by the cause instead of adding 4*cause;
          // only differs when the (stvec) base is not 256-byte aligned.
          dev_note(DEV_044_VECTOR_OFFSET_OR,
                   $sformatf("%s vectored irq %0d: handler pc=0x%0h, base+4*cause=0x%0h",
                             vec_to_s ? "stvec" : "mtvec", pt.code, hpc, exp_pc));
          tc = SPEC_STRICT ? TC_MISMATCH : TC_BASE_4XCAUSE;
        end
        else                              tc = TC_MISMATCH;
        cg_trap_vector_i.sample(vec_to_s, pt.is_irq, vec_vect, pt.code, tc);
        vec_v = 1'b0;
      end
      // ------------------------------------------------ context (post state)
      if (ctx_v) begin
        bit          to_s;
        logic [63:0] epc, cause, tval;
        to_s  = (cif.st.priv == riscv::PRIV_LVL_S);
        epc   = to_s ? cif.st.sepc   : cif.st.mepc;
        cause = to_s ? cif.st.scause : cif.st.mcause;
        tval  = to_s ? cif.st.stval  : cif.st.mtval;
        if (epc   == pt.rec.pc) cg_trap_context_i.sample(cif.st.priv, CF_XEPC,   1'b1, TV_OTHER, 1'b0, 0, 1'b0, 1'b0, DS_NONE);
        if (cause == pt.cause)  cg_trap_context_i.sample(cif.st.priv, CF_XCAUSE, 1'b1, TV_OTHER, 1'b0, 0, 1'b0, 1'b0, DS_NONE);
        if (tval_class(pt, tval) != TV_OTHER)
          cg_trap_context_i.sample(cif.st.priv, CF_XTVAL, 1'b1, tval_class(pt, tval), 1'b1, 0, 1'b0, 1'b0, DS_NONE);
        // delegation scenario (observed destination)
        begin
          dscn_e ds;
          ds = DS_NONE;
          if (pt.pre_priv == riscv::PRIV_LVL_U)
            ds = pt.is_irq ? (to_s ? DS_UIRQ_S : DS_UIRQ_M) : (to_s ? DS_UEXC_S : DS_UEXC_M);
          if (pt.pre_priv == riscv::PRIV_LVL_S && !pt.is_irq && pt.cause == riscv::ENV_CALL_SMODE &&
              cif.st.priv == riscv::PRIV_LVL_M)
            ds = DS_SECALL_M;
          if (ds != DS_NONE)
            cg_trap_context_i.sample(cif.st.priv, CF_XEPC, 1'b0, TV_OTHER, 1'b0, 0, 1'b0, 1'b0, ds);
        end
        ctx_v = 1'b0;
      end
      // ------------------------------------------------ scratch CSR writes
      if (cif.csr.valid && !cif.csr.illegal && cif.csr.kind != CK_READ &&
          cif.csr.addr inside {12'h340, 12'h140})
        cg_trap_context_i.sample(riscv::PRIV_LVL_M, CF_XEPC, 1'b0, TV_OTHER, 1'b0,
                                 walk_code(cif.csr.wval, 64), cif.csr.addr == 12'h140, 1'b1, DS_NONE);
      // ------------------------------------------------ capture new trap
      if (cif.trap.valid && !cif.trap.in_dbg && !cif.trap.to_debug) begin
        logic [63:0] tvec;
        pt       = cif.trap;
        vec_to_s = (cif.trap.tgt_priv == riscv::PRIV_LVL_S);
        tvec     = vec_to_s ? cif.st.stvec : cif.st.mtvec;
        vec_vect = tvec[0];
        exp_pc   = {tvec[63:2], 2'b00};
        exp_rtl  = exp_pc;
        if (vec_vect && cif.trap.is_irq) begin
          exp_pc  = exp_pc + {cif.trap.code, 2'b00};
          exp_rtl = {tvec[63:8], cif.trap.code, 2'b00};   // csr_regfile trap_vector_base_o[7:2] = cause
        end
        ctx_v    = 1'b1;
        vec_v    = 1'b1;
      end
    end
  end

endmodule
