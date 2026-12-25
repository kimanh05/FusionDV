// =============================================================================
// cva6_cov_if.sv
// Passive bundle shared by cva6_cov_top (producer) and every *_cov module
// (consumer). All signals are driven by cva6_cov_top; consumers sample them
// in `always @(posedge cif.clk)`, i.e. the pre-edge (settled) value.
// =============================================================================
interface cva6_cov_if (input logic clk, input logic rst_n);
  import cva6_cov_pkg::*;

  // ---- architectural events --------------------------------------------------
  cov_rec_t   [NCP-1:0] ret;   // ret[i].valid = RETIRE(i) = commit_ack_o[i]
  cov_trap_t                        trap;  // TRAP = commit_stage_i.exception_o.valid (excl. debug request)
  cov_csr_t                         csr;   // CSR instruction committed / trapped (port 0 only)
  cov_state_t                       st;    // csr_regfile_i.*_q snapshot
  logic                             first_retire; // first RETIRE after reset
  logic                             head_valid;   // commit_instr_i[0].valid (ret[0] fields = commit head)
  logic                             dbg_req_taken;// debug request taken at commit (cause 24)
  logic [63:0]                      boot_addr, hart_id;
  logic [63:0]                      isa_code;     // csr_regfile_i.IsaCode (misa)

  // ---- pipeline counters (COV-004) -------------------------------------------
  logic [1:0]                       issue_cnt;   // scoreboard issue accepted this cycle
  logic [1:0]                       retire_cnt;  // popcount(commit_ack)
  logic                             br_resolve;  // branch unit resolved a branch this cycle
  ariane_pkg::bp_resolve_t          rbr;
  ariane_pkg::fu_op                 br_op;

  // ---- interrupt / debug inputs ----------------------------------------------
  logic [1:0]                       irq;         // irq_i (M ext, S ext)
  logic                             ipi, time_irq, debug_req;

  // ---- fence / flush ---------------------------------------------------------
  logic                             fence_i, fence, sfence_vma, eret;
  logic                             no_st_pending;  // no_st_pending_commit

  // ---- fence.t (controller_i) -------------------------------------------------
  logic                             fence_t;        // commit_stage_i.fence_t_o
  logic [2:0]                       ft_state;       // controller_i.fence_t_state_q (FT_* in pkg)
  logic [31:0]                      ft_ceil_meas;   // controller_i.fence_t_ceil_o (new measurement)
  logic [3:0]                       ft_drain_cnt;   // controller_i.drain_cnt
  logic                             ft_load_pad;    // controller_i.load_pad_cnt (padding trigger)
  logic                             ft_src_sel;     // fence_t_ceil[32]: 0 = MTIP edge, 1 = U-mode exit
  logic                             cache_busy;     // controller_i.cache_busy_i
  logic                             flush_dcache_ack;

  // ---- memory side -----------------------------------------------------------
  ariane_pkg::amo_req_t             amo_req;
  ariane_pkg::amo_resp_t            amo_resp;
  logic                             st_wr_v;     // store-buffer write granted by D$
  logic [63:0]                      st_wr_addr;
  logic                             ptw_wr_v;    // PTW write request (A/D update) - PTW never writes in CVA6
  logic                             bus_err;     // AXI SLVERR/DECERR response

  // ---- MMU / PTW -------------------------------------------------------------
  ariane_pkg::tlb_update_t          itlb_upd, dtlb_upd;
  logic                             ptw_error, ptw_active, ptw_instr, ptw_is_store, ptw_rvalid;
  logic                             ptw_acc_ex;  // PTW PMP access exception
  logic [1:0]                       ptw_lvl;     // 0:1GiB-level 1:2MiB-level 2:4KiB-level
  riscv::pte_t                      ptw_pte;
  logic [riscv::PLEN-1:0]           ptw_pptr;    // physical address of PTE being looked up
  logic [63:0]                      ptw_vaddr;
  logic                             dtlb_hit_v;  // translated LSU request hit the DTLB
  riscv::pte_t                      dtlb_pte;
  logic [63:0]                      dtlb_vaddr;
  logic                             dtlb_is_store;

  // ---- fetch -----------------------------------------------------------------
  logic                             fetch_req;
  logic [63:0]                      fetch_vaddr;
  logic                             fetch_valid;
  logic [63:0]                      fetch_paddr;
  ariane_pkg::exception_t           fetch_ex;

endinterface
