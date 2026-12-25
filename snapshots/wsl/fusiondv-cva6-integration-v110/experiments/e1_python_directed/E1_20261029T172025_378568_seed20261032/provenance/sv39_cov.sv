// =============================================================================
// sv39_cov.sv  -  COV-063..069  cg_sv39
// =============================================================================
`include "cva6_cov_defines.svh"
module sv39_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [2:0] { SW_BARE_OK, SW_SV39_OK, SW_UNSUP_ASID, SW_UNSUP_PPN, SW_UNSUP_BOTH, SW_NONE } swscn_e;
  typedef enum logic [2:0] { TS_L0_OK, TS_L1_OK, TS_L2_OK, TS_L1_MIS, TS_L2_MIS, TS_NONCANON, TS_NONE } tscn_e;
  typedef enum logic [1:0] { XA_FETCH, XA_LOAD, XA_STORE, XA_NONE } xacc_e;
  typedef enum logic [2:0] { AD_A0_FETCH, AD_A0_LOAD, AD_A0_STORE, AD_D0_STORE, AD_SET_A_RETRY, AD_SET_D_RETRY, AD_NONE } adscn_e;
  typedef enum logic [1:0] { WU_A, WU_D, WU_NONE } wupd_e;
  typedef enum logic [3:0] {
    PP_U_LOAD_R, PP_U_STORE_W, PP_U_FETCH_X, PP_S_LOAD_U_SUM0, PP_S_LOAD_U_SUM1,
    PP_S_LOAD_XO_MXR0, PP_S_LOAD_XO_MXR1, PP_RSV_INVALID, PP_W1R0, PP_NONE
  } ppscn_e;
  typedef enum logic [2:0] { SC_GLOBAL, SC_ADDR, SC_ASID, SC_ADDR_ASID, SC_NONE } sfscn_e;
  typedef enum logic [1:0] { MV_OLD_BEFORE, MV_NEW_AFTER, MV_NONE } mvis_e;
  typedef enum logic [2:0] { TV_T0_RD, TV_T0_WR, TV_T0_SF, TV_T1_RD, TV_T1_WR, TV_T1_SF, TV_NONE } tvm_e;

  // ---------------------------------------------------------------------------
  // satp     : CSR 0x180 commit (written value / csr_regfile_i.satp_q one cycle
  //            later), reset value observed on the first cycle out of reset.
  // PTW      : `CVA6_COV_MMU.i_ptw (pte at PTE lookup, ptw_lvl_q:
  //            LVL1=1GiB->Sv39 level 2, LVL2=2MiB->level 1, LVL3=4KiB->level 0,
  //            itlb/dtlb_update_o, ptw_error_o, req_port_o.data_we for A/D).
  // DTLB hit : `CVA6_COV_MMU.dtlb_pte_q / lsu_vaddr_q when lsu_req_q && dtlb_hit_q.
  // Non-canonical VA (COV-065): TRAP with an access/page-fault cause whose
  //            tval is non-canonical while translation is on. pulp-v1.0.0
  //            reports access faults 1/5/7 (fetch: mmu.sv, data:
  //            load_store_unit.sv overflow) -> bin hit, DEV_065 reported.
  // PTE permission / A/D scenarios use the PTE last seen for the accessed VPN.
  // SFENCE.VMA mapping visibility: a committed SD to the physical address of a
  //            PTE that was used by an earlier walk marks the mapping modified;
  //            a DTLB hit with the old PTE before SFENCE -> old_mapping_seen,
  //            a walk returning the new PTE after SFENCE -> new_mapping_seen.
  // ---------------------------------------------------------------------------
  covergroup cg_sv39 with function sample(logic [3:0] mode, int ppnc, int asidc, bit satp_v,
                                           swscn_e sw, tscn_e ts, xacc_e xa, adscn_e ad, wupd_e wu,
                                           ppscn_e pp, sfscn_e sf, mvis_e mv, tvm_e tv);
    `CVA6_CG_OPTS("cg_sv39")
    // ---- COV-063 ------------------------------------------------------------
    cp_satp_mode : coverpoint mode iff (satp_v) {
      bins Bare = {4'h0}; bins Sv39 = {4'h8};
    }
    cp_ppn_pattern : coverpoint ppnc iff (satp_v) {
      bins ppn_0x0                    = {0};
      bins all_ones_44bit             = {1};
      bins walking_1_each_of_44_bits[] = {[2:45]};
    }
    cp_asid_pattern : coverpoint asidc iff (satp_v) {
      bins asid_0x0000                = {0};
      bins asid_0xFFFF                = {1};
      bins walking_1_each_of_16_bits[] = {[2:17]};
    }
    // ---- COV-064 ------------------------------------------------------------
    cp_satp_write_scenario : coverpoint sw {
      bins supported_Bare_write_accepted                              = {SW_BARE_OK};
      bins supported_Sv39_write_accepted                              = {SW_SV39_OK};
      bins unsupported_MODE_with_ASID_change_whole_write_dropped       = {SW_UNSUP_ASID};
      bins unsupported_MODE_with_PPN_change_whole_write_dropped        = {SW_UNSUP_PPN};
      bins unsupported_MODE_with_ASID_and_PPN_change_whole_write_dropped = {SW_UNSUP_BOTH};
    }
    // ---- COV-065 ------------------------------------------------------------
    cp_sv39_translation_scenario : coverpoint ts {
      bins L0_4KiB_leaf_success          = {TS_L0_OK};
      bins L1_superpage_aligned_success  = {TS_L1_OK};
      bins L2_superpage_aligned_success  = {TS_L2_OK};
      bins L1_superpage_misaligned_fault = {TS_L1_MIS};
      bins L2_superpage_misaligned_fault = {TS_L2_MIS};
      bins noncanonical_VA_fault         = {TS_NONCANON};
    }
    // added: "access_type={fetch,load,store} each seen on a valid translation"
    cp_translation_access_type : coverpoint xa {
      bins fetch = {XA_FETCH}; bins load = {XA_LOAD}; bins store = {XA_STORE};
    }
    // ---- COV-066 ------------------------------------------------------------
    cp_ad_access_scenario : coverpoint ad {
      bins A0_fetch_fault         = {AD_A0_FETCH};
      bins A0_load_fault          = {AD_A0_LOAD};
      bins A0_store_fault         = {AD_A0_STORE};
      bins D0_store_fault         = {AD_D0_STORE};
      bins SW_set_A_retry_success = {AD_SET_A_RETRY};
      bins SW_set_D_retry_success = {AD_SET_D_RETRY};
    }
    cp_walker_update : coverpoint wu {
      bins PTE_A_unchanged_by_HW = {WU_A};
      bins PTE_D_unchanged_by_HW = {WU_D};
    }
    // ---- COV-067 ------------------------------------------------------------
    cp_pte_permission_scenario : coverpoint pp {
      bins U_load_U_Rpage_allow          = {PP_U_LOAD_R};
      bins U_store_U_Wpage_allow         = {PP_U_STORE_W};
      bins U_fetch_U_Xpage_allow         = {PP_U_FETCH_X};
      bins S_load_U_page_SUM0_fault      = {PP_S_LOAD_U_SUM0};
      bins S_load_U_page_SUM1_allow      = {PP_S_LOAD_U_SUM1};
      bins S_load_Xonly_MXR0_fault       = {PP_S_LOAD_XO_MXR0};
      bins S_load_Xonly_MXR1_allow       = {PP_S_LOAD_XO_MXR1};
      bins reserved_or_invalid_PTE_fault = {PP_RSV_INVALID};
      bins W1_R0_reserved_fault          = {PP_W1R0};
    }
    // ---- COV-068 ------------------------------------------------------------
    cp_sfence_scope : coverpoint sf {
      bins rs1_x0_rs2_x0_global         = {SC_GLOBAL};
      bins rs1_vaddr_rs2_x0_address     = {SC_ADDR};
      bins rs1_x0_rs2_asid_asid         = {SC_ASID};
      bins rs1_vaddr_rs2_asid_addr_asid = {SC_ADDR_ASID};
    }
    cp_mapping_visibility : coverpoint mv {
      bins old_mapping_seen_before_fence = {MV_OLD_BEFORE};
      bins new_mapping_seen_after_fence  = {MV_NEW_AFTER};
    }
    // ---- COV-069 ------------------------------------------------------------
    cp_tvm_vmop_scenario : coverpoint tv {
      bins TVM0_S_satp_read_allowed            = {TV_T0_RD};
      bins TVM0_S_satp_write_allowed           = {TV_T0_WR};
      bins TVM0_S_SFENCE_allowed               = {TV_T0_SF};
      bins TVM1_S_satp_read_IllegalInstruction  = {TV_T1_RD};
      bins TVM1_S_satp_write_IllegalInstruction = {TV_T1_WR};
      bins TVM1_S_SFENCE_IllegalInstruction     = {TV_T1_SF};
    }
  endgroup

  cg_sv39 cg_sv39_i = new();

  task automatic s(logic [3:0] mode = 0, int ppnc = -1, int asidc = -1, bit satp_v = 0,
                   swscn_e sw = SW_NONE, tscn_e ts = TS_NONE, xacc_e xa = XA_NONE, adscn_e ad = AD_NONE,
                   wupd_e wu = WU_NONE, ppscn_e pp = PP_NONE, sfscn_e sf = SC_NONE, mvis_e mv = MV_NONE,
                   tvm_e tv = TV_NONE);
    cg_sv39_i.sample(mode, ppnc, asidc, satp_v, sw, ts, xa, ad, wu, pp, sf, mv, tv);
  endtask

  // ---- trackers ---------------------------------------------------------------
  typedef struct packed { logic [55:0] pte_pa; riscv::pte_t pte; } vpn_ent_t;
  vpn_ent_t        vpn_map   [logic [26:0]];   // last leaf PTE seen per VPN
  bit              vpn_bad   [logic [26:0]];   // last walk for VPN hit an invalid / reserved PTE
  bit              vpn_w1r0  [logic [26:0]];
  adscn_e          ad_fault  [logic [26:0]];   // last A/D fault per VPN
  logic [26:0]     pa2vpn    [logic [55:0]];   // PTE physical address -> VPN
  riscv::pte_t     mod_pte   [logic [26:0]];   // modified (new) PTE value, pending SFENCE
  int unsigned     mod_epoch [logic [26:0]];
  int unsigned     sfence_epoch;
  bit              first_cycle;
  // satp write pending readback
  bit              sw_pend; riscv::satp_t sw_pre, sw_wv;
  // PTW pending classification (confirmed by ptw_error next cycle)
  bit              pend_mis_v; tscn_e pend_mis; bit pend_ad_v; adscn_e pend_ad; logic [26:0] pend_vpn;
  bit              pend_bad_v; bit pend_bad_w1r0;
  bit              ptw_wrote;

  function automatic bit noncanon(logic [63:0] va); return !((&va[63:38]) || !(|va[63:38])); endfunction

  task automatic pte_perm(cov_rec_t r, bit trapped, logic [63:0] cause, bit is_fetch);
    logic [63:0]      va;
    logic [26:0]      vpn;
    riscv::pte_t      p;
    riscv::priv_lvl_t pr;
    bit               ld, st, pf;
    va  = is_fetch ? r.pc : (is_atomic(r.mn) ? r.opa : r.vaddr);
    vpn = va[38:12];
    pf  = trapped && (cause inside {riscv::INSTR_PAGE_FAULT, riscv::LOAD_PAGE_FAULT, riscv::STORE_PAGE_FAULT});
    if (pf && vpn_bad.exists(vpn) && vpn_bad[vpn]) begin
      s(.pp(vpn_w1r0[vpn] ? PP_W1R0 : PP_RSV_INVALID));
      return;
    end
    if (!vpn_map.exists(vpn)) return;
    p  = vpn_map[vpn].pte;
    ld = !is_fetch && (is_load_mn(r.mn) || is_fp_load(r.mn));
    st = !is_fetch && is_any_store(r.mn);
    pr = (!is_fetch && cif.st.mstatus.mprv) ? cif.st.mstatus.mpp : r.priv;
    if (pr == riscv::PRIV_LVL_U) begin
      if (ld && p.u && p.r && !trapped)       s(.pp(PP_U_LOAD_R));
      if (st && p.u && p.w && !trapped)       s(.pp(PP_U_STORE_W));
      if (is_fetch && p.u && p.x && !trapped) s(.pp(PP_U_FETCH_X));
    end
    if (pr == riscv::PRIV_LVL_S && ld) begin
      if (p.u && p.r && !cif.st.mstatus.sum &&  pf)       s(.pp(PP_S_LOAD_U_SUM0));
      if (p.u && p.r &&  cif.st.mstatus.sum && !trapped)  s(.pp(PP_S_LOAD_U_SUM1));
      if (!p.u && !p.r && p.x && !cif.st.mstatus.mxr &&  pf)      s(.pp(PP_S_LOAD_XO_MXR0));
      if (!p.u && !p.r && p.x &&  cif.st.mstatus.mxr && !trapped) s(.pp(PP_S_LOAD_XO_MXR1));
    end
  endtask

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      vpn_map.delete(); vpn_bad.delete(); vpn_w1r0.delete(); ad_fault.delete();
      pa2vpn.delete(); mod_pte.delete(); mod_epoch.delete();
      sfence_epoch = 0; first_cycle = 1'b1; sw_pend = 1'b0;
      pend_mis_v = 1'b0; pend_ad_v = 1'b0; pend_bad_v = 1'b0; ptw_wrote = 1'b0;
    end else begin
      cov_csr_t c;
      c = cif.csr;
      // ------------------------------------------------ reset value (COV-063)
      if (first_cycle) begin
        s(.mode(cif.st.satp.mode), .satp_v(1'b1));
        first_cycle = 1'b0;
      end
      // ------------------------------------------------ satp write readback (COV-064)
      if (sw_pend) begin
        riscv::satp_t post;
        post = cif.st.satp;
        if (sw_wv.mode == 4'h0 && post.mode == 4'h0 && post.ppn == sw_wv.ppn) s(.sw(SW_BARE_OK));
        if (sw_wv.mode == 4'h8 && post.mode == 4'h8 && post.ppn == sw_wv.ppn) s(.sw(SW_SV39_OK));
        if (!(sw_wv.mode inside {4'h0, 4'h8}) && post == sw_pre) begin
          bit da, dp;
          da = sw_wv.asid != sw_pre.asid;
          dp = sw_wv.ppn  != sw_pre.ppn;
          if (da && !dp) s(.sw(SW_UNSUP_ASID));
          if (dp && !da) s(.sw(SW_UNSUP_PPN));
          if (da &&  dp) s(.sw(SW_UNSUP_BOTH));
        end
        if (post.mode inside {4'h0, 4'h8} && post != sw_pre) s(.mode(post.mode), .satp_v(1'b1));
        sw_pend = 1'b0;
      end
      if (c.valid && c.addr == 12'h180) begin
        // TVM gate (COV-069)
        if (c.priv == riscv::PRIV_LVL_S) begin
          bit wr;
          wr = (c.kind != CK_READ);
          if (!cif.st.mstatus.tvm && !c.illegal) s(.tv(wr ? TV_T0_WR : TV_T0_RD));
          if ( cif.st.mstatus.tvm &&  c.illegal) s(.tv(wr ? TV_T1_WR : TV_T1_RD));
        end
        if (!c.illegal && c.kind != CK_READ) begin
          riscv::satp_t wv;
          wv = riscv::satp_t'(c.wval);
          s(.ppnc(walk_code(wv.ppn, 44)), .asidc(walk_code(wv.asid, 16)), .satp_v(1'b1), .mode(cif.st.satp.mode));
          sw_pend = 1'b1; sw_pre = cif.st.satp; sw_wv = wv;
        end
      end
      // ------------------------------------------------ PTW observations
      if (pend_mis_v && cif.ptw_error) s(.ts(pend_mis));
      if (pend_ad_v  && cif.ptw_error) begin
        s(.ad(pend_ad));
        ad_fault[pend_vpn] = pend_ad;
        if (!ptw_wrote) s(.wu(pend_ad == AD_D0_STORE ? WU_D : WU_A));
      end
      if (pend_bad_v && cif.ptw_error) begin
        vpn_bad[pend_vpn]  = 1'b1;
        vpn_w1r0[pend_vpn] = pend_bad_w1r0;
      end
      pend_mis_v = 1'b0; pend_ad_v = 1'b0; pend_bad_v = 1'b0;
      if (!cif.ptw_active) ptw_wrote = 1'b0;
      if (cif.ptw_wr_v)    ptw_wrote = 1'b1;
      if (cif.ptw_active && cif.ptw_rvalid) begin
        riscv::pte_t p;
        logic [26:0] vpn;
        p   = cif.ptw_pte;
        vpn = cif.ptw_vaddr[38:12];
        if (!p.v || (!p.r && p.w)) begin
          pend_bad_v = 1'b1; pend_bad_w1r0 = p.v && p.w && !p.r; pend_vpn = vpn;
        end else if (p.r || p.x) begin
          vpn_ent_t e;
          e.pte_pa = cif.ptw_pptr; e.pte = p;
          vpn_map[vpn]          = e;
          pa2vpn[cif.ptw_pptr]  = vpn;
          vpn_bad[vpn]          = 1'b0;
          if (cif.ptw_lvl == 2'd0 && p.ppn[17:0] != '0) begin pend_mis_v = 1'b1; pend_mis = TS_L2_MIS; end
          if (cif.ptw_lvl == 2'd1 && p.ppn[8:0]  != '0) begin pend_mis_v = 1'b1; pend_mis = TS_L1_MIS; end
          if (!p.a) begin
            pend_ad_v = 1'b1; pend_vpn = vpn;
            pend_ad   = cif.ptw_instr ? AD_A0_FETCH : (cif.ptw_is_store ? AD_A0_STORE : AD_A0_LOAD);
          end else if (!cif.ptw_instr && cif.ptw_is_store && !p.d) begin
            pend_ad_v = 1'b1; pend_vpn = vpn; pend_ad = AD_D0_STORE;
          end
          // new mapping after SFENCE (COV-068)
          if (mod_pte.exists(vpn) && mod_pte[vpn] == p && sfence_epoch > mod_epoch[vpn]) begin
            s(.mv(MV_NEW_AFTER));
            mod_pte.delete(vpn);
          end
        end
      end
      // successful TLB refills
      if (cif.itlb_upd.valid || cif.dtlb_upd.valid) begin
        tlb_update_t_wrap: begin
          ariane_pkg::tlb_update_t u;
          logic [26:0] vpn;
          u   = cif.itlb_upd.valid ? cif.itlb_upd : cif.dtlb_upd;
          vpn = cif.ptw_vaddr[38:12];
          s(.ts(u.is_1G ? TS_L2_OK : (u.is_2M ? TS_L1_OK : TS_L0_OK)),
            .xa(cif.itlb_upd.valid ? XA_FETCH : (cif.ptw_is_store ? XA_STORE : XA_LOAD)));
          if (ad_fault.exists(vpn)) begin
            if (ad_fault[vpn] inside {AD_A0_FETCH, AD_A0_LOAD, AD_A0_STORE} && u.content.a) s(.ad(AD_SET_A_RETRY));
            if (ad_fault[vpn] == AD_D0_STORE && u.content.d)                                s(.ad(AD_SET_D_RETRY));
            ad_fault.delete(vpn);
          end
        end
      end
      // DTLB hit: refresh PTE map, detect stale mapping use before SFENCE
      if (cif.dtlb_hit_v) begin
        logic [26:0] vpn;
        vpn = cif.dtlb_vaddr[38:12];
        if (mod_pte.exists(vpn) && vpn_map.exists(vpn) && cif.dtlb_pte == vpn_map[vpn].pte &&
            cif.dtlb_pte != mod_pte[vpn] && sfence_epoch == mod_epoch[vpn])
          s(.mv(MV_OLD_BEFORE));
        if (vpn_map.exists(vpn)) vpn_map[vpn].pte = cif.dtlb_pte;
      end
      // ------------------------------------------------ retire / trap side
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid) begin
          if (r.mn == I_SFENCE_VMA) begin
            sfence_epoch++;
            s(.sf(r.rs1 == 0 ? (r.rs2 == 0 ? SC_GLOBAL : SC_ASID) : (r.rs2 == 0 ? SC_ADDR : SC_ADDR_ASID)));
            if (r.priv == riscv::PRIV_LVL_S && !cif.st.mstatus.tvm) s(.tv(TV_T0_SF));
          end
          if (cif.st.en_xlat) pte_perm(r, 1'b0, '0, 1'b1);
          if (r.ops_vld && is_mem(r.mn) && r.ldst_xlat) pte_perm(r, 1'b0, '0, 1'b0);
          // PTE modification by software (SD to a known PTE address, untranslated)
          if (r.ops_vld && r.mn == I_SD && !r.ldst_xlat && pa2vpn.exists(r.vaddr[55:0])) begin
            logic [26:0] vpn;
            vpn = pa2vpn[r.vaddr[55:0]];
            if (vpn_map.exists(vpn) && riscv::pte_t'(r.opb) != vpn_map[vpn].pte) begin
              mod_pte[vpn]   = riscv::pte_t'(r.opb);
              mod_epoch[vpn] = sfence_epoch;
            end
          end
        end
      end
      if (cif.trap.valid && !cif.trap.is_irq) begin
        cov_rec_t r;
        r = cif.trap.rec;
        if (r.raw_vld && r.mn == I_SFENCE_VMA && cif.trap.cause == riscv::ILLEGAL_INSTR &&
            cif.trap.pre_priv == riscv::PRIV_LVL_S && cif.st.mstatus.tvm)
          s(.tv(TV_T1_SF));
        if (cif.trap.cause inside {riscv::INSTR_ACCESS_FAULT, riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT,
                                   riscv::INSTR_PAGE_FAULT, riscv::LOAD_PAGE_FAULT, riscv::STORE_PAGE_FAULT} &&
            noncanon(cif.trap.tval) && (cif.st.en_xlat || cif.st.en_ldst_xlat)) begin
          s(.ts(TS_NONCANON));
          // pulp-v1.0.0: fetch (mmu.sv) and load/store (load_store_unit.sv
          // "overflow") raise ACCESS faults 1/5/7; Sv39 spec requires page faults.
          if (cif.trap.cause inside {riscv::INSTR_ACCESS_FAULT, riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT})
            dev_note(DEV_065_NONCANON_ACCESS_FAULT,
                     $sformatf("non-canonical VA 0x%0h @pc=0x%0h -> cause %0d (Sv39: page fault %0d)",
                               cif.trap.tval, r.pc, cif.trap.cause,
                               (cif.trap.cause == riscv::INSTR_ACCESS_FAULT) ? 12 :
                               (cif.trap.cause == riscv::LD_ACCESS_FAULT) ? 13 : 15));
        end
        if (cif.st.en_xlat && cif.trap.cause == riscv::INSTR_PAGE_FAULT) pte_perm(r, 1'b1, cif.trap.cause, 1'b1);
        if (r.ops_vld && r.raw_vld && is_mem(r.mn) && r.ldst_xlat) pte_perm(r, 1'b1, cif.trap.cause, 1'b0);
      end
    end
  end

endmodule
