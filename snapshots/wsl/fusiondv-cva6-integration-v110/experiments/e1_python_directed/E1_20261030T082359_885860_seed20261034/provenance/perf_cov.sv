// =============================================================================
// perf_cov.sv  -  COV-088 / COV-089  cg_perf
// =============================================================================
`include "cva6_cov_defines.svh"
module perf_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [4:0] {
    CS_MCYCLE_RD, CS_MCYCLE_WR, CS_MINSTRET_RD, CS_MINSTRET_WR,
    CS_CY0_COUNTS, CS_CY1_STOPS, CS_IR0_COUNTS, CS_IR1_STOPS,
    CS_S_CY_MC0_TRAP, CS_S_CY_MC1_ALLOW, CS_S_IR_MC0_TRAP, CS_S_IR_MC1_ALLOW,
    CS_U_CY_BOTH1_ALLOW, CS_U_CY_MC0_TRAP, CS_U_CY_SC0_TRAP,
    CS_U_IR_BOTH1_ALLOW, CS_U_IR_MC0_TRAP, CS_U_IR_SC0_TRAP,
    CS_CY_WR_TRAP, CS_IR_WR_TRAP, CS_NONE
  } cscn_e;
  typedef enum logic [2:0] {
    HA_M_RD, HA_M_WR, HA_EVSEL, HA_LOW_ALLOW, HA_LOW_TRAP, HA_RD0, HA_WR_IGN_RB0, HA_NONE
  } hacc_e;

  // ---------------------------------------------------------------------------
  // WHEN : CSR instruction committed / trapped (port 0) on mcycle(B00),
  //        minstret(B02), cycle(C00), instret(C02), mhpmcounter3..31 (B03..B1F),
  //        hpmcounter3..31 (C03..C1F), mhpmevent3..31 (323..33F),
  //        mcounteren(306)/scounteren(106)/mcountinhibit(320).
  // pulp-v1.0.0: mcounteren_q / scounteren_q (32 bits) gate S/U access to
  //        cycle/instret/hpmcounterN (csr_regfile privilege_check);
  //        mcountinhibit_q [0]=CY [2]=IR [8:3]=HPM3..8 (PERF_COUNTER_EN);
  //        perf_counters.sv implements mhpmcounter3..8 + mhpmevent3..8
  //        (MHPMCounterNum=6); 9..31 read 0 and ignore writes (WARL no-op).
  // ---------------------------------------------------------------------------
  covergroup cg_perf with function sample(cscn_e cs, int hidx, hacc_e ha);
    `CVA6_CG_OPTS("cg_perf")
    // ---- COV-088 ------------------------------------------------------------
    cp_counter_scenario : coverpoint cs {
      bins mcycle_read     = {CS_MCYCLE_RD};
      bins mcycle_write    = {CS_MCYCLE_WR};
      bins minstret_read   = {CS_MINSTRET_RD};
      bins minstret_write  = {CS_MINSTRET_WR};
      bins mcountinhibit_CY0_counts = {CS_CY0_COUNTS};
      bins mcountinhibit_CY1_stops_cycle = {CS_CY1_STOPS};
      bins mcountinhibit_IR0_counts = {CS_IR0_COUNTS};
      bins mcountinhibit_IR1_stops_instret = {CS_IR1_STOPS};
      bins S_cycle_mcounteren0_trap    = {CS_S_CY_MC0_TRAP};
      bins S_cycle_mcounteren1_allow = {CS_S_CY_MC1_ALLOW};
      bins S_instret_mcounteren0_trap  = {CS_S_IR_MC0_TRAP};
      bins S_instret_mcounteren1_allow = {CS_S_IR_MC1_ALLOW};
      bins U_cycle_both_gates1_allow = {CS_U_CY_BOTH1_ALLOW};
      bins U_cycle_mcounteren0_trap    = {CS_U_CY_MC0_TRAP};
      bins U_cycle_scounteren0_trap = {CS_U_CY_SC0_TRAP};
      bins U_instret_both_gates1_allow = {CS_U_IR_BOTH1_ALLOW};
      bins U_instret_mcounteren0_trap  = {CS_U_IR_MC0_TRAP};
      bins U_instret_scounteren0_trap = {CS_U_IR_SC0_TRAP};
      bins cycle_write_trap_or_spec_defined_illegal   = {CS_CY_WR_TRAP};
      bins instret_write_trap_or_spec_defined_illegal = {CS_IR_WR_TRAP};
    }
    // ---- COV-089 ------------------------------------------------------------
    cp_hpm_index : coverpoint hidx iff (ha != HA_NONE) {
      bins hpm[] = {[3:31]};
    }
    cp_hpm_access : coverpoint ha {
      bins machine_read                        = {HA_M_RD};
      bins machine_write                       = {HA_M_WR};
      bins event_select_if_defined             = {HA_EVSEL};
      bins lower_priv_allow_when_gates1        = {HA_LOW_ALLOW};
      bins lower_priv_trap_when_required_gate0 = {HA_LOW_TRAP};
      bins read_returns0                       = {HA_RD0};
      bins write_ignored_readback0             = {HA_WR_IGN_RB0};
    }
    cp_hpm_scenario : cross cp_hpm_index, cp_hpm_access {
      ignore_bins impl_no_warl = binsof(cp_hpm_index) intersect {[3:8]} &&
                                 binsof(cp_hpm_access) intersect {HA_RD0, HA_WR_IGN_RB0};
      ignore_bins warl_no_impl = binsof(cp_hpm_index) intersect {[9:31]} &&
                                 binsof(cp_hpm_access) intersect {HA_M_RD, HA_M_WR, HA_EVSEL, HA_LOW_ALLOW, HA_LOW_TRAP};
    }
  endgroup

  cg_perf cg_perf_i = new();

  task automatic s(cscn_e cs = CS_NONE, int hidx = 0, hacc_e ha = HA_NONE);
    cg_perf_i.sample(cs, hidx, ha);
  endtask

  // inhibit measurement
  logic [63:0] last_cy, last_ir; bit last_cy_v, last_ir_v; logic [31:0] inh_at_cy, inh_at_ir;
  // HPM write-ignore readback
  bit          hpm_wr_pend [32];
  logic [31:0] mcounteren, scounteren, mcountinhibit;

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      last_cy_v = 1'b0; last_ir_v = 1'b0;
      foreach (hpm_wr_pend[k]) hpm_wr_pend[k] = 1'b0;
    end else begin
      cov_csr_t c;
      c = cif.csr;
      mcounteren    = cif.st.mcounteren[31:0];
      scounteren    = cif.st.scounteren[31:0];
      mcountinhibit = cif.st.mcountinhibit;
      if (c.valid) begin
        bit rd, wr;
        rd = (c.kind == CK_READ) || (c.rd != 5'd0);
        wr = (c.kind != CK_READ);
        // ---- machine counters
        if (!c.illegal && c.addr == 12'hB00) begin
          if (rd) begin
            s(.cs(CS_MCYCLE_RD));
            if (last_cy_v && inh_at_cy[0] == mcountinhibit[0]) begin
              if (!mcountinhibit[0] && c.rdata != last_cy) s(.cs(CS_CY0_COUNTS));
              if ( mcountinhibit[0] && c.rdata == last_cy) s(.cs(CS_CY1_STOPS));
            end
            last_cy = c.rdata; last_cy_v = 1'b1; inh_at_cy = mcountinhibit;
          end
          if (wr) begin s(.cs(CS_MCYCLE_WR)); last_cy_v = 1'b0; end
        end
        if (!c.illegal && c.addr == 12'hB02) begin
          if (rd) begin
            s(.cs(CS_MINSTRET_RD));
            if (last_ir_v && inh_at_ir[2] == mcountinhibit[2]) begin
              if (!mcountinhibit[2] && c.rdata != last_ir) s(.cs(CS_IR0_COUNTS));
              if ( mcountinhibit[2] && c.rdata == last_ir) s(.cs(CS_IR1_STOPS));
            end
            last_ir = c.rdata; last_ir_v = 1'b1; inh_at_ir = mcountinhibit;
          end
          if (wr) begin s(.cs(CS_MINSTRET_WR)); last_ir_v = 1'b0; end
        end
        // ---- user aliases cycle / instret
        if (c.addr inside {12'hC00, 12'hC02}) begin
          bit cy, mc, sc;
          cy = (c.addr == 12'hC00);
          mc = cy ? mcounteren[0] : mcounteren[2];
          sc = cy ? scounteren[0] : scounteren[2];
          if (wr && c.illegal) s(.cs(cy ? CS_CY_WR_TRAP : CS_IR_WR_TRAP));
          if (!wr) begin
            if (c.priv == riscv::PRIV_LVL_S) begin
              if (!mc &&  c.illegal) s(.cs(cy ? CS_S_CY_MC0_TRAP  : CS_S_IR_MC0_TRAP));
              if ( mc && !c.illegal) s(.cs(cy ? CS_S_CY_MC1_ALLOW : CS_S_IR_MC1_ALLOW));
            end
            if (c.priv == riscv::PRIV_LVL_U) begin
              if (mc && sc && !c.illegal) s(.cs(cy ? CS_U_CY_BOTH1_ALLOW : CS_U_IR_BOTH1_ALLOW));
              if (!mc && c.illegal)       s(.cs(cy ? CS_U_CY_MC0_TRAP    : CS_U_IR_MC0_TRAP));
              if (mc && !sc && c.illegal) s(.cs(cy ? CS_U_CY_SC0_TRAP    : CS_U_IR_SC0_TRAP));
            end
          end
        end
        // ---- HPM
        if (c.addr inside {[12'hB03:12'hB1F]} && !c.illegal) begin
          int k;
          k = c.addr - 12'hB00;
          if (k <= 8) begin
            if (rd) s(.hidx(k), .ha(HA_M_RD));
            if (wr) s(.hidx(k), .ha(HA_M_WR));
          end else begin
            if (rd && c.rdata == '0) begin
              s(.hidx(k), .ha(HA_RD0));
              if (hpm_wr_pend[k]) s(.hidx(k), .ha(HA_WR_IGN_RB0));
            end
            hpm_wr_pend[k] = wr && (c.wval != '0);
          end
        end
        if (c.addr inside {[12'h323:12'h328]} && !c.illegal && tb_hpm_event_mapping_defined)
          s(.hidx(c.addr - 12'h320), .ha(HA_EVSEL));
        if (c.addr inside {[12'h329:12'h33F]} && !c.illegal) begin   // mhpmevent9..31: WARL no-op
          if (rd && c.rdata == '0) s(.hidx(c.addr - 12'h320), .ha(HA_RD0));
        end
        if (c.addr inside {[12'hC03:12'hC08]} && c.priv != riscv::PRIV_LVL_M) begin
          int k; bit gate;
          k    = c.addr - 12'hC00;
          gate = mcounteren[k] && (c.priv == riscv::PRIV_LVL_S || scounteren[k]);
          if ( gate && !c.illegal) s(.hidx(k), .ha(HA_LOW_ALLOW));
          if (!gate &&  c.illegal) s(.hidx(k), .ha(HA_LOW_TRAP));
        end
      end
    end
  end

endmodule
