// =============================================================================
// cva6_cov_top.sv
// -----------------------------------------------------------------------------
// Passive coverage tap for pulp-platform/cva6 pulp-v1.0.0. Bound into module
// `cva6` by cva6_cov_bind.sv; every port is an input.
//
// Matrix sampling-point mapping (VtCPU name in matrix -> pulp-v1.0.0 signal):
//   RETIRE(i) = commit_ack_o[i] && !commit_drop_i[i]
//             -> commit_stage_i.commit_ack_o[i]          (no commit_drop in this
//                RTL; commit_ack is never raised for an excepting instruction)
//   TRAP      = commit_stage_i.exception_o.valid          (identical; cause 24 =
//                debug request is split out as dbg_req_taken)
//   i_scoreboard.orig_instr_i[j] / rvfi_issue_pointer_o[j]
//             -> issue_stage_i.i_scoreboard.orig_instr_i captured under
//                rvfi_issue_pointer_o (== issue_instr_o.trans_id) when the
//                scoreboard accepts the entry; commit_instr_i[i].ex.tval holds
//                the same word while ex.valid==0 (TvalEn=1).
//   "operand values require extra source-operand tap"
//             -> fu_data_id_ex captured at dispatch (alu/branch/lsu/mult/fpu/csr
//                valid strobes) in a table indexed by fu_data.trans_id.
//   branch outcome -> ex_stage_i.resolved_branch_o in the branch_valid cycle.
// NOTE: fence.t micro-resets the pipeline through rst_uarch_n; table entries
// are invalidated on re-issue, so they stay consistent across a fence.t.
// =============================================================================
module cva6_cov_top
  import ariane_pkg::*;
  import cva6_cov_pkg::*;
