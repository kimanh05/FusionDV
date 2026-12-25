// =============================================================================
// atomic_cov.sv  -  COV-015/016/019 cg_atomic, COV-017/018 cg_atomic_permission
// =============================================================================
`include "cva6_cov_defines.svh"
module atomic_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [1:0] { K_LR, K_SC, K_AMO, K_NONE } akind_e;
  typedef enum logic [2:0] { CAP_RAM, CAP_CC, CAP_MMIO, CAP_ROM, CAP_NONE } acap_e;
  typedef enum logic [3:0] {
    P_LR_R_allowed, P_LR_R_denied, P_SC_W_allowed, P_SC_W_denied, P_LRSC_region_allowed, P_LRSC_region_denied,
    P_AMO_W_allowed, P_AMO_W_denied, P_AMO_region_allowed, P_AMO_region_denied, P_PERM_NONE
  } aperm_e;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(0) of an atomic (CVA6 retires AMOs only on port 0, gated by
  //         amo_resp_i.ack; wdata_o[0] = amo_resp.result) or TRAP on an atomic.
  // SAMPLE: exact opcode + aq/rl from the raw word, address = rs1 value captured
  //         at lsu_valid (== store_unit amo_req_o.operand_a in Bare mode),
  //         SC status = rd value at retire.
  // ---------------------------------------------------------------------------
  covergroup cg_atomic with function sample(rv_instr_e mn, akind_e kind, bit retired,
                                             logic [63:0] res, logic [1:0] aqrl, acap_e cap);
    `CVA6_CG_OPTS("cg_atomic")
    // ---- COV-015 ------------------------------------------------------------
    cp_lrsc_opcode : coverpoint mn iff (retired) {
      bins LR_W = {I_LR_W}; bins LR_D = {I_LR_D}; bins SC_W = {I_SC_W}; bins SC_D = {I_SC_D};
    }
    cp_width : coverpoint (mn inside {I_LR_D, I_SC_D}) iff (retired && kind inside {K_LR, K_SC}) {
      bins W = {1'b0};
      bins D = {1'b1};
    }
    cp_sc_outcome : coverpoint (res == 64'd0) iff (kind == K_SC && retired) {
      bins success = {1'b1};   // rd == 0
      bins failure = {1'b0};   // rd != 0
    }
    // ---- COV-016 ------------------------------------------------------------
    cp_amo_opcode_width : coverpoint mn iff (retired) {
      bins AMOSWAP_W = {I_AMOSWAP_W}; bins AMOSWAP_D = {I_AMOSWAP_D};
      bins AMOADD_W  = {I_AMOADD_W};  bins AMOADD_D  = {I_AMOADD_D};
      bins AMOXOR_W  = {I_AMOXOR_W};  bins AMOXOR_D  = {I_AMOXOR_D};
      bins AMOAND_W  = {I_AMOAND_W};  bins AMOAND_D  = {I_AMOAND_D};
      bins AMOOR_W   = {I_AMOOR_W};   bins AMOOR_D   = {I_AMOOR_D};
      bins AMOMIN_W  = {I_AMOMIN_W};  bins AMOMIN_D  = {I_AMOMIN_D};
      bins AMOMAX_W  = {I_AMOMAX_W};  bins AMOMAX_D  = {I_AMOMAX_D};
      bins AMOMINU_W = {I_AMOMINU_W}; bins AMOMINU_D = {I_AMOMINU_D};
      bins AMOMAXU_W = {I_AMOMAXU_W}; bins AMOMAXU_D = {I_AMOMAXU_D};
    }
    // ---- COV-019 ------------------------------------------------------------
    cp_atomic_kind : coverpoint kind {
      bins LR = {K_LR}; bins SC = {K_SC}; bins AMO = {K_AMO};
    }
    cp_aq_rl : coverpoint aqrl iff (kind != K_NONE) {
      bins aqrl_00 = {2'b00}; bins aqrl_01 = {2'b01}; bins aqrl_10 = {2'b10}; bins aqrl_11 = {2'b11};
    }
    cp_region_capability : coverpoint cap iff (kind != K_NONE) {
      bins main_RAM_LRSC_AMO         = {CAP_RAM};
      bins cache_controlled_LRSC_AMO = {CAP_CC};
      bins MMIO_AMO_no_LRSC          = {CAP_MMIO};
      bins BootROM_no_AMO_no_LRSC    = {CAP_ROM};
    }
    // added: every region with each atomic kind (expected-deny pairs included)
    cross_atomic_kind_region : cross cp_atomic_kind, cp_region_capability;
    // added: all aq/rl encodings on at least one RAM case
    cross_aq_rl_main_ram : cross cp_aq_rl, cp_region_capability {
      ignore_bins not_ram = binsof(cp_region_capability) intersect {CAP_CC, CAP_MMIO, CAP_ROM};
    }
  endgroup

  // ---------------------------------------------------------------------------
  // COV-017 / COV-018.  allowed = RETIRE; denied = TRAP with access/page fault.
  //   *_R_/_W_ (permission) : denied by page permission (cause 13/15) or, where
  //                           a PMP exists, by an access fault on a region that
  //                           is otherwise LR/SC/AMO capable
  //   *_region_*            : region attribute (memory map) allows / forbids
  // pulp-v1.0.0 checks data accesses against PMP only (mmu i_pmp_data); there is
  // no memory-map (PMA) attribute check on the data side -> *_region_denied NA.
  // NOTE: LR is executed by the store unit (fu=STORE) -> the PMP/page check uses
  // the WRITE access type, so LR on a R-only region faults (see COV-060).
  // ---------------------------------------------------------------------------
  covergroup cg_atomic_permission with function sample(aperm_e scn, bit is_amo, logic [1:0] aqrl);
    `CVA6_CG_OPTS("cg_atomic_permission")
    cp_lrsc_permission_scenario : coverpoint scn iff (!is_amo) {
      bins LR_R_allowed        = {P_LR_R_allowed};
      bins LR_R_denied         = {P_LR_R_denied};
      bins SC_W_allowed        = {P_SC_W_allowed};
      bins SC_W_denied         = {P_SC_W_denied};
      bins LRSC_region_allowed = {P_LRSC_region_allowed};
      `CVA6_COV_NA_BINS LRSC_region_denied = {P_LRSC_region_denied}; // NA: no data-side PMA check in RTL
    }
    cp_amo_permission_scenario : coverpoint scn iff (is_amo) {
      bins AMO_W_allowed      = {P_AMO_W_allowed};
      bins AMO_W_denied       = {P_AMO_W_denied};
      bins AMO_region_allowed = {P_AMO_region_allowed};
      `CVA6_COV_NA_BINS AMO_region_denied = {P_AMO_region_denied};   // NA: no data-side PMA check in RTL
    }
    cp_aq_rl : coverpoint aqrl {
      bins aqrl_00 = {2'b00}; bins aqrl_01 = {2'b01}; bins aqrl_10 = {2'b10}; bins aqrl_11 = {2'b11};
    }
    // added: COV-017 needs aq/rl on LR/SC, COV-018 on AMO
    cp_atomic_class : coverpoint is_amo {
      bins LRSC = {1'b0};
      bins AMO  = {1'b1};
    }
    cross_aq_rl_atomic_class : cross cp_aq_rl, cp_atomic_class;
  endgroup

  cg_atomic            cg_atomic_i            = new();
  cg_atomic_permission cg_atomic_permission_i = new();

  function automatic acap_e cap_of(logic [63:0] a);
    case (region_of(a))
      R_RAM:     return CAP_RAM;
      R_CC:      return CAP_CC;
      R_BOOTROM: return CAP_ROM;
      R_UART, R_PLIC, R_CLINT, R_CTRL, R_RESET, R_CLOCK, R_PERIPH: return CAP_MMIO;
      default:   return CAP_NONE;
    endcase
  endfunction

  function automatic akind_e kind_of(rv_instr_e m);
    if (is_lr(m))      return K_LR;
    if (is_sc(m))      return K_SC;
    if (is_amo_rmw(m)) return K_AMO;
    return K_NONE;
  endfunction

  task automatic do_sample(cov_rec_t r, bit retired, logic [63:0] cause);
    akind_e k;
    acap_e  cap;
    bit     region_ok, page_den, acc_den;
    k = kind_of(r.mn);
    if (k == K_NONE) return;
    cap = cap_of(r.opa);
    cg_atomic_i.sample(r.mn, k, retired, r.result, r.raw[26:25], cap);
    // permission scenarios
    region_ok = (k == K_AMO) ? (cap inside {CAP_RAM, CAP_CC, CAP_MMIO}) : (cap inside {CAP_RAM, CAP_CC});
    page_den  = !retired && (cause inside {riscv::LOAD_PAGE_FAULT, riscv::STORE_PAGE_FAULT});
    acc_den   = !retired && (cause inside {riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT});
    case (k)
      K_LR: begin
        if (retired)                      cg_atomic_permission_i.sample(P_LR_R_allowed, 1'b0, r.raw[26:25]);
        if (page_den || (acc_den && region_ok)) cg_atomic_permission_i.sample(P_LR_R_denied, 1'b0, r.raw[26:25]);
      end
      K_SC: begin
        if (retired)                      cg_atomic_permission_i.sample(P_SC_W_allowed, 1'b0, r.raw[26:25]);
        if (page_den || (acc_den && region_ok)) cg_atomic_permission_i.sample(P_SC_W_denied, 1'b0, r.raw[26:25]);
      end
      K_AMO: begin
        if (retired)                      cg_atomic_permission_i.sample(P_AMO_W_allowed, 1'b1, r.raw[26:25]);
        if (page_den || (acc_den && region_ok)) cg_atomic_permission_i.sample(P_AMO_W_denied, 1'b1, r.raw[26:25]);
        if (retired && region_ok)         cg_atomic_permission_i.sample(P_AMO_region_allowed, 1'b1, r.raw[26:25]);
        if (acc_den && !region_ok)        cg_atomic_permission_i.sample(P_AMO_region_denied, 1'b1, r.raw[26:25]);
      end
      default: ;
    endcase
    if (k inside {K_LR, K_SC}) begin
      if (retired && region_ok)  cg_atomic_permission_i.sample(P_LRSC_region_allowed, 1'b0, r.raw[26:25]);
      if (acc_den && !region_ok) cg_atomic_permission_i.sample(P_LRSC_region_denied,  1'b0, r.raw[26:25]);
    end
  endtask

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++)
        if (cif.ret[i].valid && cif.ret[i].ops_vld && is_atomic(cif.ret[i].mn))
          do_sample(cif.ret[i], 1'b1, '0);
      if (cif.trap.valid && !cif.trap.is_irq && !cif.trap.in_dbg &&
          cif.trap.rec.ops_vld && is_atomic(cif.trap.rec.mn))
        do_sample(cif.trap.rec, 1'b0, cif.trap.cause);
    end
  end

endmodule
