// =============================================================================
// wfi_cov.sv  -  COV-048 / COV-049  cg_wfi
// =============================================================================
`include "cva6_cov_defines.svh"
module wfi_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [2:0] { WS_M_NO_EVENT, WS_M_EVENT, WS_S_TW0, WS_U_TW0, WS_LOW_TW1, WS_NONE } wscn_e;
  typedef enum logic [1:0] { TSR_0_OK, TSR_1_ILL, TSR_NONE } tsr_e;
  typedef enum logic [2:0] { TW_M_TW0_OK, TW_M_TW1_OK, TW_LOW_TW0_OK, TW_LOW_TW1_RULE, TW_NONE } tw_e;

  // ---------------------------------------------------------------------------
  // WHEN : WFI / SRET reaching commit: RETIRE (op WFI / SRET) or TRAP cause 2 on
  //        a raw WFI / SRET word.
  // SAMPLE: csr_regfile_i.mstatus_q.TW/TSR, priv_lvl, (mip_q | SEIP line) & mie_q.
  // CVA6 decoder: S-mode WFI with TW=1 -> Illegal; U-mode WFI always Illegal;
  //                 S-mode SRET with TSR=1 -> Illegal; M-mode never gated.
  // ---------------------------------------------------------------------------
  covergroup cg_wfi with function sample(wscn_e ws, tsr_e ts, tw_e tw);
    `CVA6_CG_OPTS("cg_wfi")
    // ---- COV-048 ------------------------------------------------------------
    cp_wfi_scenario : coverpoint ws {
      bins M_WFI_no_event                            = {WS_M_NO_EVENT};
      bins M_WFI_event_pending_enabled               = {WS_M_EVENT};
      bins S_WFI_TW0                                 = {WS_S_TW0};
      bins U_WFI_TW0                                 = {WS_U_TW0};
      bins lower_priv_WFI_TW1_project_allowed_outcome = {WS_LOW_TW1};
    }
    // ---- COV-049 ------------------------------------------------------------
    cp_tsr_sret_scenario : coverpoint ts {
      bins TSR0_SRET_allowed            = {TSR_0_OK};
      bins TSR1_SRET_IllegalInstruction = {TSR_1_ILL};
    }
    cp_tw_wfi_scenario : coverpoint tw {
      bins M_WFI_TW0_allowed                  = {TW_M_TW0_OK};
      bins M_WFI_TW1_not_gated                = {TW_M_TW1_OK};
      bins lower_priv_WFI_TW0_allowed         = {TW_LOW_TW0_OK};
      bins lower_priv_WFI_TW1_project_bounded_rule = {TW_LOW_TW1_RULE};
    }
  endgroup

  cg_wfi cg_wfi_i = new();

  always `CVA6_COV_EDGE begin
    if (cif.rst_n && !cif.st.dbg) begin
      cov_rec_t         r;
      bit               ev, retired, illegal, pend;
      riscv::priv_lvl_t p;
      wscn_e            ws;
      tsr_e             ts;
      tw_e              tw;
      ev = 1'b0;
      if (cif.ret[0].valid && cif.ret[0].raw_vld && cif.ret[0].mn inside {I_WFI, I_SRET}) begin
        r = cif.ret[0]; ev = 1'b1; retired = 1'b1; illegal = 1'b0;
      end else if (cif.trap.valid && cif.trap.rec.raw_vld && cif.trap.rec.mn inside {I_WFI, I_SRET} &&
                   cif.trap.cause == riscv::ILLEGAL_INSTR) begin
        r = cif.trap.rec; ev = 1'b1; retired = 1'b0; illegal = 1'b1;
      end
      if (ev) begin
        p    = cif.st.priv;
        pend = |((cif.st.mip | (64'(cif.irq[1]) << riscv::IRQ_S_EXT)) & cif.st.mie);
        ws = WS_NONE; ts = TSR_NONE; tw = TW_NONE;
        if (r.mn == I_WFI) begin
          case (p)
            riscv::PRIV_LVL_M: begin
              ws = pend ? WS_M_EVENT : WS_M_NO_EVENT;
              if (retired) tw = cif.st.mstatus.tw ? TW_M_TW1_OK : TW_M_TW0_OK;
            end
            default: begin
              if (!cif.st.mstatus.tw) ws = (p == riscv::PRIV_LVL_S) ? WS_S_TW0 : WS_U_TW0;
              else                    ws = WS_LOW_TW1;
              if (!cif.st.mstatus.tw && retired) tw = TW_LOW_TW0_OK;
              if ( cif.st.mstatus.tw && illegal) tw = TW_LOW_TW1_RULE;
            end
          endcase
        end else if (p == riscv::PRIV_LVL_S) begin    // SRET in S-mode
          if (!cif.st.mstatus.tsr && retired) ts = TSR_0_OK;
          if ( cif.st.mstatus.tsr && illegal) ts = TSR_1_ILL;
        end
        cg_wfi_i.sample(ws, ts, tw);
      end
    end
  end

endmodule
