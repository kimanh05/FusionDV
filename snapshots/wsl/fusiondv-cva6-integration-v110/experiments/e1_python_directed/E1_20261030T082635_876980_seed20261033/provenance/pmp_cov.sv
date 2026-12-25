// =============================================================================
// pmp_cov.sv  -  COV-057..062  cg_pmp
// =============================================================================
`include "cva6_cov_defines.svh"
module pmp_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // pulp-v1.0.0: csr_regfile_i.pmpcfg_q[15:0] / pmpaddr_q[15:0] ([PLEN-3:0] =
  // PA[55:2]), checked by core/pmp (fetch: mmu.i_pmp_if, data: mmu.i_pmp_data,
  // PTW: ptw.i_pmp_ptw). RV64: pmpcfg0 = entries 0..7, pmpcfg2 = 8..15,
  // pmpcfg1/3 trap. Granularity G=1 (8 B): NA4 writes are dropped as a whole
  // entry write; R=0/W=1 writes are dropped. Number of entries =
  // CVA6ConfigNrPMPEntries (16 with config/cv64a6_imafdc_sv39_pmp16_config_pkg).
  //   * CSR side : committed pmpcfg/pmpaddr writes/reads (port 0); effect of a
  //                write is read from pmpcfg_q/pmpaddr_q one cycle later
  //   * check side: on every load/store/AMO/fetch RETIRE or TRAP the reference
  //                PMP decision is computed from the live pmpcfg_q/pmpaddr_q
  //   * fault ordering (COV-062): misaligned derived from the address,
  //                other simultaneous conditions from cva6_cov_pkg TB hooks
  // ---------------------------------------------------------------------------
  typedef enum logic [3:0] {
    PS_M_NO_MATCH_ALLOW, PS_S_NO_MATCH_DENY, PS_U_NO_MATCH_DENY, PS_R_ALLOW_LOAD, PS_R_DENY_LOAD,
    PS_X_ALLOW_FETCH, PS_X_DENY_FETCH, PS_W_ALLOW_STORE, PS_W_DENY_STORE, PS_LR_RONLY_ALLOW,
    PS_SC_WDENY_FAULT, PS_AMO_WDENY_FAULT, PS_NONE
  } pscn_e;
  typedef enum logic [2:0] {
    PL_OVERLAP_LOWEST, PL_UNLOCKED_WRITE, PL_LOCKED_IGNORED, PL_LOCKED_M, PL_LOCKED_TOR_LB, PL_NONE
  } plscn_e;
  typedef enum logic [2:0] { FC_MIS_PAGE, FC_PAGE_ACC, FC_MIS_ACC, FC_PMP_MEMMAP, FC_NONE } fcomb_e;
  typedef enum logic [1:0] { SF_MISALIGNED, SF_PAGE_FAULT, SF_ACCESS_FAULT, SF_NONE } sfault_e;
  typedef enum logic [1:0] { B0_OFF_0, B0_TOR_0, B0_NAPOT_1, B0_NONE } b0_e;
  typedef enum logic [1:0] { HB_DISCARD, HB_KEPT, HB_NONE } hb_e;

  covergroup cg_pmp with function sample(int ent, bit ent_v, int cfgr, bit cfg_v, int ar, bit ar_v,
                                          logic [1:0] mode, bit mode_v, int nsz, bit nsz_v,
                                          logic [1:0] na4, bit na4_v, b0_e b0, hb_e hb,
                                          pscn_e ps, plscn_e pl, fcomb_e fc, sfault_e sf);
    `CVA6_CG_OPTS("cg_pmp")
    // ---- COV-057 ------------------------------------------------------------
    cp_pmp_entry : coverpoint ent iff (ent_v) {
      bins entry[] = {[0:15]};
    }
    cp_cfg_register : coverpoint cfgr iff (cfg_v) {
      bins pmpcfg0_entries0_7  = {0};
      bins pmpcfg2_entries8_15 = {2};
    }
    cp_addr_register : coverpoint ar iff (ar_v) {
      bins pmpaddr[] = {[0:15]};
    }
    // ---- COV-058 ------------------------------------------------------------
    cp_pmp_mode : coverpoint mode iff (mode_v) {
      bins OFF = {2'd0}; bins TOR = {2'd1}; bins NAPOT = {2'd3};
    }
    cp_napot_size : coverpoint nsz iff (nsz_v) {
      bins size_8B  = {3}; bins size_16B = {4}; bins size_32B = {5}; bins larger_than_32B = {[6:64]};
    }
    cp_na4_attempt_outcome : coverpoint na4 iff (na4_v) {
      wildcard bins write_attempted   = {2'b??};
      wildcard bins A_field_unchanged = {2'b1?};
      wildcard bins no_trap           = {2'b?1};
    }
    // ---- COV-059 ------------------------------------------------------------
    cp_bit0_readback : coverpoint b0 {
      bins OFF_bit0_0 = {B0_OFF_0}; bins TOR_bit0_0 = {B0_TOR_0}; bins NAPOT_bit0_1 = {B0_NAPOT_1};
    }
    cp_highbit_discard : coverpoint hb {
      bins write_any_bit_above_PA55_then_read0 = {HB_DISCARD};
      bins write_PA55_then_readback_kept       = {HB_KEPT};
    }
    // ---- COV-060 ------------------------------------------------------------
    cp_pmp_permission_scenario : coverpoint ps {
      bins M_no_match_allow = {PS_M_NO_MATCH_ALLOW}; bins S_no_match_deny = {PS_S_NO_MATCH_DENY};
      bins U_no_match_deny  = {PS_U_NO_MATCH_DENY};  bins R_allow_load    = {PS_R_ALLOW_LOAD};
      bins R_deny_load      = {PS_R_DENY_LOAD};      bins X_allow_fetch   = {PS_X_ALLOW_FETCH};
      bins X_deny_fetch     = {PS_X_DENY_FETCH};     bins W_allow_store   = {PS_W_ALLOW_STORE};
      bins W_deny_store     = {PS_W_DENY_STORE};     bins LR_Ronly_allow  = {PS_LR_RONLY_ALLOW};
      bins SC_Wdeny_fault   = {PS_SC_WDENY_FAULT};   bins AMO_Wdeny_fault = {PS_AMO_WDENY_FAULT};
    }
    // ---- COV-061 ------------------------------------------------------------
    cp_pmp_priority_lock_scenario : coverpoint pl {
      bins overlap_lowest_index_wins          = {PL_OVERLAP_LOWEST};
      bins unlocked_entry_write_changes_state = {PL_UNLOCKED_WRITE};
      bins locked_entry_write_ignored         = {PL_LOCKED_IGNORED};
      bins locked_permission_applies_to_M     = {PL_LOCKED_M};
      bins locked_TOR_protects_lower_bound    = {PL_LOCKED_TOR_LB};
    }
    // ---- COV-062 ------------------------------------------------------------
    cp_fault_combination : coverpoint fc {
      bins misaligned_plus_page_fault_selects_misaligned   = {FC_MIS_PAGE};
      bins page_fault_plus_access_fault_selects_page_fault = {FC_PAGE_ACC};
      bins misaligned_plus_access_fault_selects_misaligned = {FC_MIS_ACC};
      bins PMP_deny_plus_memory_map_deny_selects_access_fault = {FC_PMP_MEMMAP};
    }
    cp_selected_fault : coverpoint sf iff (fc != FC_NONE) {
      bins misaligned = {SF_MISALIGNED}; bins page_fault = {SF_PAGE_FAULT}; bins access_fault = {SF_ACCESS_FAULT};
    }
  endgroup

  cg_pmp cg_pmp_i = new();

  task automatic s(int ent = 0, bit ent_v = 0, int cfgr = 0, bit cfg_v = 0, int ar = 0, bit ar_v = 0,
                   logic [1:0] mode = 0, bit mode_v = 0, int nsz = 0, bit nsz_v = 0,
                   logic [1:0] na4 = 0, bit na4_v = 0, b0_e b0 = B0_NONE, hb_e hb = HB_NONE,
                   pscn_e ps = PS_NONE, plscn_e pl = PL_NONE, fcomb_e fc = FC_NONE, sfault_e sf = SF_NONE);
    cg_pmp_i.sample(ent, ent_v, cfgr, cfg_v, ar, ar_v, mode, mode_v, nsz, nsz_v, na4, na4_v, b0, hb, ps, pl, fc, sf);
  endtask

  // NAPOT region size (log2 bytes) from pmpaddr: trailing ones + 3
  function automatic int napot_lg(logic [riscv::PLEN-3:0] a);
    int t; t = 0;
    while (t < riscv::PLEN - 2 && a[t]) t++;
    return t + 3;
  endfunction

  // reference PMP match (lowest index); nmatch = number of matching entries
  function automatic int pmp_match(logic [63:0] pa, int unsigned sz, output int nmatch);
    int first; first = -1; nmatch = 0;
    for (int k = 0; k < NR_PMP; k++) begin
      logic [63:0] lo, hi;
      bit m; m = 1'b0;
      case (cif.st.pmpcfg[k].addr_mode)
        riscv::TOR: begin
          lo = (k == 0) ? 64'd0 : {cif.st.pmpaddr[k-1], 2'b00};
          hi = {cif.st.pmpaddr[k], 2'b00};
          m  = (pa >= lo) && (pa + sz <= hi);
        end
        riscv::NAPOT: begin
          int lg;
          lg = napot_lg(cif.st.pmpaddr[k]);
          lo = {cif.st.pmpaddr[k], 2'b00} & ~((64'd1 << lg) - 1);
          m  = (pa >= lo) && (pa + sz <= lo + (64'd1 << lg));
        end
        default: ;
      endcase
      if (m) begin nmatch++; if (first < 0) first = k; end
    end
    return first;
  endfunction

  function automatic bit any_active();
    for (int k = 0; k < NR_PMP; k++) if (cif.st.pmpcfg[k].addr_mode != riscv::OFF) return 1'b1;
    return 1'b0;
  endfunction

  task automatic check_access(cov_rec_t r, bit trapped, logic [63:0] cause, bit is_fetch);
    logic [63:0]      a;
    int unsigned      sz;
    int               k, nm;
    bit               fault, is_ld, is_st, pr, pw, px;
    riscv::priv_lvl_t p;
    if (!is_fetch && r.ldst_xlat) return;          // translated: PA not known here
    if ( is_fetch && cif.st.en_xlat) return;
    a     = is_fetch ? r.pc : (is_atomic(r.mn) ? r.opa : r.vaddr);
    sz    = is_fetch ? ((r.raw_vld && !r.is_c) ? 4 : 2) : (1 << mem_size_log2(r.mn));
    is_ld = !is_fetch && (is_load_mn(r.mn) || is_fp_load(r.mn));
    is_st = !is_fetch && is_any_store(r.mn);
    fault = trapped && (cause inside {riscv::INSTR_ACCESS_FAULT, riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT});
    p     = (!is_fetch && cif.st.mstatus.mprv) ? cif.st.mstatus.mpp : r.priv;
    k     = pmp_match(a, sz, nm);
    if (k < 0) begin
      if (p == riscv::PRIV_LVL_M && !fault)                s(.ps(PS_M_NO_MATCH_ALLOW));
      if (any_active() && p == riscv::PRIV_LVL_S && fault) s(.ps(PS_S_NO_MATCH_DENY));
      if (any_active() && p == riscv::PRIV_LVL_U && fault) s(.ps(PS_U_NO_MATCH_DENY));
      return;
    end
    pr = cif.st.pmpcfg[k].access_type.r;
    pw = cif.st.pmpcfg[k].access_type.w;
    px = cif.st.pmpcfg[k].access_type.x;
    if (p == riscv::PRIV_LVL_M && !cif.st.pmpcfg[k].locked) return;   // unlocked entries do not apply to M
    if (is_ld &&  pr && !fault) s(.ps(PS_R_ALLOW_LOAD));
    if (is_ld && !pr &&  fault) s(.ps(PS_R_DENY_LOAD));
    if (is_fetch &&  px && !fault) s(.ps(PS_X_ALLOW_FETCH));
    if (is_fetch && !px &&  fault) s(.ps(PS_X_DENY_FETCH));
    if (is_st &&  pw && !fault) s(.ps(PS_W_ALLOW_STORE));
    if (is_st && !pw &&  fault) s(.ps(PS_W_DENY_STORE));
    // LR on an R-only region: spec allows it; pulp-v1.0.0 checks LR as a WRITE
    // (fu=STORE) and raises cause 7 -> scenario hit + DEV_060.
    if (is_lr(r.mn) && pr && !pw && (!trapped || fault)) begin
      if (fault)
        dev_note(DEV_060_LR_PMP_CHECKED_AS_WRITE,
                 $sformatf("%s @pc=0x%0h addr=0x%0h on PMP entry %0d (R=1,W=0): access fault cause %0d",
                           r.mn.name(), r.pc, a, k, cause));
      if (!fault || !SPEC_STRICT) s(.ps(PS_LR_RONLY_ALLOW));
    end
    if (is_sc(r.mn) && !pw && fault)           s(.ps(PS_SC_WDENY_FAULT));
    if (is_amo_rmw(r.mn) && !pw && fault)      s(.ps(PS_AMO_WDENY_FAULT));
    if (nm > 1) s(.pl(PL_OVERLAP_LOWEST));
    if (cif.st.pmpcfg[k].locked && p == riscv::PRIV_LVL_M &&
        (fault == !(is_fetch ? px : (is_st || is_sc(r.mn) || is_amo_rmw(r.mn)) ? pw : pr)))
      s(.pl(PL_LOCKED_M));
  endtask

  task automatic fault_order(cov_trap_t t);
    bit          mis, page, acc, pmpd, mmapd;
    sfault_e     sf;
    logic [7:0]  hook;
    int unsigned sz;
    sz    = 1 << mem_size_log2(t.rec.mn);
    hook  = (tb_fault_setup_pc == t.rec.pc) ? tb_fault_setup_mask : 8'h00;
    mis   = (t.rec.ops_vld && ((t.rec.vaddr & (sz - 1)) != 0)) || hook[0];
    page  = hook[1];
    pmpd  = hook[3];
    mmapd = hook[4];
    acc   = hook[2] | pmpd | mmapd;
    case (t.cause)
      riscv::LD_ADDR_MISALIGNED, riscv::ST_ADDR_MISALIGNED: sf = SF_MISALIGNED;
      riscv::LOAD_PAGE_FAULT, riscv::STORE_PAGE_FAULT:      sf = SF_PAGE_FAULT;
      riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT:       sf = SF_ACCESS_FAULT;
      default:                                              sf = SF_NONE;
    endcase
    if (mis && page && sf == SF_MISALIGNED)          s(.fc(FC_MIS_PAGE),   .sf(sf));
    if (page && acc && sf == SF_PAGE_FAULT)          s(.fc(FC_PAGE_ACC),   .sf(sf));
    if (mis && acc && sf == SF_MISALIGNED)           s(.fc(FC_MIS_ACC),    .sf(sf));
    if (pmpd && mmapd && sf == SF_ACCESS_FAULT)      s(.fc(FC_PMP_MEMMAP), .sf(sf));
  endtask

  // pending CSR write effects (resolved one cycle later from *_q)
  bit                   wr_cfg_v;   int wr_cfg_base; logic [63:0] wr_cfg_val;
  riscv::pmpcfg_t [15:0] pre_cfg;
  bit                   wr_addr_v;  int wr_addr_k;   logic [63:0] wr_addr_val;
  logic [15:0][riscv::PLEN-3:0] pre_addr;
  bit                   rb_v;       int rb_k;        logic [63:0] rb_w;

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      wr_cfg_v = 1'b0; wr_addr_v = 1'b0; rb_v = 1'b0;
    end else begin
      cov_csr_t c;
      c = cif.csr;
      // ---------------- resolve last cycle's writes
      if (wr_cfg_v) begin
        for (int e = 0; e < 8; e++) begin
          int             k;
          riscv::pmpcfg_t nv, pv, qv;
          k  = wr_cfg_base + e;
          nv = riscv::pmpcfg_t'(wr_cfg_val[8*e +: 8]);
          pv = pre_cfg[k];
          qv = cif.st.pmpcfg[k];
          if (k < NR_PMP) begin
            if (nv.addr_mode == riscv::NA4)
              s(.na4({qv.addr_mode == pv.addr_mode, 1'b1}), .na4_v(1'b1));
            if (pv.locked && nv != pv && qv == pv) s(.pl(PL_LOCKED_IGNORED));
            if (!pv.locked && nv != pv && qv == nv) s(.pl(PL_UNLOCKED_WRITE));
            if (qv != pv || nv == pv) begin
              s(.mode(qv.addr_mode), .mode_v(qv.addr_mode != riscv::NA4));
              if (qv.addr_mode == riscv::NAPOT) s(.nsz(napot_lg(cif.st.pmpaddr[k])), .nsz_v(1'b1));
            end
          end
        end
        wr_cfg_v = 1'b0;
      end
      if (wr_addr_v) begin
        int k;
        k = wr_addr_k;
        if (k + 1 < NR_PMP && pre_cfg[k + 1].locked && pre_cfg[k + 1].addr_mode == riscv::TOR &&
            cif.st.pmpaddr[k] == pre_addr[k] && wr_addr_val[riscv::PLEN-3:0] != pre_addr[k])
          s(.pl(PL_LOCKED_TOR_LB));
        if (pre_cfg[k].locked && cif.st.pmpaddr[k] == pre_addr[k] && wr_addr_val[riscv::PLEN-3:0] != pre_addr[k])
          s(.pl(PL_LOCKED_IGNORED));
        if (!pre_cfg[k].locked && !(k + 1 < NR_PMP && pre_cfg[k + 1].locked && pre_cfg[k + 1].addr_mode == riscv::TOR) &&
            cif.st.pmpaddr[k] == wr_addr_val[riscv::PLEN-3:0] && cif.st.pmpaddr[k] != pre_addr[k])
          s(.pl(PL_UNLOCKED_WRITE));
        if (cif.st.pmpcfg[k].addr_mode == riscv::NAPOT) s(.nsz(napot_lg(cif.st.pmpaddr[k])), .nsz_v(1'b1));
        wr_addr_v = 1'b0;
      end
      // ---------------- CSR accesses
      if (c.valid && !c.illegal && (c.addr inside {12'h3A0, 12'h3A2} || c.addr inside {[12'h3B0:12'h3BF]})) begin
        if (c.addr inside {12'h3A0, 12'h3A2}) begin
          int base;
          base = (c.addr == 12'h3A0) ? 0 : 8;
          s(.cfgr(c.addr == 12'h3A0 ? 0 : 2), .cfg_v(1'b1));
          for (int e = 0; e < 8; e++) s(.ent(base + e), .ent_v(1'b1));
          if (c.kind != CK_READ) begin
            wr_cfg_v = 1'b1; wr_cfg_base = base; wr_cfg_val = c.wval;
            pre_cfg  = cif.st.pmpcfg; pre_addr = cif.st.pmpaddr;
          end
        end else begin
          int k;
          k = c.addr - 12'h3B0;
          s(.ar(k), .ar_v(1'b1), .ent(k), .ent_v(1'b1));
          if (c.kind != CK_READ) begin
            wr_addr_v = 1'b1; wr_addr_k = k; wr_addr_val = c.wval;
            pre_cfg   = cif.st.pmpcfg; pre_addr = cif.st.pmpaddr;
            rb_v = 1'b1; rb_k = k; rb_w = c.wval;
          end else if (rb_v && rb_k == k) begin
            // architectural readback after a write: bit0 depends on the mode (G=1)
            case (cif.st.pmpcfg[k].addr_mode)
              riscv::OFF:   if (c.rdata[0] == 1'b0) s(.b0(B0_OFF_0));
              riscv::TOR:   if (c.rdata[0] == 1'b0) s(.b0(B0_TOR_0));
              riscv::NAPOT: if (rb_w[0] && c.rdata[0]) s(.b0(B0_NAPOT_1));
              default: ;
            endcase
            if ((|rb_w[63:riscv::PLEN-2]) && c.rdata[63:riscv::PLEN-2] == '0) s(.hb(HB_DISCARD));
            if (rb_w[riscv::PLEN-3] && c.rdata[riscv::PLEN-3])                 s(.hb(HB_KEPT));
            rb_v = 1'b0;
          end
        end
      end
      // ---------------- protected accesses
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid) begin
          check_access(r, 1'b0, '0, 1'b1);
          if (r.ops_vld && is_mem(r.mn)) check_access(r, 1'b0, '0, 1'b0);
        end
      end
      if (cif.trap.valid && !cif.trap.is_irq && !cif.trap.in_dbg) begin
        if (cif.trap.cause == riscv::INSTR_ACCESS_FAULT) check_access(cif.trap.rec, 1'b1, cif.trap.cause, 1'b1);
        if (cif.trap.rec.raw_vld && cif.trap.rec.ops_vld && is_mem(cif.trap.rec.mn)) begin
          check_access(cif.trap.rec, 1'b1, cif.trap.cause, 1'b0);
          fault_order(cif.trap);
        end
      end
    end
  end

endmodule