(
  input  logic                                  clk_i,
  input  logic                                  rst_ni,
  input  logic [63:0]                           boot_addr_i,
  input  logic [63:0]                           hart_id_i,
  input  logic [63:0]                           isa_code_i,
  input  logic [1:0]                            irq_i,
  input  logic                                  ipi_i,
  input  logic                                  time_irq_i,
  input  logic                                  debug_req_i,
  // ---- commit stage
  input  scoreboard_entry_t [NCP-1:0] commit_instr_i,
  input  logic [NCP-1:0]            commit_ack_i,
  input  logic [NCP-1:0][63:0]      wdata_i,
  input  logic [NCP-1:0]            we_gpr_i,
  input  logic [NCP-1:0]            we_fpr_i,
  input  exception_t                            ex_commit_i,
  input  fu_op                                  csr_op_i,
  input  logic [11:0]                           csr_addr_i,
  input  logic [63:0]                           csr_wdata_i,
  input  logic [63:0]                           csr_rdata_i,
  input  logic                                  fence_i_i,
  input  logic                                  fence_i,
  input  logic                                  sfence_vma_i,
  input  logic                                  eret_i,
  input  logic                                  fence_t_i,
  input  logic                                  no_st_pending_i,
  // ---- fence.t controller
  input  logic [2:0]                            ft_state_i,
  input  logic [31:0]                           ft_ceil_meas_i,
  input  logic [3:0]                            ft_drain_cnt_i,
  input  logic                                  ft_load_pad_i,
  input  logic                                  ft_src_sel_i,
  input  logic                                  cache_busy_i,
  input  logic                                  flush_dcache_ack_i,
  // ---- scoreboard issue (decode -> scoreboard)
  input  scoreboard_entry_t                     sb_decoded_i,
  input  logic [31:0]                           sb_orig_instr_i,
  input  logic                                  sb_decoded_valid_i,
  input  logic                                  sb_decoded_ack_i,
  input  logic [TRANS_ID_BITS-1:0]              sb_issue_tid_i,
  input  logic                                  flush_unissued_i,
  // ---- dispatch (issue_read_operands -> ex_stage)
  input  fu_data_t                              fu_data_i,
  input  logic [63:0]                           pc_ex_i,
  input  logic                                  alu_valid_i,
  input  logic                                  branch_valid_i,
  input  logic                                  lsu_valid_i,
  input  logic                                  mult_valid_i,
  input  logic                                  fpu_valid_i,
  input  logic                                  csr_valid_i,
  input  bp_resolve_t                           resolved_branch_i,
  // ---- CSR file state
  input  riscv::priv_lvl_t                      priv_lvl_i,
  input  logic                                  debug_mode_i,
  input  riscv::mstatus_rv_t                   mstatus_i,
  input  riscv::satp_t                          satp_i,
  input  logic [63:0]                           mtvec_i, stvec_i, medeleg_i, mideleg_i, mip_i, mie_i,
  input  logic [63:0]                           mepc_i, mcause_i, mtval_i, sepc_i, scause_i, stval_i,
  input  logic [63:0]                           mscratch_i, sscratch_i,
  input  riscv::dcsr_t                          dcsr_i,
  input  logic [63:0]                           dpc_i, dscratch0_i, dscratch1_i,
  input  riscv::fcsr_t                          fcsr_i,
  input  logic [63:0]                           icache_i, dcache_i, cycle_i, instret_i,
  input  logic [63:0]                           mcounteren_i, scounteren_i,
  input  logic [31:0]                           mcountinhibit_i,
  input  logic [63:0]                           fence_t_pad_i, fence_t_ceil_i,
  input  riscv::pmpcfg_t [15:0]                 pmpcfg_i,
  input  logic [15:0][riscv::PLEN-3:0]          pmpaddr_i,
  input  logic                                  wfi_i,
  input  logic                                  en_xlat_i,
  input  logic                                  en_ldst_xlat_i,
  // ---- memory side
  input  amo_req_t                              amo_req_i,
  input  amo_resp_t                             amo_resp_i,
  input  dcache_req_i_t                         st_req_i,    // store port (LSU port 2)
  input  dcache_req_o_t                         st_rsp_i,
  input  dcache_req_i_t                         ptw_req_i,   // PTW port (LSU port 0)
  input  logic                                  bus_err_i,
  // ---- MMU / PTW
  input  tlb_update_t                           itlb_upd_i,
  input  tlb_update_t                           dtlb_upd_i,
  input  logic                                  ptw_error_i,
  input  logic                                  ptw_active_i,
  input  logic                                  ptw_instr_i,
  input  logic                                  ptw_is_store_i,
  input  logic                                  ptw_rvalid_i,
  input  logic                                  ptw_acc_ex_i,
  input  logic [1:0]                            ptw_lvl_i,
  input  riscv::pte_t                           ptw_pte_i,
  input  logic [riscv::PLEN-1:0]                ptw_pptr_i,
  input  logic [63:0]                           ptw_vaddr_i,
  input  logic                                  dtlb_hit_v_i,
  input  riscv::pte_t                           dtlb_pte_i,
  input  logic [63:0]                           dtlb_vaddr_i,
  input  logic                                  dtlb_is_store_i,
  // ---- fetch
  input  icache_arsp_t                          fetch_areq_i,  // fetch_req / fetch_vaddr   (frontend -> MMU)
  input  icache_areq_t                          fetch_arsp_i   // fetch_valid / paddr / ex  (MMU -> I$)
);

  cva6_cov_if cif (.clk(clk_i), .rst_n(rst_ni));

  // ---------------------------------------------------------------------------
  // Issue-time table: raw instruction word per scoreboard slot
  // ---------------------------------------------------------------------------
  typedef struct packed {
    logic        vld;
    logic [63:0] pc;
    logic [31:0] raw;
    logic        raw_vld;
  } issue_ent_t;

  typedef struct packed {
    logic        vld;
    logic [63:0] pc;
    logic [63:0] opa, opb, imm;
    logic        xlat;
    logic        br_vld, br_taken, br_mis;
    logic [63:0] br_tgt;
  } disp_ent_t;

  issue_ent_t itab [SB_ENTRIES];
  disp_ent_t  dtab [SB_ENTRIES];

  logic dispatch;
  assign dispatch = alu_valid_i | branch_valid_i | lsu_valid_i | mult_valid_i | fpu_valid_i | csr_valid_i;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      for (int i = 0; i < SB_ENTRIES; i++) begin
        itab[i] <= '0;
        dtab[i] <= '0;
      end
    end else begin
      if (sb_decoded_valid_i && sb_decoded_ack_i && !flush_unissued_i) begin
        itab[sb_issue_tid_i].vld     <= 1'b1;
        itab[sb_issue_tid_i].pc      <= sb_decoded_i.pc;
        itab[sb_issue_tid_i].raw     <= (sb_orig_instr_i != '0) ? sb_orig_instr_i : sb_decoded_i.ex.tval[31:0];
        itab[sb_issue_tid_i].raw_vld <= !sb_decoded_i.ex.valid;
        dtab[sb_issue_tid_i].vld     <= 1'b0;  // invalidate stale dispatch data
      end
      if (dispatch) begin
        dtab[fu_data_i.trans_id].vld      <= 1'b1;
        dtab[fu_data_i.trans_id].pc       <= pc_ex_i;
        dtab[fu_data_i.trans_id].opa      <= fu_data_i.operand_a;
        dtab[fu_data_i.trans_id].opb      <= fu_data_i.operand_b;
        dtab[fu_data_i.trans_id].imm      <= fu_data_i.imm;
        dtab[fu_data_i.trans_id].xlat     <= en_ldst_xlat_i;
        dtab[fu_data_i.trans_id].br_vld   <= branch_valid_i;
        dtab[fu_data_i.trans_id].br_taken <= branch_valid_i & resolved_branch_i.is_taken;
        dtab[fu_data_i.trans_id].br_mis   <= branch_valid_i & resolved_branch_i.is_mispredict;
        dtab[fu_data_i.trans_id].br_tgt   <= resolved_branch_i.target_address;
      end
    end
  end

  // ---------------------------------------------------------------------------
  // Record builder
  // ---------------------------------------------------------------------------
  function automatic cov_rec_t build_rec(input scoreboard_entry_t s, input bit port,
                                         input logic [63:0] wd, input logic wg, input logic wf);
    cov_rec_t   r;
    issue_ent_t ie;
    disp_ent_t  de;
    logic [4:0] rd, rs1, rs2;
    r  = '0;
    ie = itab[s.trans_id];
    de = dtab[s.trans_id];
    r.port     = port;
    r.trans_id = s.trans_id;
    r.pc       = s.pc;
    r.is_c     = s.is_compressed;
    r.fu       = s.fu;
    r.op       = s.op;
    if (!s.ex.valid) begin
      r.raw = s.ex.tval[31:0]; r.raw_vld = 1'b1;
    end else if (ie.vld && ie.pc == s.pc && ie.raw_vld) begin
      r.raw = ie.raw;          r.raw_vld = 1'b1;
    end
    r.mn  = I_UNKNOWN;
    r.cmn = C_NONE;
    if (r.raw_vld) begin
      if (r.is_c) begin
        r.cmn = decode_rvc(r.raw[15:0]);
        r.mn  = c2base(r.cmn);
        c_regs(r.raw[15:0], r.cmn, rd, rs1, rs2);
      end else begin
        r.mn  = decode_rv32(r.raw);
        rv_regs(r.raw, rd, rs1, rs2);
      end
      r.rd = rd; r.rs1 = rs1; r.rs2 = rs2;
    end
    if (de.vld && de.pc == s.pc) begin
      r.ops_vld       = 1'b1;
      r.opa           = de.opa;
      r.opb           = de.opb;
      r.imm           = de.imm;
      r.vaddr         = de.opa + de.imm;
      r.ldst_xlat     = de.xlat;
      r.br_vld        = de.br_vld;
      r.br_taken      = de.br_taken;
      r.br_mispredict = de.br_mis;
      r.br_target     = de.br_tgt;
    end
    r.result = wd;
    r.we_gpr = wg;
    r.we_fpr = wf;
    r.fflags = (s.fu inside {FPU, FPU_VEC}) ? s.ex.cause[4:0] : 5'd0;
    r.rm_eff = (r.raw[14:12] == 3'b111) ? fcsr_i.frm : r.raw[14:12];
    r.priv   = priv_lvl_i;
    r.dbg    = debug_mode_i;
    return r;
  endfunction

  cov_rec_t [NCP-1:0] ret;
  cov_trap_t                      trap;
  cov_csr_t                       csr;
  cov_state_t                     st;

  always_comb begin
    for (int i = 0; i < NCP; i++) begin
      ret[i]       = build_rec(commit_instr_i[i], i[0], wdata_i[i], we_gpr_i[i], we_fpr_i[i]);
      ret[i].valid = commit_ack_i[i];
    end
  end

  // ---- trap ------------------------------------------------------------------
  always_comb begin
    logic deleg;
    trap          = '0;
    trap.rec      = build_rec(commit_instr_i[0], 1'b0, wdata_i[0], 1'b0, 1'b0);
    trap.dbg_req  = ex_commit_i.valid && (ex_commit_i.cause == riscv::DEBUG_REQUEST);
    trap.valid    = ex_commit_i.valid && !trap.dbg_req;
    trap.rec.valid= trap.valid;
    trap.cause    = ex_commit_i.cause;
    trap.tval     = ex_commit_i.tval;
    trap.is_irq   = ex_commit_i.cause[63];
    trap.code     = ex_commit_i.cause[5:0];
    trap.pre_priv = priv_lvl_i;
    trap.in_dbg   = debug_mode_i;
    deleg         = trap.is_irq ? mideleg_i[trap.code] : medeleg_i[trap.code];
    trap.tgt_priv = (deleg && priv_lvl_i != riscv::PRIV_LVL_M) ? riscv::PRIV_LVL_S : riscv::PRIV_LVL_M;
    trap.to_debug = !debug_mode_i && !trap.is_irq && (ex_commit_i.cause == riscv::BREAKPOINT) &&
                    ((priv_lvl_i == riscv::PRIV_LVL_M && dcsr_i.ebreakm) ||
                     (priv_lvl_i == riscv::PRIV_LVL_S && dcsr_i.ebreaks) ||
                     (priv_lvl_i == riscv::PRIV_LVL_U && dcsr_i.ebreaku));
  end

  // ---- CSR instruction -------------------------------------------------------
  always_comb begin
    cov_rec_t r0;
    r0          = ret[0];
    csr         = '0;
    csr.valid   = r0.raw_vld && is_csr_mn(r0.mn) &&
                  (commit_ack_i[0] || (ex_commit_i.valid && ex_commit_i.cause == riscv::ILLEGAL_INSTR));
    csr.mn      = r0.mn;
    csr.addr    = r0.raw[31:20];
    csr.rd      = r0.raw[11:7];
    csr.rs1     = r0.raw[19:15];
    csr.illegal = !commit_ack_i[0];
    case (r0.mn)
      I_CSRRW, I_CSRRWI: csr.kind = CK_WRITE;
      I_CSRRS, I_CSRRSI: csr.kind = (csr.rs1 == 5'd0) ? CK_READ : CK_SET;
      default:           csr.kind = (csr.rs1 == 5'd0) ? CK_READ : CK_CLEAR;
    endcase
    csr.operand = commit_ack_i[0] ? csr_wdata_i : r0.opa;
    csr.rdata   = csr_rdata_i;
    case (csr.kind)
      CK_WRITE: csr.wval = csr.operand;
      CK_SET:   csr.wval = csr_rdata_i | csr.operand;
      CK_CLEAR: csr.wval = csr_rdata_i & ~csr.operand;
      default:  csr.wval = csr_rdata_i;
    endcase
    csr.priv = priv_lvl_i;
    csr.dbg  = debug_mode_i;
    csr.pc   = r0.pc;
  end

  // ---- state snapshot --------------------------------------------------------
  always_comb begin
    st              = '0;
    st.priv         = priv_lvl_i;
    st.dbg          = debug_mode_i;
    st.mstatus      = mstatus_i;
    st.satp         = satp_i;
    st.mtvec        = mtvec_i;   st.stvec    = stvec_i;
    st.medeleg      = medeleg_i; st.mideleg  = mideleg_i;
    st.mip          = mip_i;     st.mie      = mie_i;
    st.mepc         = mepc_i;    st.mcause   = mcause_i;  st.mtval = mtval_i;
    st.sepc         = sepc_i;    st.scause   = scause_i;  st.stval = stval_i;
    st.mscratch     = mscratch_i; st.sscratch = sscratch_i;
    st.dcsr         = dcsr_i;    st.dpc      = dpc_i;
    st.dscratch0    = dscratch0_i; st.dscratch1 = dscratch1_i;
    st.fcsr         = fcsr_i;
    st.icache       = icache_i;  st.dcache   = dcache_i;
    st.cycle        = cycle_i;   st.instret  = instret_i;
    st.mcounteren   = mcounteren_i; st.scounteren = scounteren_i;
    st.mcountinhibit= mcountinhibit_i;
    st.fence_t_pad  = fence_t_pad_i; st.fence_t_ceil = fence_t_ceil_i;
    st.pmpcfg       = pmpcfg_i;  st.pmpaddr  = pmpaddr_i;
    st.wfi          = wfi_i;
    st.en_xlat      = en_xlat_i;
    st.en_ldst_xlat = en_ldst_xlat_i;
  end

  logic seen_retire_q;
  always_ff @(posedge clk_i or negedge rst_ni)
    if (!rst_ni) seen_retire_q <= 1'b0;
    else if (|commit_ack_i) seen_retire_q <= 1'b1;

  // ---------------------------------------------------------------------------
  // Drive the interface
  // ---------------------------------------------------------------------------
  assign cif.ret           = ret;
  assign cif.trap          = trap;
  assign cif.csr           = csr;
  assign cif.st            = st;
  assign cif.first_retire  = (|commit_ack_i) && !seen_retire_q;
  assign cif.head_valid    = commit_instr_i[0].valid;
  assign cif.dbg_req_taken = trap.dbg_req;
  assign cif.boot_addr     = boot_addr_i;
  assign cif.hart_id       = hart_id_i;
  assign cif.isa_code      = isa_code_i;

  assign cif.issue_cnt     = {1'b0, sb_decoded_valid_i & sb_decoded_ack_i & ~flush_unissued_i};
  assign cif.retire_cnt    = 2'(commit_ack_i[0]) + 2'(commit_ack_i[1]);
  assign cif.br_resolve    = branch_valid_i;
  assign cif.rbr           = resolved_branch_i;
  assign cif.br_op         = fu_data_i.operation;

  assign cif.irq           = irq_i;
  assign cif.ipi           = ipi_i;
  assign cif.time_irq      = time_irq_i;
  assign cif.debug_req     = debug_req_i;

  assign cif.fence_i       = fence_i_i;
  assign cif.fence         = fence_i;
  assign cif.sfence_vma    = sfence_vma_i;
  assign cif.eret          = eret_i;
  assign cif.no_st_pending = no_st_pending_i;
  assign cif.fence_t       = fence_t_i;
  assign cif.ft_state      = ft_state_i;
  assign cif.ft_ceil_meas  = ft_ceil_meas_i;
  assign cif.ft_drain_cnt  = ft_drain_cnt_i;
  assign cif.ft_load_pad   = ft_load_pad_i;
  assign cif.ft_src_sel    = ft_src_sel_i;
  assign cif.cache_busy    = cache_busy_i;
  assign cif.flush_dcache_ack = flush_dcache_ack_i;

  assign cif.amo_req       = amo_req_i;
  assign cif.amo_resp      = amo_resp_i;
  assign cif.st_wr_v       = st_req_i.data_req & st_req_i.data_we & st_rsp_i.data_gnt;
  assign cif.st_wr_addr    = 64'({st_req_i.address_tag, st_req_i.address_index});
  assign cif.ptw_wr_v      = ptw_req_i.data_req & ptw_req_i.data_we;
  assign cif.bus_err       = bus_err_i;

  assign cif.itlb_upd      = itlb_upd_i;
  assign cif.dtlb_upd      = dtlb_upd_i;
  assign cif.ptw_error     = ptw_error_i;
  assign cif.ptw_active    = ptw_active_i;
  assign cif.ptw_instr     = ptw_instr_i;
  assign cif.ptw_is_store  = ptw_is_store_i;
  assign cif.ptw_rvalid    = ptw_rvalid_i;
  assign cif.ptw_acc_ex    = ptw_acc_ex_i;
  assign cif.ptw_lvl       = ptw_lvl_i;
  assign cif.ptw_pte       = ptw_pte_i;
  assign cif.ptw_pptr      = ptw_pptr_i;
  assign cif.ptw_vaddr     = ptw_vaddr_i;
  assign cif.dtlb_hit_v    = dtlb_hit_v_i;
  assign cif.dtlb_pte      = dtlb_pte_i;
  assign cif.dtlb_vaddr    = dtlb_vaddr_i;
  assign cif.dtlb_is_store = dtlb_is_store_i;

  assign cif.fetch_req     = fetch_areq_i.fetch_req;
  assign cif.fetch_vaddr   = fetch_areq_i.fetch_vaddr;
  assign cif.fetch_valid   = fetch_arsp_i.fetch_valid;
  assign cif.fetch_paddr   = fetch_arsp_i.fetch_paddr;
  assign cif.fetch_ex      = fetch_arsp_i.fetch_exception;

  // ---------------------------------------------------------------------------
  // Coverage collectors - one per "Source File" column of the matrix
  // ---------------------------------------------------------------------------
  core_config_cov  u_core_config_cov  (.cif(cif)); // COV-001,003,005
  reset_boot_cov   u_reset_boot_cov   (.cif(cif)); // COV-002
  superscalar_cov  u_superscalar_cov  (.cif(cif)); // COV-004
  rv64i_cov        u_rv64i_cov        (.cif(cif)); // COV-006,007
  rv64i_mem_cov    u_rv64i_mem_cov    (.cif(cif)); // COV-008,009
  rv64i_ctrl_cov   u_rv64i_ctrl_cov   (.cif(cif)); // COV-010,011
  fence_cov        u_fence_cov        (.cif(cif)); // COV-012
  m_ext_cov        u_m_ext_cov        (.cif(cif)); // COV-013,014
  atomic_cov       u_atomic_cov       (.cif(cif)); // COV-015..019
  f_ext_cov        u_f_ext_cov        (.cif(cif)); // COV-020..024
  d_ext_cov        u_d_ext_cov        (.cif(cif)); // COV-025..029
  fp_ctrl_cov      u_fp_ctrl_cov      (.cif(cif)); // COV-030
  compressed_cov   u_compressed_cov   (.cif(cif)); // COV-031..033
  extra_isa_cov    u_extra_isa_cov    (.cif(cif)); // COV-034..037
  csr_cov          u_csr_cov          (.cif(cif)); // COV-038..040,047
  privilege_cov    u_privilege_cov    (.cif(cif)); // COV-041,042
  trap_cov         u_trap_cov         (.cif(cif)); // COV-043..046
  wfi_cov          u_wfi_cov          (.cif(cif)); // COV-048,049
  memory_map_cov   u_memory_map_cov   (.cif(cif)); // COV-050..056
  pmp_cov          u_pmp_cov          (.cif(cif)); // COV-057..062
  sv39_cov         u_sv39_cov         (.cif(cif)); // COV-063..069
  exception_cov    u_exception_cov    (.cif(cif)); // COV-070..075
  interrupt_cov    u_interrupt_cov    (.cif(cif)); // COV-076..080
  debug_cov        u_debug_cov        (.cif(cif)); // COV-081..084
  fence_t_cov      u_fence_t_cov      (.cif(cif)); // COV-085..087
  perf_cov         u_perf_cov         (.cif(cif)); // COV-088,089

  // spec-vs-RTL deviation summary (see cva6_cov_pkg::dev_note)
  final dev_summary();

endmodule
