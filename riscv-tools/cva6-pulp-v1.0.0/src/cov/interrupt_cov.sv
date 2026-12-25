// =============================================================================
// interrupt_cov.sv  -  COV-076..080  cg_interrupt
// =============================================================================
`include "cva6_cov_defines.svh"
module interrupt_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // interrupt sources supported / driveable on pulp-v1.0.0 (CLIC off)
  //   MSIP(3)=ipi_i  MTIP(7)=time_irq_i  MEIP(11)=irq_i[0]
  //   SSIP(1)/STIP(5) = mip software bits, SEIP(9) = mip.SEIP | irq_i[1]
  localparam int NSRC = 6;
  localparam logic [5:0] SRC_CODE [NSRC] = '{6'd1, 6'd3, 6'd5, 6'd7, 6'd9, 6'd11};

  typedef enum logic [2:0] { EL_PEND0, EL_SRC_EN0, EL_GLB_EN0, EL_ELIGIBLE, EL_NONE } elig_e;
  typedef enum logic [2:0] {
    MS_PEND0_NO_TAKE, MS_MSIE0_NO_TAKE, MS_MIE0_NO_TAKE, MS_TAKE, MS_CLEARED_NO_RETRIGGER, MS_NONE
  } msscn_e;
  typedef enum logic [1:0] { EX_MEIP_TAKE_M, EX_SEIP_TAKE_S, EX_NO_TAKE, EX_NONE } exscn_e;
  typedef enum logic [2:0] {
    GD_PEND0, GD_SRC_EN0, GD_GLB_EN0, GD_TAKE_M, GD_TAKE_S, GD_SIP_VISIBLE, GD_NONE
  } gdscn_e;

  // ---------------------------------------------------------------------------
  // WHEN : every cycle (not Debug Mode) an eligibility class is computed per
  //        source from csr_regfile_i.mip_q / mie_q / mideleg_q / mstatus_q and
  //        priv_lvl; a "no_take" bin is hit when a class is held for
  //        OBS_WINDOW cycles without a TRAP of that cause. "take" bins on TRAP
  //        with exception_o.cause[63] and the observed target privilege.
  //        sip visibility: committed CSR read of sip with mideleg[src]=1 and
  //        the pending bit set.
  // Priority (COV-080): pending&enabled set at the interrupt TRAP; the bin is
  //        hit only if the selected cause is the architectural winner
  //        (MEI > MSI > MTI > SEI > SSI > STI), otherwise left for the checker.
  // ---------------------------------------------------------------------------
  covergroup cg_interrupt with function sample(msscn_e msip, msscn_e mtip, exscn_e ext,
                                                int src, gdscn_e gd, logic [5:0] pset, bit pset_v,
                                                logic [5:0] sel);
    `CVA6_CG_OPTS("cg_interrupt")
    // ---- COV-076 ------------------------------------------------------------
    cp_msip_eligibility_scenario : coverpoint msip {
      bins pending0_no_take                    = {MS_PEND0_NO_TAKE};
      bins pending1_MSIE0_no_take              = {MS_MSIE0_NO_TAKE};
      bins pending1_MSIE1_globalMIE0_no_take   = {MS_MIE0_NO_TAKE};
      bins pending1_MSIE1_globalMIE1_take_code3 = {MS_TAKE};
      bins source_cleared_no_retrigger         = {MS_CLEARED_NO_RETRIGGER};
    }
    // ---- COV-077 ------------------------------------------------------------
    cp_mtip_eligibility_scenario : coverpoint mtip {
      bins pending0_no_take                    = {MS_PEND0_NO_TAKE};
      bins pending1_MTIE0_no_take              = {MS_MSIE0_NO_TAKE};
      bins pending1_MTIE1_globalMIE0_no_take   = {MS_MIE0_NO_TAKE};
      bins pending1_MTIE1_globalMIE1_take_code7 = {MS_TAKE};
      bins source_cleared_or_advanced_no_retrigger = {MS_CLEARED_NO_RETRIGGER};
    }
    // ---- COV-078 ------------------------------------------------------------
    cp_external_irq_scenario : coverpoint ext {
      bins nondelegated_MEIP_take_M_code11 = {EX_MEIP_TAKE_M};
      bins delegated_SEIP_take_S_code9     = {EX_SEIP_TAKE_S};
      bins disabled_or_not_pending_no_take = {EX_NO_TAKE};
    }
    // ---- COV-079 ------------------------------------------------------------
    cp_irq_gating_delegation_scenario : coverpoint gd {
      bins pending0_no_take                     = {GD_PEND0};
      bins source_enable0_no_take               = {GD_SRC_EN0};
      bins global_enable0_no_take               = {GD_GLB_EN0};
      bins eligible_nondelegated_take_M         = {GD_TAKE_M};
      bins eligible_delegated_take_S            = {GD_TAKE_S};
      bins delegated_pending_visible_via_sip_sie = {GD_SIP_VISIBLE};
    }
    // added: scenario instantiated for every supported source
    cp_irq_source : coverpoint src iff (gd != GD_NONE) {
      bins SSIP = {0}; bins MSIP = {1}; bins STIP = {2}; bins MTIP = {3}; bins SEIP = {4}; bins MEIP = {5};
    }
    cross_irq_source_scenario : cross cp_irq_source, cp_irq_gating_delegation_scenario {
      // M-level sources cannot be delegated (mideleg mask = SSIP|STIP|SEIP)
      ignore_bins m_src_deleg = binsof(cp_irq_source) intersect {1, 3, 5} &&
                                binsof(cp_irq_gating_delegation_scenario) intersect {GD_TAKE_S, GD_SIP_VISIBLE};
    }
    // ---- COV-080 ------------------------------------------------------------
    // pset = {MEIP, MSIP, MTIP, SEIP, SSIP, STIP} pending&enabled at the trap
    cp_priority_pending_set : coverpoint pset iff (pset_v) {
      bins MEIP_MSIP_MTIP_selects_MEIP          = {6'b111_000};
      bins after_MEIP_clear_MSIP_MTIP_selects_MSIP = {6'b011_000};
      bins after_MSIP_clear_MTIP_selects_MTIP   = {6'b001_000};
      bins SEIP_SSIP_STIP_selects_SEIP          = {6'b000_111};
      bins after_SEIP_clear_SSIP_STIP_selects_SSIP = {6'b000_011};
      bins after_SSIP_clear_STIP_selects_STIP   = {6'b000_001};
    }
    cp_selected_irq : coverpoint sel iff (pset_v) {
      bins MEIP = {6'd11}; bins MSIP = {6'd3}; bins MTIP = {6'd7};
      bins SEIP = {6'd9};  bins SSIP = {6'd1}; bins STIP = {6'd5};
    }
  endgroup

  cg_interrupt cg_interrupt_i = new();

  task automatic s(msscn_e msip = MS_NONE, msscn_e mtip = MS_NONE, exscn_e ext = EX_NONE,
                   int src = 0, gdscn_e gd = GD_NONE, logic [5:0] pset = 0, bit pset_v = 0, logic [5:0] sel = 0);
    cg_interrupt_i.sample(msip, mtip, ext, src, gd, pset, pset_v, sel);
  endtask

  elig_e       cls_q   [NSRC];
  int unsigned hold    [NSRC];
  bit          hold_done [NSRC];
  bit          taken_wait[NSRC];   // waiting for "cleared, no retrigger"
  int unsigned clr_cnt [NSRC];

  function automatic logic [63:0] pend_vec();
    return cif.st.mip | (64'(cif.irq[1]) << riscv::IRQ_S_EXT);
  endfunction

  function automatic elig_e classify(int k);
    logic [5:0]       c;
    bit               p, e, d, g;
    riscv::priv_lvl_t pr;
    c  = SRC_CODE[k];
    p  = pend_vec()[c];
    e  = cif.st.mie[c];
    d  = cif.st.mideleg[c];
    pr = cif.st.priv;
    if (d && pr != riscv::PRIV_LVL_M)       // delegated: S-level global enable
      g = (pr == riscv::PRIV_LVL_U) || cif.st.mstatus.sie;
    else if (d)                             // delegated but in M: never taken
      g = 1'b0;
    else
      g = (pr != riscv::PRIV_LVL_M) || cif.st.mstatus.mie;
    if (!p) return EL_PEND0;
    if (!e) return EL_SRC_EN0;
    if (!g) return EL_GLB_EN0;
    return EL_ELIGIBLE;
  endfunction

  function automatic logic [5:0] expected_winner(logic [5:0] ps);
    if (ps[5]) return 6'd11; if (ps[4]) return 6'd3; if (ps[3]) return 6'd7;
    if (ps[2]) return 6'd9;  if (ps[1]) return 6'd1; if (ps[0]) return 6'd5;
    return 6'd63;
  endfunction

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      for (int k = 0; k < NSRC; k++) begin
        cls_q[k] = EL_NONE; hold[k] = 0; hold_done[k] = 1'b0; taken_wait[k] = 1'b0; clr_cnt[k] = 0;
      end
    end else if (!cif.st.dbg) begin
      bit trap_irq;
      trap_irq = cif.trap.valid && cif.trap.is_irq;
      // ------------------------------------------------ hold-window classes
      for (int k = 0; k < NSRC; k++) begin
        elig_e c;
        bit    took;
        c    = classify(k);
        took = trap_irq && cif.trap.code == SRC_CODE[k];
        if (c != cls_q[k] || took) begin hold[k] = 0; hold_done[k] = 1'b0; end
        else if (hold[k] < OBS_WINDOW) hold[k]++;
        cls_q[k] = c;
        if (hold[k] == OBS_WINDOW && !hold_done[k] && c != EL_ELIGIBLE) begin
          gdscn_e g;
          msscn_e m;
          hold_done[k] = 1'b1;
          g = (c == EL_PEND0) ? GD_PEND0 : (c == EL_SRC_EN0) ? GD_SRC_EN0 : GD_GLB_EN0;
          m = (c == EL_PEND0) ? MS_PEND0_NO_TAKE : (c == EL_SRC_EN0) ? MS_MSIE0_NO_TAKE :
              ((cif.st.priv == riscv::PRIV_LVL_M && !cif.st.mstatus.mie) ? MS_MIE0_NO_TAKE : MS_NONE);
          s(.src(k), .gd(g));
          if (SRC_CODE[k] == 6'd3)  s(.msip(m));
          if (SRC_CODE[k] == 6'd7)  s(.mtip(m));
          if (SRC_CODE[k] inside {6'd9, 6'd11}) s(.ext(EX_NO_TAKE));
        end
        // cleared-no-retrigger after a take
        if (taken_wait[k]) begin
          if (took) taken_wait[k] = 1'b0;
          else if (!pend_vec()[SRC_CODE[k]]) begin
            if (++clr_cnt[k] >= OBS_WINDOW) begin
              if (SRC_CODE[k] == 6'd3) s(.msip(MS_CLEARED_NO_RETRIGGER));
              if (SRC_CODE[k] == 6'd7) s(.mtip(MS_CLEARED_NO_RETRIGGER));
              taken_wait[k] = 1'b0;
            end
          end else clr_cnt[k] = 0;
        end
      end
      // ------------------------------------------------ takes
      if (trap_irq && !cif.trap.in_dbg) begin
        logic [5:0]  ps;
        logic [63:0] pe;
        int          k;
        k = -1;
        for (int j = 0; j < NSRC; j++) if (SRC_CODE[j] == cif.trap.code) k = j;
        if (k >= 0) begin
          bit to_s;
          to_s = (cif.trap.tgt_priv == riscv::PRIV_LVL_S);
          s(.src(k), .gd(to_s ? GD_TAKE_S : GD_TAKE_M));
          if (cif.trap.code == 6'd3) s(.msip(MS_TAKE));
          if (cif.trap.code == 6'd7) s(.mtip(MS_TAKE));
          if (cif.trap.code == 6'd11 && !to_s) s(.ext(EX_MEIP_TAKE_M));
          if (cif.trap.code == 6'd9  &&  to_s) s(.ext(EX_SEIP_TAKE_S));
          taken_wait[k] = 1'b1; clr_cnt[k] = 0;
        end
        pe = pend_vec() & cif.st.mie;
        ps = {pe[11], pe[3], pe[7], pe[9], pe[1], pe[5]};
        if (cif.trap.code == expected_winner(ps)) s(.pset(ps), .pset_v(1'b1), .sel(cif.trap.code));
      end
      // ------------------------------------------------ sip / sie visibility
      if (cif.csr.valid && !cif.csr.illegal && cif.csr.addr inside {12'h144, 12'h104} &&
          (cif.csr.kind == CK_READ || cif.csr.rd != 5'd0)) begin
        for (int k = 0; k < NSRC; k++)
          if (cif.st.mideleg[SRC_CODE[k]] && cif.csr.rdata[SRC_CODE[k]] &&
              (cif.csr.addr == 12'h104 || pend_vec()[SRC_CODE[k]]))
            s(.src(k), .gd(GD_SIP_VISIBLE));
      end
    end
  end

endmodule
