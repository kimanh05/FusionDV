// =============================================================================
// debug_cov.sv  -  COV-081..084  cg_debug
// =============================================================================
`include "cva6_cov_defines.svh"
module debug_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [3:0] {
    EB_M_EN, EB_M_DIS, EB_S_EN, EB_S_DIS, EB_U_EN, EB_U_DIS, EB_NONE
  } ebscn_e;
  typedef enum logic [1:0] { SS_DPC_DCSR_ONLY, SS_TRAP_CSR_UNCHANGED, SS_NONE } ssck_e;
  typedef enum logic [3:0] {
    DC_DCSR_RD, DC_DCSR_WR, DC_DPC_RW, DC_DSCR0_RW, DC_DSCR1_RW, DC_PRV2_RB_M, DC_XDBGVER4,
    DC_N_DCSR_ILL, DC_N_DPC_ILL, DC_N_DSCR_ILL, DC_NONE
  } dcscn_e;
  typedef enum logic [2:0] { DR_N_RD_F, DR_N_WR_F, DR_N_X_F, DR_D_RD_OK, DR_D_WR_OK, DR_D_X_OK, DR_NONE } drscn_e;

  // ---------------------------------------------------------------------------
  // Entry  : rising edge of csr_regfile_i.debug_mode_o; source from dcsr_q.cause
  //          (1 ebreak, 3 haltreq, 4 step) and prior priv from dcsr_q.prv (both
  //          sampled in the first Debug-Mode cycle).
  // EBREAK : TRAP cause 3 outside Debug Mode, classified by priv and
  //          dcsr.ebreak{m,s,u}; saved state compared one cycle later.
  // DRET   : RETIRE of DRET; the first PC committed afterwards == dpc_q.
  // Debug region = cva6_cov_pkg::DEBUG_BASE/DEBUG_SIZE (DmBaseAddress window).
  // ---------------------------------------------------------------------------
  covergroup cg_debug with function sample(logic [2:0] esrc, riscv::priv_lvl_t eprv, bit ent_v,
                                            ebscn_e eb, ssck_e ss, dcscn_e dc, drscn_e dr, bit dret_ok);
    `CVA6_CG_OPTS("cg_debug")
    // ---- COV-081 ------------------------------------------------------------
    cp_debug_entry_source : coverpoint esrc iff (ent_v) {
      bins external_halt = {3'd3}; bins EBREAK = {3'd1}; bins single_step = {3'd4};
    }
    cp_prior_priv : coverpoint eprv iff (ent_v) {
      bins M = {riscv::PRIV_LVL_M}; bins S = {riscv::PRIV_LVL_S}; bins U = {riscv::PRIV_LVL_U};
    }
    cross_debug_entry_source_prior_priv : cross cp_debug_entry_source, cp_prior_priv;
    // ---- COV-082 ------------------------------------------------------------
    cp_ebreak_event_scenario : coverpoint eb {
      bins M_EBREAK_enabled_enterDebug       = {EB_M_EN};
      bins M_EBREAK_disabled_normalBreakpoint = {EB_M_DIS};
      bins S_EBREAK_enabled_enterDebug       = {EB_S_EN};
      bins S_EBREAK_disabled_normalBreakpoint = {EB_S_DIS};
      bins U_EBREAK_enabled_enterDebug       = {EB_U_EN};
      bins U_EBREAK_disabled_normalBreakpoint = {EB_U_DIS};
    }
    cp_saved_state_check : coverpoint ss {
      bins debug_entry_changes_dpc_dcsr_only      = {SS_DPC_DCSR_ONLY};
      bins normal_trap_CSR_unchanged_on_debug_entry = {SS_TRAP_CSR_UNCHANGED};
    }
    // ---- COV-083 ------------------------------------------------------------
    cp_debug_csr_scenario : coverpoint dc {
      bins dcsr_Debug_read       = {DC_DCSR_RD};
      bins dcsr_Debug_write      = {DC_DCSR_WR};
      bins dpc_Debug_readwrite   = {DC_DPC_RW};
      bins dscratch0_Debug_readwrite = {DC_DSCR0_RW};
      bins dscratch1_Debug_readwrite = {DC_DSCR1_RW};
      bins dcsr_prv2_write_readback_M = {DC_PRV2_RB_M};
      bins dcsr_xdebugver_read4  = {DC_XDBGVER4};
      bins normal_mode_dcsr_access_IllegalInstruction     = {DC_N_DCSR_ILL};
      bins normal_mode_dpc_access_IllegalInstruction      = {DC_N_DPC_ILL};
      bins normal_mode_dscratch_access_IllegalInstruction = {DC_N_DSCR_ILL};
    }
    // ---- COV-084 ------------------------------------------------------------
    cp_debug_region_scenario : coverpoint dr {
      bins normal_mode_read_fault   = {DR_N_RD_F};
      bins normal_mode_write_fault  = {DR_N_WR_F};
      bins normal_mode_fetch_fault  = {DR_N_X_F};
      bins Debug_mode_read_allowed  = {DR_D_RD_OK};
      bins Debug_mode_write_allowed = {DR_D_WR_OK};
      bins Debug_mode_fetch_allowed_if_region_attribute_allows = {DR_D_X_OK};
    }
    cp_dret_resume : coverpoint dret_ok {
      bins resume_at_programmed_dpc = {1'b1};
    }
  endgroup

  cg_debug cg_debug_i = new();

  task automatic s(logic [2:0] esrc = 0, riscv::priv_lvl_t eprv = riscv::PRIV_LVL_M, bit ent_v = 0,
                   ebscn_e eb = EB_NONE, ssck_e ss = SS_NONE, dcscn_e dc = DC_NONE, drscn_e dr = DR_NONE, bit dret_ok = 0);
    cg_debug_i.sample(esrc, eprv, ent_v, eb, ss, dc, dr, dret_ok);
  endtask

  bit          dbg_q;
  bit          eb_pend;   logic [63:0] eb_pc, eb_mepc, eb_mcause, eb_mtval; riscv::mstatus_rv_t eb_mstatus;
  bit          prv2_pend;
  bit          dret_pend; logic [63:0] dret_dpc;

  function automatic bit in_dbg_region(logic [63:0] a);
    return a >= DEBUG_BASE && a < DEBUG_BASE + DEBUG_SIZE;
  endfunction

  // Normal-mode accesses: spec/matrix require an access fault. pulp-v1.0.0 has
  // no Debug-region protection, so an access that is performed (fetch: retired
  // or trapped for a non-fetch reason; data: retired) hits the *_fault bin as
  // "scenario exercised" and is reported as DEV_084 (SPEC_STRICT: fault only).
  task automatic region(cov_rec_t r, bit trapped, logic [63:0] cause);
    // fetch (PA == PC only when fetch translation is off)
    if (in_dbg_region(r.pc) && (r.dbg || !cif.st.en_xlat)) begin
      if (!r.dbg) begin
        if (trapped && cause == riscv::INSTR_ACCESS_FAULT) s(.dr(DR_N_X_F));
        else if (!trapped || !(cause inside {riscv::INSTR_PAGE_FAULT, riscv::INSTR_ADDR_MISALIGNED})) begin
          dev_note(DEV_084_DEBUG_REGION_UNPROTECTED,
                   $sformatf("normal-mode fetch @pc=0x%0h in Debug region not faulted", r.pc));
          if (!SPEC_STRICT) s(.dr(DR_N_X_F));
        end
      end
      if (r.dbg && !trapped) s(.dr(DR_D_X_OK));
    end
    // data
    if (r.raw_vld && r.ops_vld && is_mem(r.mn) && !r.ldst_xlat &&
        in_dbg_region(is_atomic(r.mn) ? r.opa : r.vaddr)) begin
      bit ld;
      ld = is_any_load(r.mn);
      if (!r.dbg) begin
        if (trapped && cause inside {riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT})
          s(.dr(ld ? DR_N_RD_F : DR_N_WR_F));
        else if (!trapped) begin
          dev_note(DEV_084_DEBUG_REGION_UNPROTECTED,
                   $sformatf("normal-mode %s @pc=0x%0h addr=0x%0h in Debug region not faulted",
                             r.mn.name(), r.pc, is_atomic(r.mn) ? r.opa : r.vaddr));
          if (!SPEC_STRICT) s(.dr(ld ? DR_N_RD_F : DR_N_WR_F));
        end
      end
      if (r.dbg && !trapped) s(.dr(ld ? DR_D_RD_OK : DR_D_WR_OK));
    end
  endtask

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      dbg_q = 1'b0; eb_pend = 1'b0; prv2_pend = 1'b0; dret_pend = 1'b0;
    end else begin
      cov_csr_t c;
      c = cif.csr;
      // ------------------------------------------------ entry (first cycle in D)
      if (cif.st.dbg && !dbg_q)
        s(.esrc(cif.st.dcsr.cause), .eprv(cif.st.dcsr.prv), .ent_v(1'b1));
      // ------------------------------------------------ EBREAK saved state
      if (eb_pend) begin
        if (cif.st.dpc == eb_pc && cif.st.dcsr.cause == 3'd1) s(.ss(SS_DPC_DCSR_ONLY));
        if (cif.st.mepc == eb_mepc && cif.st.mcause == eb_mcause && cif.st.mtval == eb_mtval &&
            cif.st.mstatus == eb_mstatus)
          s(.ss(SS_TRAP_CSR_UNCHANGED));
        else begin
          // pulp-v1.0.0 runs the normal trap update before entering Debug Mode
          dev_note(DEV_082_EBREAK_DEBUG_TRAP_CSR,
                   $sformatf("EBREAK @pc=0x%0h entered Debug: mepc 0x%0h->0x%0h mcause 0x%0h->0x%0h mtval 0x%0h->0x%0h",
                             eb_pc, eb_mepc, cif.st.mepc, eb_mcause, cif.st.mcause, eb_mtval, cif.st.mtval));
          if (!SPEC_STRICT) s(.ss(SS_TRAP_CSR_UNCHANGED));
        end
        eb_pend = 1'b0;
      end
      if (cif.trap.valid || cif.trap.to_debug) begin
        if (!cif.trap.in_dbg && !cif.trap.is_irq && cif.trap.cause == riscv::BREAKPOINT) begin
          ebscn_e e;
          case (cif.trap.pre_priv)
            riscv::PRIV_LVL_M: e = cif.trap.to_debug ? EB_M_EN : EB_M_DIS;
            riscv::PRIV_LVL_S: e = cif.trap.to_debug ? EB_S_EN : EB_S_DIS;
            default:           e = cif.trap.to_debug ? EB_U_EN : EB_U_DIS;
          endcase
          s(.eb(e));
          if (cif.trap.to_debug) begin
            eb_pend = 1'b1; eb_pc = cif.trap.rec.pc;
            eb_mepc = cif.st.mepc; eb_mcause = cif.st.mcause; eb_mtval = cif.st.mtval; eb_mstatus = cif.st.mstatus;
          end
        end
      end
      // ------------------------------------------------ debug CSRs
      if (prv2_pend) begin
        if (cif.st.dcsr.prv == riscv::PRIV_LVL_M) s(.dc(DC_PRV2_RB_M));
        else begin
          // pulp-v1.0.0 stores csr_wdata into dcsr without legalizing prv
          dev_note(DEV_083_DCSR_PRV_NOT_LEGALIZED,
                   $sformatf("dcsr.prv=2 written in Debug Mode, read back %0d (expected 3/M)", cif.st.dcsr.prv));
          if (!SPEC_STRICT) s(.dc(DC_PRV2_RB_M));
        end
        prv2_pend = 1'b0;
      end
      if (c.valid && c.addr inside {[12'h7B0:12'h7B3]}) begin
        bit rd, wr;
        rd = (c.kind == CK_READ) || (c.rd != 5'd0);
        wr = (c.kind != CK_READ);
        if (c.dbg && !c.illegal) begin
          case (c.addr)
            12'h7B0: begin
              if (rd) s(.dc(DC_DCSR_RD));
              if (wr) s(.dc(DC_DCSR_WR));
              if (rd && c.rdata[31:28] == 4'd4) s(.dc(DC_XDBGVER4));
              if (wr && c.wval[1:0] == 2'd2) prv2_pend = 1'b1;
            end
            12'h7B1: s(.dc(DC_DPC_RW));
            12'h7B2: s(.dc(DC_DSCR0_RW));
            default: s(.dc(DC_DSCR1_RW));
          endcase
        end
        if (!c.dbg && c.illegal) begin
          case (c.addr)
            12'h7B0: s(.dc(DC_N_DCSR_ILL));
            12'h7B1: s(.dc(DC_N_DPC_ILL));
            default: s(.dc(DC_N_DSCR_ILL));
          endcase
        end
      end
      // ------------------------------------------------ DRET resume
      if (dret_pend && (cif.ret[0].valid || cif.trap.valid || cif.dbg_req_taken)) begin
        logic [63:0] npc;
        npc = cif.ret[0].valid ? cif.ret[0].pc : cif.trap.rec.pc;
        if (npc == dret_dpc) s(.dret_ok(1'b1));
        dret_pend = 1'b0;
      end
      if (cif.ret[0].valid && cif.ret[0].op == ariane_pkg::DRET) begin
        dret_pend = 1'b1; dret_dpc = cif.st.dpc;
      end
      // ------------------------------------------------ debug region
      for (int i = 0; i < NCP; i++) if (cif.ret[i].valid) region(cif.ret[i], 1'b0, '0);
      if (cif.trap.valid && !cif.trap.is_irq) region(cif.trap.rec, 1'b1, cif.trap.cause);
      dbg_q = cif.st.dbg;
    end
  end

endmodule
