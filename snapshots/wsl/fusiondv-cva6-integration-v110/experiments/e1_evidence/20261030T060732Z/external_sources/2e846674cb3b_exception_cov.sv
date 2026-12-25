// =============================================================================
// exception_cov.sv  -  COV-070..075  cg_exception
// =============================================================================
`include "cva6_cov_defines.svh"
module exception_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [2:0] { LE_LD_4, LE_LD_5, LE_LD_13, LE_LR_4, LE_LR_5, LE_LR_13, LE_NONE } lexc_e;
  typedef enum logic [3:0] { SE_ST_6, SE_ST_7, SE_ST_15, SE_SC_6, SE_SC_7, SE_SC_15, SE_AMO_6, SE_AMO_7, SE_AMO_15, SE_NONE } sexc_e;
  typedef enum logic [2:0] { TC_ACC_VA, TC_PAGE_VA, TC_MIS_VA, TC_ILL_ENC, TC_EBREAK_PC, TC_ECALL_0, TC_IRQ_0, TC_NONE } tvcon_e;
  typedef enum logic [2:0] { PR_MIS_PAGE, PR_PAGE_ACC, PR_MIS_ACC, PR_FETCH, PR_ILLEGAL, PR_NONE } prio_e;

  // ---------------------------------------------------------------------------
  // WHEN : TRAP = commit_stage_i.exception_o.valid (synchronous, not Debug Mode,
  //        not an EBREAK entering Debug Mode).
  // SAMPLE: exception_o.cause/.tval, faulting op (commit_instr_i[0].op / raw
  //        word from the issue table), rs1+imm captured at lsu_valid, priv,
  //        target-priv and {m,s}tval_q one cycle after the trap.
  // Side effect (COV-072): after a store/SC/AMO fault, no store-buffer D$ write
  //        (dcache_req_ports[2] data_req&&data_we&&gnt) nor amo_req to the same
  //        8-byte granule for OBS_WINDOW cycles.
  // Priority (COV-075): simultaneous conditions = misaligned (from address) +
  //        TB hook cva6_cov_pkg::tb_fault_setup_{pc,mask}.
  // Deviations (scenario hit + dev_note, see cva6_cov_pkg SPEC_STRICT):
  //   COV-071 LR faults report 6/7/15 -> LR_cause4/5/13 by fault class.
  //   COV-074 ZERO_TVAL=0: xtval = instruction bits on EBREAK/ECALL/interrupt
  //           -> software_EBREAK_PC / ECALL_0 / interrupt_0 hit on the trap.
  // ---------------------------------------------------------------------------
  covergroup cg_exception with function sample(logic [5:0] icause, bit ie_v, lexc_e le, sexc_e se,
                                                bit sidefx, riscv::priv_lvl_t esrc, logic [5:0] ecause,
                                                riscv::priv_lvl_t etgt, bit ec_v, tvcon_e tc, prio_e pr);
    `CVA6_CG_OPTS("cg_exception")
    // ---- COV-070 ------------------------------------------------------------
    cp_instruction_exception_cause : coverpoint icause iff (ie_v) {
      bins cause1_instruction_access_fault = {6'd1};
      bins cause2_illegal_instruction      = {6'd2};
      bins cause3_breakpoint               = {6'd3};
      bins cause12_instruction_page_fault  = {6'd12};
      // NA (RVC => IALIGN=16, no injection path): document as Excluded
      `CVA6_COV_NA_BINS cause0_instruction_address_misaligned = {6'd0};
    }
    // ---- COV-071 ------------------------------------------------------------
    cp_load_exception_scenario : coverpoint le {
      bins normal_load_cause4_misaligned   = {LE_LD_4};
      bins normal_load_cause5_access_fault = {LE_LD_5};
      bins normal_load_cause13_page_fault  = {LE_LD_13};
      bins LR_cause4_misaligned            = {LE_LR_4};
      bins LR_cause5_access_fault          = {LE_LR_5};
      bins LR_cause13_page_fault_where_translation_applies = {LE_LR_13};
    }
    // ---- COV-072 ------------------------------------------------------------
    cp_store_exception_scenario : coverpoint se {
      bins store_cause6_misaligned   = {SE_ST_6};  bins store_cause7_access_fault = {SE_ST_7};
      bins store_cause15_page_fault  = {SE_ST_15};
      bins SC_cause6_misaligned      = {SE_SC_6};  bins SC_cause7_access_fault    = {SE_SC_7};
      bins SC_cause15_page_fault     = {SE_SC_15};
      bins AMO_cause6_misaligned     = {SE_AMO_6}; bins AMO_cause7_access_fault   = {SE_AMO_7};
      bins AMO_cause15_page_fault    = {SE_AMO_15};
    }
    cp_mem_side_effect : coverpoint sidefx {
      bins memory_unchanged_on_fault = {1'b1};
    }
    // ---- COV-073 ------------------------------------------------------------
    cp_ecall_source : coverpoint esrc iff (ec_v) {
      bins U = {riscv::PRIV_LVL_U}; bins S = {riscv::PRIV_LVL_S}; bins M = {riscv::PRIV_LVL_M};
    }
    cp_cause : coverpoint ecause iff (ec_v) {
      bins cause8_ecall_U = {6'd8}; bins cause9_ecall_S = {6'd9}; bins cause11_ecall_M = {6'd11};
    }
    cp_target_priv : coverpoint etgt iff (ec_v) {
      bins M = {riscv::PRIV_LVL_M}; bins S = {riscv::PRIV_LVL_S};
    }
    // added: U-ECALL delegated and non-delegated; S/M-ECALL to S impossible
    cross_ecall_source_target : cross cp_ecall_source, cp_target_priv {
      ignore_bins impossible = binsof(cp_ecall_source) intersect {riscv::PRIV_LVL_S, riscv::PRIV_LVL_M} &&
                               binsof(cp_target_priv.S);
    }
    // ---- COV-074 ------------------------------------------------------------
    cp_tval_contract_scenario : coverpoint tc {
      bins access_fault_faulting_VA            = {TC_ACC_VA};
      bins page_fault_faulting_VA              = {TC_PAGE_VA};
      bins misaligned_faulting_VA              = {TC_MIS_VA};
      bins illegal_instruction_faulting_encoding = {TC_ILL_ENC};
      bins software_EBREAK_PC                  = {TC_EBREAK_PC};
      bins ECALL_0                             = {TC_ECALL_0};
      bins interrupt_0                         = {TC_IRQ_0};
    }
    // ---- COV-075 ------------------------------------------------------------
    cp_priority_scenario : coverpoint pr {
      bins data_misaligned_plus_page_selects_misaligned   = {PR_MIS_PAGE};
      bins data_page_plus_access_selects_page             = {PR_PAGE_ACC};
      bins data_misaligned_plus_access_selects_misaligned = {PR_MIS_ACC};
      bins crafted_fetch_competing_fault_selects_highest_fetch_cause = {PR_FETCH};
      bins illegal_vs_lower_priority_condition_selects_illegal       = {PR_ILLEGAL};
    }
  endgroup

  cg_exception cg_exception_i = new();

  task automatic s(logic [5:0] icause = 0, bit ie_v = 0, lexc_e le = LE_NONE, sexc_e se = SE_NONE,
                   bit sidefx = 0, riscv::priv_lvl_t esrc = riscv::PRIV_LVL_M, logic [5:0] ecause = 0,
                   riscv::priv_lvl_t etgt = riscv::PRIV_LVL_M, bit ec_v = 0, tvcon_e tc = TC_NONE, prio_e pr = PR_NONE);
    cg_exception_i.sample(icause, ie_v, le, se, sidefx, esrc, ecause, etgt, ec_v, tc, pr);
  endtask

  // pending items
  bit          post_v;   cov_trap_t pt;
  bit          sfx_v;    int unsigned sfx_cnt; logic [55:3] sfx_gran; bit sfx_hit;

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      post_v = 1'b0; sfx_v = 1'b0;
    end else begin
      // ------------------------------------------------ side-effect window
      if (sfx_v) begin
        if (cif.st_wr_v && cif.st_wr_addr[55:3] == sfx_gran) sfx_hit = 1'b1;
        if (cif.amo_req.req && cif.amo_req.operand_a[55:3] == sfx_gran) sfx_hit = 1'b1;
        if (++sfx_cnt >= OBS_WINDOW) begin
          if (!sfx_hit) s(.sidefx(1'b1));
          sfx_v = 1'b0;
        end
      end
      // ------------------------------------------------ post-trap (tval / target)
      if (post_v) begin
        logic [63:0] tv, enc, va;
        bit          to_s;
        tvcon_e      tc;
        to_s = (cif.st.priv == riscv::PRIV_LVL_S);
        tv   = to_s ? cif.st.stval : cif.st.mtval;
        enc  = pt.rec.is_c ? {48'd0, pt.rec.raw[15:0]} : {32'd0, pt.rec.raw};
        va   = (pt.rec.ops_vld && is_mem(pt.rec.mn)) ? (is_atomic(pt.rec.mn) ? pt.rec.opa : pt.rec.vaddr) : pt.tval;
        tc   = TC_NONE;
        if (pt.is_irq) begin
          if (tv == '0) tc = TC_IRQ_0;
          else begin
            dev_note(DEV_074_IRQ_TVAL, $sformatf("interrupt cause %0d: xtval=0x%0h (expected 0)", pt.code, tv));
            if (!SPEC_STRICT) tc = TC_IRQ_0;
          end
        end else begin
          case (pt.cause)
            riscv::INSTR_ACCESS_FAULT:                     if (tv == pt.tval && (tv == pt.rec.pc || tv == pt.rec.pc + 2)) tc = TC_ACC_VA;
            riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT: if (tv == va) tc = TC_ACC_VA;
            riscv::INSTR_PAGE_FAULT:                       if (tv == pt.rec.pc || tv == pt.rec.pc + 2) tc = TC_PAGE_VA;
            riscv::LOAD_PAGE_FAULT, riscv::STORE_PAGE_FAULT: if (tv == va) tc = TC_PAGE_VA;
            riscv::INSTR_ADDR_MISALIGNED, riscv::LD_ADDR_MISALIGNED, riscv::ST_ADDR_MISALIGNED:
                                                           if (tv == va) tc = TC_MIS_VA;
            riscv::ILLEGAL_INSTR:                          if (pt.rec.raw_vld && tv == enc) tc = TC_ILL_ENC;
            riscv::BREAKPOINT:
              if (tv == pt.rec.pc) tc = TC_EBREAK_PC;
              else begin
                dev_note(DEV_074_EBREAK_TVAL,
                         $sformatf("EBREAK @pc=0x%0h: xtval=0x%0h (expected PC)", pt.rec.pc, tv));
                if (!SPEC_STRICT) tc = TC_EBREAK_PC;
              end
            riscv::ENV_CALL_UMODE, riscv::ENV_CALL_SMODE, riscv::ENV_CALL_MMODE:
              if (tv == '0) tc = TC_ECALL_0;
              else begin
                dev_note(DEV_074_ECALL_TVAL,
                         $sformatf("ECALL @pc=0x%0h: xtval=0x%0h (expected 0)", pt.rec.pc, tv));
                if (!SPEC_STRICT) tc = TC_ECALL_0;
              end
            default: ;
          endcase
        end
        s(.tc(tc));
        if (!pt.is_irq && pt.cause inside {riscv::ENV_CALL_UMODE, riscv::ENV_CALL_SMODE, riscv::ENV_CALL_MMODE})
          s(.esrc(pt.pre_priv), .ecause(pt.code), .etgt(cif.st.priv), .ec_v(1'b1));
        post_v = 1'b0;
      end
      // ------------------------------------------------ new trap
      if (cif.trap.valid && !cif.trap.in_dbg && !cif.trap.to_debug) begin
        cov_trap_t t;
        rv_instr_e m;
        t = cif.trap;
        m = t.rec.mn;
        post_v = 1'b1; pt = t;
        if (!t.is_irq) begin
          // COV-070
          if (t.code inside {6'd0, 6'd1, 6'd2, 6'd3, 6'd12}) s(.icause(t.code), .ie_v(1'b1));
          // COV-071  (classified on the decoded op; CVA6 routes LR through the store unit)
          if (t.code inside {6'd4, 6'd5, 6'd13} || (is_lr(m) && t.code inside {6'd6, 6'd7, 6'd15})) begin
            lexc_e le;
            le = LE_NONE;
            if (is_load_mn(m) || is_fp_load(m))
              le = (t.code == 6'd4) ? LE_LD_4 : (t.code == 6'd5) ? LE_LD_5 : LE_LD_13;
            if (is_lr(m)) begin
              // spec causes 4/5/13; pulp-v1.0.0 reports the store causes 6/7/15
              // (fu=STORE). Same fault class -> same bin, deviation reported.
              case (t.code)
                6'd4, 6'd6:   le = LE_LR_4;
                6'd5, 6'd7:   le = LE_LR_5;
                default:      le = LE_LR_13;   // 13 / 15
              endcase
              if (t.code inside {6'd6, 6'd7, 6'd15}) begin
                dev_note(DEV_071_LR_STORE_CAUSE,
                         $sformatf("%s @pc=0x%0h faulted with cause %0d (expected %0d)", m.name(), t.rec.pc,
                                   t.code, (t.code == 6'd6) ? 4 : (t.code == 6'd7) ? 5 : 13));
                if (SPEC_STRICT) le = LE_NONE;
              end
            end
            s(.le(le));
          end
          // COV-072
          if (t.code inside {6'd6, 6'd7, 6'd15} && (is_any_store(m) || is_sc(m) || is_amo_rmw(m))) begin
            sexc_e se;
            int    ci;
            ci = (t.code == 6'd6) ? 0 : (t.code == 6'd7) ? 1 : 2;
            if (is_any_store(m)) se = sexc_e'(int'(SE_ST_6)  + ci);
            else if (is_sc(m))   se = sexc_e'(int'(SE_SC_6)  + ci);
            else                 se = sexc_e'(int'(SE_AMO_6) + ci);
            s(.se(se));
            if (t.rec.ops_vld) begin
              sfx_v    = 1'b1; sfx_cnt = 0; sfx_hit = 1'b0;
              sfx_gran = is_atomic(m) ? t.rec.opa[55:3] : t.rec.vaddr[55:3];
            end
          end
          // COV-075
          begin
            logic [7:0]  hook;
            bit          mis, page, acc;
            int unsigned sz;
            hook = (tb_fault_setup_pc == t.rec.pc) ? tb_fault_setup_mask : 8'h00;
            sz   = 1 << mem_size_log2(m);
            mis  = hook[0] || (t.rec.ops_vld && is_mem(m) && ((t.rec.vaddr & (sz - 1)) != 0));
            page = hook[1];
            acc  = hook[2] || (t.rec.ops_vld && is_mem(m) && t.rec.ldst_xlat &&
                               !((&t.rec.vaddr[63:38]) || !(|t.rec.vaddr[63:38])));
            if (is_mem(m) && mis && page && t.code inside {6'd4, 6'd6})   s(.pr(PR_MIS_PAGE));
            if (is_mem(m) && page && acc && t.code inside {6'd13, 6'd15}) s(.pr(PR_PAGE_ACC));
            if (is_mem(m) && mis && acc && t.code inside {6'd4, 6'd6})    s(.pr(PR_MIS_ACC));
            if (hook[6] && $countones(hook & 8'h07) >= 2) begin
              logic [5:0] exp;
              exp = hook[1] ? 6'd12 : (hook[2] ? 6'd1 : 6'd0);       // page > access > misaligned
              if (t.code == exp) s(.pr(PR_FETCH));
            end
            if (hook[5] && (hook & 8'h1F) != 0 && t.code == 6'd2) s(.pr(PR_ILLEGAL));
            if (tb_fault_setup_pc == t.rec.pc) tb_fault_setup_mask = 8'h00;   // consume hook
          end
        end
      end
    end
  end

endmodule
