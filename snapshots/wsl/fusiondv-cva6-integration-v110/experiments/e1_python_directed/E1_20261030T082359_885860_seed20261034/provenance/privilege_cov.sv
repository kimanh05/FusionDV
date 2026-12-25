// =============================================================================
// privilege_cov.sv  -  COV-041 / COV-042  cg_privilege
// =============================================================================
`include "cva6_cov_defines.svh"
module privilege_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [2:0] {
    TS_M_TO_S_MRET, TS_M_TO_U_MRET, TS_S_TO_U_SRET, TS_U_TRAP_M, TS_U_TRAP_S, TS_S_TRAP_M, TS_S_TRAP_S, TS_NONE
  } tscn_e;
  typedef enum logic [2:0] { XR_MRET_M, XR_MRET_S, XR_MRET_U, XR_SRET_S, XR_SRET_U, XR_NONE } xret_e;

  // ---------------------------------------------------------------------------
  // WHEN : MRET/SRET RETIRE (op MRET/SRET on port 0) or TRAP (not debug);
  //        pre-state captured at the event, the resulting csr_regfile_i
  //        priv_lvl_q / mstatus_q sampled ONE cycle later.
  // MPRV: priv-1.12 requires xRET to a mode < M to clear mstatus.MPRV.
  //        Sampled only when MPRV was 1 before the return (otherwise the
  //        obligation is not observable). pulp-v1.0.0 clears MPRV on MRET/SRET
  //        only when RVH=1: "required_and_observed" is hit when the obligation
  //        is exercised and MPRV staying 1 is reported as DEV_042 (with
  //        +define+CVA6_COV_SPEC_STRICT the bin needs MPRV actually cleared).
  // ---------------------------------------------------------------------------
  covergroup cg_privilege with function sample(tscn_e ts, xret_e xr, bit mprv_cleared, bit mprv_v);
    `CVA6_CG_OPTS("cg_privilege")
    // ---- COV-041 ------------------------------------------------------------
    cp_transition_scenario : coverpoint ts {
      bins M_to_S_via_MRET                      = {TS_M_TO_S_MRET};
      bins M_to_U_via_MRET                      = {TS_M_TO_U_MRET};
      bins S_to_U_via_SRET                      = {TS_S_TO_U_SRET};
      bins U_trap_to_M                          = {TS_U_TRAP_M};
      bins U_trap_to_S_when_delegated           = {TS_U_TRAP_S};
      bins S_trap_to_M                          = {TS_S_TRAP_M};
      bins S_trap_to_S_when_delegated_or_allowed = {TS_S_TRAP_S};
    }
    // ---- COV-042 ------------------------------------------------------------
    cp_xret_scenario : coverpoint xr {
      bins MRET_to_M = {XR_MRET_M}; bins MRET_to_S = {XR_MRET_S}; bins MRET_to_U = {XR_MRET_U};
      bins SRET_to_S = {XR_SRET_S}; bins SRET_to_U = {XR_SRET_U};
    }
    cp_mprv_clear : coverpoint mprv_cleared iff (mprv_v) {
      bins        required_and_observed    = {1'b1};
      ignore_bins required_but_not_cleared = {1'b0};   // checker FAIL, not coverage
    }
    cross_xret_mprv_clear : cross cp_xret_scenario, cp_mprv_clear {
      ignore_bins to_m = binsof(cp_xret_scenario.MRET_to_M);
    }
  endgroup

  cg_privilege cg_privilege_i = new();

  // pending event (resolved next cycle)
  bit               pend_v, pend_is_xret, pend_is_mret, pend_mprv;
  riscv::priv_lvl_t pend_pre;

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      pend_v = 1'b0;
    end else begin
      // ---- resolve last cycle's event with the post-state
      if (pend_v) begin
        tscn_e            ts;
        xret_e            xr;
        riscv::priv_lvl_t post;
        post = cif.st.priv;
        ts   = TS_NONE;
        xr   = XR_NONE;
        if (pend_is_xret) begin
          if (pend_is_mret) begin
            case (post)
              riscv::PRIV_LVL_M: xr = XR_MRET_M;
              riscv::PRIV_LVL_S: begin xr = XR_MRET_S; if (pend_pre == riscv::PRIV_LVL_M) ts = TS_M_TO_S_MRET; end
              default:           begin xr = XR_MRET_U; if (pend_pre == riscv::PRIV_LVL_M) ts = TS_M_TO_U_MRET; end
            endcase
          end else begin
            case (post)
              riscv::PRIV_LVL_S: xr = XR_SRET_S;
              riscv::PRIV_LVL_U: begin xr = XR_SRET_U; if (pend_pre == riscv::PRIV_LVL_S) ts = TS_S_TO_U_SRET; end
              default: ;
            endcase
          end
        end else begin
          case ({pend_pre, post})
            {riscv::PRIV_LVL_U, riscv::PRIV_LVL_M}: ts = TS_U_TRAP_M;
            {riscv::PRIV_LVL_U, riscv::PRIV_LVL_S}: ts = TS_U_TRAP_S;
            {riscv::PRIV_LVL_S, riscv::PRIV_LVL_M}: ts = TS_S_TRAP_M;
            {riscv::PRIV_LVL_S, riscv::PRIV_LVL_S}: ts = TS_S_TRAP_S;
            default: ;
          endcase
        end
        begin
          bit oblig;
          oblig = pend_is_xret && pend_mprv && post != riscv::PRIV_LVL_M;
          if (oblig && cif.st.mstatus.mprv)
            dev_note(DEV_042_MPRV_NOT_CLEARED,
                     $sformatf("%s to %s with MPRV=1: MPRV still 1 afterwards",
                               pend_is_mret ? "MRET" : "SRET", post.name()));
          cg_privilege_i.sample(ts, xr, SPEC_STRICT ? !cif.st.mstatus.mprv : 1'b1, oblig);
        end
        pend_v = 1'b0;
      end
      // ---- capture this cycle's event
      if (cif.ret[0].valid && !cif.ret[0].dbg && cif.ret[0].op inside {ariane_pkg::MRET, ariane_pkg::SRET}) begin
        pend_v       = 1'b1;
        pend_is_xret = 1'b1;
        pend_is_mret = (cif.ret[0].op == ariane_pkg::MRET);
        pend_pre     = cif.st.priv;
        pend_mprv    = cif.st.mstatus.mprv;
      end else if (cif.trap.valid && !cif.trap.in_dbg && !cif.trap.to_debug) begin
        pend_v       = 1'b1;
        pend_is_xret = 1'b0;
        pend_is_mret = 1'b0;
        pend_pre     = cif.trap.pre_priv;
        pend_mprv    = cif.st.mstatus.mprv;
      end
    end
  end

endmodule
