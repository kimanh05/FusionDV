// =============================================================================
// cva6_cov_pkg.sv
// -----------------------------------------------------------------------------
// Functional-coverage support package for CVA6_Coverage_Matrix_v2.1
// Target RTL : pulp-platform/cva6 tag pulp-v1.0.0 (openhwgroup master 2024-02-23
//              + PULP fence.t/CLIC/H), target cv64a6_imafdc_sv39 with 16 PMP
//              entries (src/cov/config/cv64a6_imafdc_sv39_pmp16_config_pkg.sv):
//              RV64GC + B(Zba/Zbb/Zbc/Zbs) + Zicond + Zcb, PMP, fence.t,
//              single-issue, 2 commit ports, CVXIF enabled.
//
// Contents
//   * NA-bin control macros (bins the target RTL can never reach)
//   * Mnemonic decoders for 32-bit (RV64IMAFD + Zicsr/Zifencei + priv +
//     Zba/Zbb/Zbs/Zbc/Zicond + custom-0 fence.t) and 16-bit (RV64C + Zcb)
//   * Integer / FP32 / FP64 value classifiers
//   * CSR classification table for pulp-v1.0.0 csr_regfile
//   * Memory-map table (matrix COV-050..056) - overridable
//   * Record types exchanged between the tap (cva6_cov_top) and covergroups
//   * TB hook variables (scenario facts that RTL cannot expose by itself)
// =============================================================================

`include "cva6_cov_defines.svh"

package cva6_cov_pkg;

  // ---------------------------------------------------------------------------
  // Configuration knobs
  // ---------------------------------------------------------------------------
  localparam int unsigned NCP = cva6_config_pkg::CVA6ConfigNrCommitPorts; // commit ports
  localparam int unsigned SB_ENTRIES      = ariane_pkg::NR_SB_ENTRIES;
  localparam int unsigned TID_W           = ariane_pkg::TRANS_ID_BITS;

  // custom CSRs (riscv_pkg.sv pulp-v1.0.0)
  localparam logic [11:0] CSR_ICACHE_ADDR       = 12'h7C0;
  localparam logic [11:0] CSR_DCACHE_ADDR       = 12'h7C1;
  localparam logic [11:0] CSR_FENCE_T_PAD_ADDR  = 12'h7C3;
  localparam logic [11:0] CSR_FENCE_T_CEIL_ADDR = 12'h7C4;
  // Debug-module window (CVA6Cfg.DmBaseAddress, 4 KiB)
  localparam logic [63:0] DEBUG_BASE = 64'h0000_0000;
  localparam logic [63:0] DEBUG_SIZE = 64'h0000_1000;
  // Physical address width (riscv::PLEN); pmpaddr holds PA[PLEN-1:2]
  localparam int unsigned PA_WIDTH = riscv::PLEN;
  localparam int unsigned ASID_BITS = ariane_pkg::ASID_WIDTH;
  localparam int unsigned NR_PMP    = cva6_config_pkg::CVA6ConfigNrPMPEntries;
  localparam bit HAS_COUNTEREN      = 1'b1;
  localparam bit HAS_COUNTINHIBIT   = ariane_pkg::PERF_COUNTER_EN;
  localparam bit HAS_PMP            = (NR_PMP > 0);
  localparam int unsigned NR_HPM    = ariane_pkg::MHPMCounterNum;   // mhpmcounter3..(2+NR_HPM)
  // Observation window (cycles) used for "no-take"/"no side effect" bins
  localparam int unsigned OBS_WINDOW = 32;

  // ---------------------------------------------------------------------------
  // 32-bit instruction mnemonics
  // ---------------------------------------------------------------------------
  typedef enum logic [8:0] {
    I_UNKNOWN = 0,
    // RV64I
    I_LUI, I_AUIPC, I_JAL, I_JALR,
    I_BEQ, I_BNE, I_BLT, I_BGE, I_BLTU, I_BGEU,
    I_LB, I_LH, I_LW, I_LD, I_LBU, I_LHU, I_LWU,
    I_SB, I_SH, I_SW, I_SD,
    I_ADDI, I_SLTI, I_SLTIU, I_XORI, I_ORI, I_ANDI, I_SLLI, I_SRLI, I_SRAI,
    I_ADD, I_SUB, I_SLL, I_SLT, I_SLTU, I_XOR, I_SRL, I_SRA, I_OR, I_AND,
    I_ADDIW, I_SLLIW, I_SRLIW, I_SRAIW, I_ADDW, I_SUBW, I_SLLW, I_SRLW, I_SRAW,
    I_FENCE, I_FENCE_I,
    I_ECALL, I_EBREAK, I_MRET, I_SRET, I_DRET, I_WFI, I_SFENCE_VMA,
    I_CSRRW, I_CSRRS, I_CSRRC, I_CSRRWI, I_CSRRSI, I_CSRRCI,
    // M
    I_MUL, I_MULH, I_MULHSU, I_MULHU, I_DIV, I_DIVU, I_REM, I_REMU,
    I_MULW, I_DIVW, I_DIVUW, I_REMW, I_REMUW,
    // A
    I_LR_W, I_SC_W, I_AMOSWAP_W, I_AMOADD_W, I_AMOXOR_W, I_AMOAND_W, I_AMOOR_W,
    I_AMOMIN_W, I_AMOMAX_W, I_AMOMINU_W, I_AMOMAXU_W,
    I_LR_D, I_SC_D, I_AMOSWAP_D, I_AMOADD_D, I_AMOXOR_D, I_AMOAND_D, I_AMOOR_D,
    I_AMOMIN_D, I_AMOMAX_D, I_AMOMINU_D, I_AMOMAXU_D,
    // F
    I_FLW, I_FSW, I_FMADD_S, I_FMSUB_S, I_FNMSUB_S, I_FNMADD_S,
    I_FADD_S, I_FSUB_S, I_FMUL_S, I_FDIV_S, I_FSQRT_S,
    I_FSGNJ_S, I_FSGNJN_S, I_FSGNJX_S, I_FMIN_S, I_FMAX_S,
    I_FCVT_W_S, I_FCVT_WU_S, I_FCVT_L_S, I_FCVT_LU_S,
    I_FMV_X_W, I_FEQ_S, I_FLT_S, I_FLE_S, I_FCLASS_S,
    I_FCVT_S_W, I_FCVT_S_WU, I_FCVT_S_L, I_FCVT_S_LU, I_FMV_W_X,
    // D
    I_FLD, I_FSD, I_FMADD_D, I_FMSUB_D, I_FNMSUB_D, I_FNMADD_D,
    I_FADD_D, I_FSUB_D, I_FMUL_D, I_FDIV_D, I_FSQRT_D,
    I_FSGNJ_D, I_FSGNJN_D, I_FSGNJX_D, I_FMIN_D, I_FMAX_D,
    I_FCVT_S_D, I_FCVT_D_S,
    I_FEQ_D, I_FLT_D, I_FLE_D, I_FCLASS_D,
    I_FCVT_W_D, I_FCVT_WU_D, I_FCVT_L_D, I_FCVT_LU_D,
    I_FCVT_D_W, I_FCVT_D_WU, I_FCVT_D_L, I_FCVT_D_LU,
    I_FMV_X_D, I_FMV_D_X,
    // Zba
    I_ADD_UW, I_SH1ADD, I_SH2ADD, I_SH3ADD, I_SH1ADD_UW, I_SH2ADD_UW, I_SH3ADD_UW, I_SLLI_UW,
    // Zbb
    I_ANDN, I_ORN, I_XNOR, I_CLZ, I_CLZW, I_CTZ, I_CTZW, I_CPOP, I_CPOPW,
    I_MAX, I_MAXU, I_MIN, I_MINU, I_SEXT_B, I_SEXT_H, I_ZEXT_H,
    I_ROL, I_ROLW, I_ROR, I_RORI, I_RORIW, I_RORW, I_ORC_B, I_REV8,
    // Zbs
    I_BCLR, I_BCLRI, I_BEXT, I_BEXTI, I_BINV, I_BINVI, I_BSET, I_BSETI,
    // Zbc
    I_CLMUL, I_CLMULH, I_CLMULR,
    // Zicond
    I_CZERO_EQZ, I_CZERO_NEZ,
    // custom-0 (VtCPU / pulp fence.t)
    I_FENCE_T
  } rv_instr_e;

  // ---------------------------------------------------------------------------
  // 16-bit instruction mnemonics (RV64C + Zcb)
  // ---------------------------------------------------------------------------
  typedef enum logic [6:0] {
    C_NONE = 0, C_ILLEGAL,
    C_ADDI4SPN, C_FLD, C_LW, C_LD, C_FSD, C_SW, C_SD,
    C_NOP, C_ADDI, C_ADDIW, C_LI, C_ADDI16SP, C_LUI,
    C_SRLI, C_SRAI, C_ANDI, C_SUB, C_XOR, C_OR, C_AND, C_SUBW, C_ADDW,
    C_J, C_BEQZ, C_BNEZ,
    C_SLLI, C_FLDSP, C_LWSP, C_LDSP, C_JR, C_MV, C_EBREAK, C_JALR, C_ADD,
    C_FSDSP, C_SWSP, C_SDSP,
    // Zcb
    C_LBU, C_LHU, C_LH, C_SB, C_SH,
    C_ZEXT_B, C_SEXT_B, C_ZEXT_H, C_SEXT_H, C_ZEXT_W, C_NOT, C_MUL
  } c_instr_e;

  // ---------------------------------------------------------------------------
  // Value classes
  // ---------------------------------------------------------------------------
  typedef enum logic [2:0] {
    IC_ZERO, IC_ONE, IC_ALL_ONES, IC_MIN_S, IC_MAX_S, IC_OTHER
  } int_cls_e;

  typedef enum logic [3:0] {
    FC_POS_ZERO, FC_NEG_ZERO, FC_POS_ONE, FC_NEG_ONE, FC_POS_INF, FC_NEG_INF,
    FC_QNAN, FC_SNAN, FC_SUBN_MIN, FC_SUBN_OTHER, FC_NORM_OTHER
  } fp_cls_e;

  typedef enum logic [2:0] {
    BP_ZERO, BP_ONE, BP_ALL_ONES, BP_SPARSE, BP_DENSE, BP_OTHER
  } bitpat_e;

  typedef enum logic [2:0] { RM_RNE=3'd0, RM_RTZ=3'd1, RM_RDN=3'd2, RM_RUP=3'd3, RM_RMM=3'd4, RM_RSV5=3'd5, RM_RSV6=3'd6, RM_DYN=3'd7 } rm_e;

  // CSR classes (matrix COV-038/039)
  typedef enum logic [1:0] { CSRC_RW, CSRC_RO, CSRC_WARL_NOOP, CSRC_UNIMPL } csr_class_e;
  typedef enum logic [1:0] { CK_READ, CK_WRITE, CK_SET, CK_CLEAR } csr_kind_e;

  // Memory regions (matrix COV-050..056)
  typedef enum logic [3:0] {
    R_RAM, R_CC, R_UART, R_PLIC, R_CLINT, R_CTRL, R_RESET, R_CLOCK, R_PERIPH,
    R_BOOTROM, R_DEBUG, R_NONE
  } region_e;
  typedef enum logic [1:0] { B_START, B_MIDDLE, B_END_M1, B_NONE } bnd_e;
  typedef enum logic [2:0] { A_R, A_W, A_X, A_AMO, A_LRSC } acc_e;

  // Memory map. Default = matrix (VtCPU SoC). +define+CVA6_COV_ARIANE_SOC_MAP
  // switches to tb/ariane_soc_pkg.sv addresses of the open-source testharness.
  localparam int unsigned NREG = 11;
`ifdef CVA6_COV_ARIANE_SOC_MAP
  localparam logic [63:0] REG_BASE [NREG] = '{64'h8000_0000, 64'h0800_0000, 64'h1000_0000, 64'h0C00_0000,
                                              64'h0200_0000, 64'h0201_0000, 64'h0011_0000, 64'h0010_0000,
                                              64'h0000_1000, 64'h0001_0000, 64'h0000_0000};
  localparam logic [63:0] REG_SIZE [NREG] = '{64'h4000_0000, 64'h0001_0000, 64'h0000_1000, 64'h0400_0000,
                                              64'h0001_0000, 64'h0000_1000, 64'h0000_1000, 64'h0000_1000,
                                              64'h0000_1000, 64'h0001_0000, 64'h0000_1000};
  localparam logic [63:0] REG_MID  [NREG] = '{64'h2000_0000, 64'h0000_8000, 64'h0000_0800, 64'h0200_0000,
                                              64'h0000_8000, 64'h0000_0800, 64'h0000_0800, 64'h0000_0800,
                                              64'h0000_0800, 64'h0000_8000, 64'h0000_0800};
`else
  //                                           RAM            CC             UART           PLIC
  //                                           CLINT          CTRL           RESET          CLOCK
  //                                           PERIPH         BOOTROM        DEBUG
  localparam logic [63:0] REG_BASE [NREG] = '{64'h8000_0000, 64'h0800_0000, 64'h1002_0000, 64'h0C00_0000,
                                              64'h0200_0000, 64'h0201_0000, 64'h0011_0000, 64'h0010_0000,
                                              64'h0000_1000, 64'h0001_0000, 64'h0000_0000};
  localparam logic [63:0] REG_SIZE [NREG] = '{64'h1000_0000, 64'h0001_0000, 64'h0000_1000, 64'h0400_0000,
                                              64'h0001_0000, 64'h0000_1000, 64'h0000_1000, 64'h0000_1000,
                                              64'h0000_1000, 64'h0001_0000, 64'h0000_1000};
  // middle offsets exactly as written in the matrix
  localparam logic [63:0] REG_MID  [NREG] = '{64'h0800_0000, 64'h0000_8000, 64'h0000_0800, 64'h0200_0000,
                                              64'h0000_8000, 64'h0000_0800, 64'h0000_0800, 64'h0000_0800,
                                              64'h0000_0800, 64'h0000_8000, 64'h0000_0800};
`endif

  // ---------------------------------------------------------------------------
  // Records produced by cva6_cov_top
  // ---------------------------------------------------------------------------
  // One architectural instruction at commit (retire or trap)
  typedef struct packed {
    logic                      valid;
    logic                      port;       // commit port (0 = older)
    logic [TID_W-1:0]          trans_id;
    logic [63:0]               pc;
    logic [31:0]               raw;        // 32-bit word, or {16'h0, c-word}
    logic                      raw_vld;    // raw known (not a fetch fault)
    logic                      is_c;
    rv_instr_e                 mn;         // base mnemonic (C expanded)
    c_instr_e                  cmn;        // compressed mnemonic or C_NONE
    ariane_pkg::fu_t           fu;
    ariane_pkg::fu_op          op;
    logic [4:0]                rd, rs1, rs2;
    // operands captured at dispatch (issue_read_operands -> ex_stage)
    logic                      ops_vld;
    logic [63:0]               opa, opb, imm;
    logic [63:0]               vaddr;      // opa+imm for LSU ops
    logic                      ldst_xlat;  // ld/st translation enabled at dispatch
    // branch resolution captured at dispatch
    logic                      br_vld, br_taken, br_mispredict;
    logic [63:0]               br_target;
    // commit side
    logic [63:0]               result;     // value written to rd (GPR/FPR)
    logic                      we_gpr, we_fpr;
    logic [4:0]                fflags;
    logic [2:0]                rm_eff;     // effective rounding mode
    riscv::priv_lvl_t          priv;
    logic                      dbg;
  } cov_rec_t;

  // A trap observed at commit (exception or interrupt, excl. debug request)
  typedef struct packed {
    logic                      valid;
    logic                      dbg_req;    // cause 24 (debug request) - not a trap
    logic [63:0]               cause;
    logic [63:0]               tval;
    logic                      is_irq;
    logic [5:0]                code;
    riscv::priv_lvl_t          pre_priv;
    riscv::priv_lvl_t          tgt_priv;   // per delegation rules
    logic                      in_dbg;     // trap taken while in debug mode
    logic                      to_debug;   // EBREAK entering debug mode
    cov_rec_t                  rec;        // faulting / interrupted instruction
  } cov_trap_t;

  // A CSR instruction at commit (committed or trapped Illegal Instruction)
  typedef struct packed {
    logic                      valid;
    rv_instr_e                 mn;         // I_CSRRW .. I_CSRRCI
    logic [11:0]               addr;
    logic [4:0]                rd;
    logic [4:0]                rs1;        // rs1 index or zimm
    csr_kind_e                 kind;
    logic                      illegal;    // trapped with cause 2
    logic [63:0]               operand;    // rs1 value / zimm
    logic [63:0]               rdata;      // value read (old value)
    logic [63:0]               wval;       // value the instruction tries to write
    riscv::priv_lvl_t          priv;
    logic                      dbg;
    logic [63:0]               pc;
  } cov_csr_t;

  // Architectural state snapshot (current _q values)
  typedef struct packed {
    riscv::priv_lvl_t          priv;
    logic                      dbg;
    riscv::mstatus_rv_t        mstatus;
    riscv::satp_t              satp;
    logic [63:0]               mtvec, stvec, medeleg, mideleg, mip, mie;
    logic [63:0]               mepc, mcause, mtval, sepc, scause, stval;
    logic [63:0]               mscratch, sscratch;
    riscv::dcsr_t              dcsr;
    logic [63:0]               dpc, dscratch0, dscratch1;
    riscv::fcsr_t              fcsr;
    logic [63:0]               icache, dcache, cycle, instret;
    logic [63:0]               mcounteren, scounteren;
    logic [31:0]               mcountinhibit;
    logic [63:0]               fence_t_pad, fence_t_ceil;
    riscv::pmpcfg_t [15:0]     pmpcfg;
    logic [15:0][riscv::PLEN-3:0] pmpaddr;
    logic                      wfi;
    logic                      en_xlat, en_ldst_xlat;
  } cov_state_t;

  // fence.t controller FSM encoding (controller.sv fence_t_state_e)
  localparam logic [2:0] FT_IDLE = 3'd0, FT_FLUSH_DCACHE = 3'd1, FT_DRAIN_REQS = 3'd2, FT_PAD = 3'd3, FT_RST_UARCH = 3'd4;

  // ---------------------------------------------------------------------------
  // TB hooks: facts the RTL cannot expose (directed competing-fault setups,
  // fence.t internal effects, ...). Tests assign them, e.g.
  //    cva6_cov_pkg::tb_fault_setup_pc   = 64'h8000_1234;
  //    cva6_cov_pkg::tb_fault_setup_mask = cva6_cov_pkg::FS_MISALIGNED | cva6_cov_pkg::FS_PAGE;
  // The mask is consumed by the next trap whose PC matches.
  // ---------------------------------------------------------------------------
  localparam logic [7:0] FS_MISALIGNED = 8'h01;
  localparam logic [7:0] FS_PAGE       = 8'h02;
  localparam logic [7:0] FS_ACCESS     = 8'h04;
  localparam logic [7:0] FS_PMP        = 8'h08;
  localparam logic [7:0] FS_MEMMAP     = 8'h10;
  localparam logic [7:0] FS_ILLEGAL    = 8'h20;
  localparam logic [7:0] FS_FETCH      = 8'h40;
  logic [63:0] tb_fault_setup_pc   = '0;
  logic [7:0]  tb_fault_setup_mask = '0;
  // HPM event selectors mhpmevent3..8 are implemented by perf_counters.sv
  // (event codes 1..n). Clear this if the project spec does not define them.
  bit          tb_hpm_event_mapping_defined = 1'b1;

  // ---------------------------------------------------------------------------
  // Spec-vs-RTL deviations (COV-042/044/060/065/071/074/082/083/084)
  // Default: the matrix bin is hit when the scenario is EXERCISED (matrix
  //   "HIT: ... completes/traps"); when pulp-v1.0.0 behaves differently from
  //   the obligation the event is reported by dev_note() and counted, and a
  //   summary is printed at end of simulation (cva6_cov_top final block).
  // +define+CVA6_COV_SPEC_STRICT: bins are hit only when the spec outcome is
  //   observed (previous behaviour); deviations are still reported.
  // +define+CVA6_COV_DEV_PRINT_MAX=<n>: per-deviation messages printed (def 3).
  // ---------------------------------------------------------------------------
`ifdef CVA6_COV_SPEC_STRICT
  localparam bit SPEC_STRICT = 1'b1;
`else
  localparam bit SPEC_STRICT = 1'b0;
`endif
`ifdef CVA6_COV_DEV_PRINT_MAX
  localparam int unsigned DEV_PRINT_MAX = `CVA6_COV_DEV_PRINT_MAX;
`else
  localparam int unsigned DEV_PRINT_MAX = 3;
`endif

  typedef enum int unsigned {
    DEV_042_MPRV_NOT_CLEARED,         // xRET to <M with MPRV=1 leaves MPRV=1
    DEV_044_VECTOR_OFFSET_OR,         // vectored target = {base[63:8],cause,00} != base+4*cause
    DEV_060_LR_PMP_CHECKED_AS_WRITE,  // LR on PMP R-only region faults
    DEV_065_NONCANON_ACCESS_FAULT,    // non-canonical VA -> access fault, Sv39 spec: page fault
    DEV_071_LR_STORE_CAUSE,           // LR fault reports cause 6/7/15 instead of 4/5/13
    DEV_074_EBREAK_TVAL,              // xtval != PC on software EBREAK
    DEV_074_ECALL_TVAL,               // xtval != 0 on ECALL
    DEV_074_IRQ_TVAL,                 // xtval != 0 on interrupt
    DEV_082_EBREAK_DEBUG_TRAP_CSR,    // EBREAK entering Debug changed mepc/mcause/mtval/mstatus
    DEV_083_DCSR_PRV_NOT_LEGALIZED,   // dcsr.prv=2 write kept
    DEV_084_DEBUG_REGION_UNPROTECTED, // normal-mode access to Debug region not faulted
    DEV_NUM
  } dev_e;

  int unsigned dev_cnt [DEV_NUM];
  bit          dev_summary_done;

  function automatic void dev_note(input dev_e d, input string msg);
    dev_cnt[d]++;
    if (dev_cnt[d] <= DEV_PRINT_MAX)
      $display("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s", d.name(), dev_cnt[d], $time, msg);
  endfunction

  function automatic void dev_summary();
    int unsigned tot;
    if (dev_summary_done) return;
    dev_summary_done = 1'b1;
    tot = 0;
    for (int i = 0; i < int'(DEV_NUM); i++) tot += dev_cnt[i];
    $display("[CVA6_COV][DEVIATION] summary (%s mode): %0d event(s)",
             SPEC_STRICT ? "SPEC_STRICT" : "scenario", tot);
    for (int i = 0; i < int'(DEV_NUM); i++) begin
      dev_e d;
      d = dev_e'(i);
      if (dev_cnt[i] != 0) $display("[CVA6_COV][DEVIATION]   %-34s %0d", d.name(), dev_cnt[i]);
    end
  endfunction

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------
  function automatic logic [4:0] cr(input logic [2:0] r); return {2'b01, r}; endfunction

  function automatic rv_instr_e decode_rv32(input logic [31:0] w);
    logic [6:0] opc; logic [2:0] f3; logic [6:0] f7; logic [4:0] rs2; logic [11:0] f12;
    opc = w[6:0]; f3 = w[14:12]; f7 = w[31:25]; rs2 = w[24:20]; f12 = w[31:20];
    if (w[1:0] != 2'b11) return I_UNKNOWN;
    case (opc)
      7'b0110111: return I_LUI;
      7'b0010111: return I_AUIPC;
      7'b1101111: return I_JAL;
      7'b1100111: return (f3 == 3'b000) ? I_JALR : I_UNKNOWN;
      7'b1100011: case (f3)
                    3'd0: return I_BEQ;  3'd1: return I_BNE;
                    3'd4: return I_BLT;  3'd5: return I_BGE;
                    3'd6: return I_BLTU; 3'd7: return I_BGEU;
                    default: return I_UNKNOWN;
                  endcase
      7'b0000011: case (f3)
                    3'd0: return I_LB; 3'd1: return I_LH; 3'd2: return I_LW; 3'd3: return I_LD;
                    3'd4: return I_LBU; 3'd5: return I_LHU; 3'd6: return I_LWU;
                    default: return I_UNKNOWN;
                  endcase
      7'b0100011: case (f3)
                    3'd0: return I_SB; 3'd1: return I_SH; 3'd2: return I_SW; 3'd3: return I_SD;
                    default: return I_UNKNOWN;
                  endcase
      7'b0010011: case (f3)
                    3'd0: return I_ADDI;  3'd2: return I_SLTI; 3'd3: return I_SLTIU;
                    3'd4: return I_XORI;  3'd6: return I_ORI;  3'd7: return I_ANDI;
                    3'd1: begin
                      if (w[31:26] == 6'b000000) return I_SLLI;
                      if (w[31:26] == 6'b001010) return I_BSETI;
                      if (w[31:26] == 6'b010010) return I_BCLRI;
                      if (w[31:26] == 6'b011010) return I_BINVI;
                      case (f12)
                        12'h600: return I_CLZ;  12'h601: return I_CTZ; 12'h602: return I_CPOP;
                        12'h604: return I_SEXT_B; 12'h605: return I_SEXT_H;
                        default: return I_UNKNOWN;
                      endcase
                    end
                    3'd5: begin
                      if (w[31:26] == 6'b000000) return I_SRLI;
                      if (w[31:26] == 6'b010000) return I_SRAI;
                      if (w[31:26] == 6'b011000) return I_RORI;
                      if (w[31:26] == 6'b010010) return I_BEXTI;
                      if (f12 == 12'h287) return I_ORC_B;
                      if (f12 == 12'h6B8) return I_REV8;
                      return I_UNKNOWN;
                    end
                    default: return I_UNKNOWN;
                  endcase
      7'b0011011: case (f3)
                    3'd0: return I_ADDIW;
                    3'd1: begin
                      if (f7 == 7'b0000000) return I_SLLIW;
                      if (w[31:26] == 6'b000010) return I_SLLI_UW;
                      case (f12)
                        12'h600: return I_CLZW; 12'h601: return I_CTZW; 12'h602: return I_CPOPW;
                        default: return I_UNKNOWN;
                      endcase
                    end
                    3'd5: begin
                      if (f7 == 7'b0000000) return I_SRLIW;
                      if (f7 == 7'b0100000) return I_SRAIW;
                      if (f7 == 7'b0110000) return I_RORIW;
                      return I_UNKNOWN;
                    end
                    default: return I_UNKNOWN;
                  endcase
      7'b0110011: case (f7)
                    7'b0000000: case (f3)
                                  3'd0: return I_ADD; 3'd1: return I_SLL; 3'd2: return I_SLT; 3'd3: return I_SLTU;
                                  3'd4: return I_XOR; 3'd5: return I_SRL; 3'd6: return I_OR;  default: return I_AND;
                                endcase
                    7'b0100000: case (f3)
                                  3'd0: return I_SUB; 3'd5: return I_SRA; 3'd7: return I_ANDN;
                                  3'd6: return I_ORN; 3'd4: return I_XNOR; default: return I_UNKNOWN;
                                endcase
                    7'b0000001: case (f3)
                                  3'd0: return I_MUL; 3'd1: return I_MULH; 3'd2: return I_MULHSU; 3'd3: return I_MULHU;
                                  3'd4: return I_DIV; 3'd5: return I_DIVU; 3'd6: return I_REM;    default: return I_REMU;
                                endcase
                    7'b0010000: case (f3)
                                  3'd2: return I_SH1ADD; 3'd4: return I_SH2ADD; 3'd6: return I_SH3ADD;
                                  default: return I_UNKNOWN;
                                endcase
                    7'b0000101: case (f3)
                                  3'd1: return I_CLMUL; 3'd3: return I_CLMULH; 3'd2: return I_CLMULR;
                                  3'd4: return I_MIN;   3'd5: return I_MINU;   3'd6: return I_MAX; 3'd7: return I_MAXU;
                                  default: return I_UNKNOWN;
                                endcase
                    7'b0110000: case (f3) 3'd1: return I_ROL; 3'd5: return I_ROR; default: return I_UNKNOWN; endcase
                    7'b0100100: case (f3) 3'd1: return I_BCLR; 3'd5: return I_BEXT; default: return I_UNKNOWN; endcase
                    7'b0110100: return (f3 == 3'd1) ? I_BINV : I_UNKNOWN;
                    7'b0010100: return (f3 == 3'd1) ? I_BSET : I_UNKNOWN;
                    7'b0000111: case (f3) 3'd5: return I_CZERO_EQZ; 3'd7: return I_CZERO_NEZ; default: return I_UNKNOWN; endcase
                    default: return I_UNKNOWN;
                  endcase
      7'b0111011: case (f7)
                    7'b0000000: case (f3) 3'd0: return I_ADDW; 3'd1: return I_SLLW; 3'd5: return I_SRLW; default: return I_UNKNOWN; endcase
                    7'b0100000: case (f3) 3'd0: return I_SUBW; 3'd5: return I_SRAW; default: return I_UNKNOWN; endcase
                    7'b0000001: case (f3)
                                  3'd0: return I_MULW; 3'd4: return I_DIVW; 3'd5: return I_DIVUW;
                                  3'd6: return I_REMW; 3'd7: return I_REMUW; default: return I_UNKNOWN;
                                endcase
                    7'b0000100: begin
                                  if (f3 == 3'd0) return I_ADD_UW;
                                  if (f3 == 3'd4 && rs2 == 5'd0) return I_ZEXT_H;
                                  return I_UNKNOWN;
                                end
                    7'b0010000: case (f3) 3'd2: return I_SH1ADD_UW; 3'd4: return I_SH2ADD_UW; 3'd6: return I_SH3ADD_UW; default: return I_UNKNOWN; endcase
                    7'b0110000: case (f3) 3'd1: return I_ROLW; 3'd5: return I_RORW; default: return I_UNKNOWN; endcase
                    default: return I_UNKNOWN;
                  endcase
      7'b0001111: case (f3) 3'd0: return I_FENCE; 3'd1: return I_FENCE_I; default: return I_UNKNOWN; endcase
      7'b1110011: case (f3)
                    3'd0: begin
                      if (f7 == 7'b0001001) return I_SFENCE_VMA;
                      case (f12)
                        12'h000: return I_ECALL; 12'h001: return I_EBREAK;
                        12'h102: return I_SRET;  12'h302: return I_MRET;
                        12'h7B2: return I_DRET;  12'h105: return I_WFI;
                        default: return I_UNKNOWN;
                      endcase
                    end
                    3'd1: return I_CSRRW;  3'd2: return I_CSRRS;  3'd3: return I_CSRRC;
                    3'd5: return I_CSRRWI; 3'd6: return I_CSRRSI; 3'd7: return I_CSRRCI;
                    default: return I_UNKNOWN;
                  endcase
      7'b0101111: begin
                    if (f3 == 3'd2) case (w[31:27])
                      5'b00010: return I_LR_W;      5'b00011: return I_SC_W;
                      5'b00001: return I_AMOSWAP_W; 5'b00000: return I_AMOADD_W;
                      5'b00100: return I_AMOXOR_W;  5'b01100: return I_AMOAND_W;
                      5'b01000: return I_AMOOR_W;   5'b10000: return I_AMOMIN_W;
                      5'b10100: return I_AMOMAX_W;  5'b11000: return I_AMOMINU_W;
                      5'b11100: return I_AMOMAXU_W; default: return I_UNKNOWN;
                    endcase
                    if (f3 == 3'd3) case (w[31:27])
                      5'b00010: return I_LR_D;      5'b00011: return I_SC_D;
                      5'b00001: return I_AMOSWAP_D; 5'b00000: return I_AMOADD_D;
                      5'b00100: return I_AMOXOR_D;  5'b01100: return I_AMOAND_D;
                      5'b01000: return I_AMOOR_D;   5'b10000: return I_AMOMIN_D;
                      5'b10100: return I_AMOMAX_D;  5'b11000: return I_AMOMINU_D;
                      5'b11100: return I_AMOMAXU_D; default: return I_UNKNOWN;
                    endcase
                    return I_UNKNOWN;
                  end
      7'b0000111: case (f3) 3'd2: return I_FLW; 3'd3: return I_FLD; default: return I_UNKNOWN; endcase
      7'b0100111: case (f3) 3'd2: return I_FSW; 3'd3: return I_FSD; default: return I_UNKNOWN; endcase
      7'b1000011: case (w[26:25]) 2'd0: return I_FMADD_S;  2'd1: return I_FMADD_D;  default: return I_UNKNOWN; endcase
      7'b1000111: case (w[26:25]) 2'd0: return I_FMSUB_S;  2'd1: return I_FMSUB_D;  default: return I_UNKNOWN; endcase
      7'b1001011: case (w[26:25]) 2'd0: return I_FNMSUB_S; 2'd1: return I_FNMSUB_D; default: return I_UNKNOWN; endcase
      7'b1001111: case (w[26:25]) 2'd0: return I_FNMADD_S; 2'd1: return I_FNMADD_D; default: return I_UNKNOWN; endcase
      7'b1010011: case (f7)
                    7'b0000000: return I_FADD_S;  7'b0000001: return I_FADD_D;
                    7'b0000100: return I_FSUB_S;  7'b0000101: return I_FSUB_D;
                    7'b0001000: return I_FMUL_S;  7'b0001001: return I_FMUL_D;
                    7'b0001100: return I_FDIV_S;  7'b0001101: return I_FDIV_D;
                    7'b0101100: return (rs2 == 5'd0) ? I_FSQRT_S : I_UNKNOWN;
                    7'b0101101: return (rs2 == 5'd0) ? I_FSQRT_D : I_UNKNOWN;
                    7'b0010000: case (f3) 3'd0: return I_FSGNJ_S; 3'd1: return I_FSGNJN_S; 3'd2: return I_FSGNJX_S; default: return I_UNKNOWN; endcase
                    7'b0010001: case (f3) 3'd0: return I_FSGNJ_D; 3'd1: return I_FSGNJN_D; 3'd2: return I_FSGNJX_D; default: return I_UNKNOWN; endcase
                    7'b0010100: case (f3) 3'd0: return I_FMIN_S; 3'd1: return I_FMAX_S; default: return I_UNKNOWN; endcase
                    7'b0010101: case (f3) 3'd0: return I_FMIN_D; 3'd1: return I_FMAX_D; default: return I_UNKNOWN; endcase
                    7'b0100000: return (rs2 == 5'd1) ? I_FCVT_S_D : I_UNKNOWN;
                    7'b0100001: return (rs2 == 5'd0) ? I_FCVT_D_S : I_UNKNOWN;
                    7'b1010000: case (f3) 3'd2: return I_FEQ_S; 3'd1: return I_FLT_S; 3'd0: return I_FLE_S; default: return I_UNKNOWN; endcase
                    7'b1010001: case (f3) 3'd2: return I_FEQ_D; 3'd1: return I_FLT_D; 3'd0: return I_FLE_D; default: return I_UNKNOWN; endcase
                    7'b1100000: case (rs2) 5'd0: return I_FCVT_W_S; 5'd1: return I_FCVT_WU_S; 5'd2: return I_FCVT_L_S; 5'd3: return I_FCVT_LU_S; default: return I_UNKNOWN; endcase
                    7'b1100001: case (rs2) 5'd0: return I_FCVT_W_D; 5'd1: return I_FCVT_WU_D; 5'd2: return I_FCVT_L_D; 5'd3: return I_FCVT_LU_D; default: return I_UNKNOWN; endcase
                    7'b1101000: case (rs2) 5'd0: return I_FCVT_S_W; 5'd1: return I_FCVT_S_WU; 5'd2: return I_FCVT_S_L; 5'd3: return I_FCVT_S_LU; default: return I_UNKNOWN; endcase
                    7'b1101001: case (rs2) 5'd0: return I_FCVT_D_W; 5'd1: return I_FCVT_D_WU; 5'd2: return I_FCVT_D_L; 5'd3: return I_FCVT_D_LU; default: return I_UNKNOWN; endcase
                    7'b1110000: case (f3) 3'd0: return I_FMV_X_W; 3'd1: return I_FCLASS_S; default: return I_UNKNOWN; endcase
                    7'b1110001: case (f3) 3'd0: return I_FMV_X_D; 3'd1: return I_FCLASS_D; default: return I_UNKNOWN; endcase
                    7'b1111000: return (f3 == 3'd0) ? I_FMV_W_X : I_UNKNOWN;
                    7'b1111001: return (f3 == 3'd0) ? I_FMV_D_X : I_UNKNOWN;
                    default: return I_UNKNOWN;
                  endcase
      7'b0001011: return I_FENCE_T;
      default:    return I_UNKNOWN;
    endcase
  endfunction

  function automatic c_instr_e decode_rvc(input logic [15:0] h);
    logic [2:0] f3; logic [4:0] rd, rs2;
    f3 = h[15:13]; rd = h[11:7]; rs2 = h[6:2];
    case (h[1:0])
      2'b00: case (f3)
               3'd0: return (h[12:5] == 8'd0) ? C_ILLEGAL : C_ADDI4SPN;
               3'd1: return C_FLD;
               3'd2: return C_LW;
               3'd3: return C_LD;
               3'd4: case (h[12:10])
                       3'b000: return C_LBU;
                       3'b001: return h[6] ? C_LH : C_LHU;
                       3'b010: return C_SB;
                       3'b011: return h[6] ? C_ILLEGAL : C_SH;
                       default: return C_ILLEGAL;
                     endcase
               3'd5: return C_FSD;
               3'd6: return C_SW;
               default: return C_SD;
             endcase
      2'b01: case (f3)
               3'd0: return (rd == 5'd0) ? C_NOP : C_ADDI;
               3'd1: return C_ADDIW;
               3'd2: return C_LI;
               3'd3: return (rd == 5'd2) ? C_ADDI16SP : C_LUI;
               3'd4: case (h[11:10])
                       2'b00: return C_SRLI;
                       2'b01: return C_SRAI;
                       2'b10: return C_ANDI;
                       default: begin
                         if (!h[12]) case (h[6:5])
                           2'b00: return C_SUB; 2'b01: return C_XOR; 2'b10: return C_OR; default: return C_AND;
                         endcase
                         case (h[6:5])
                           2'b00: return C_SUBW; 2'b01: return C_ADDW; 2'b10: return C_MUL;
                           default: case (h[4:2])
                             3'd0: return C_ZEXT_B; 3'd1: return C_SEXT_B; 3'd2: return C_ZEXT_H;
                             3'd3: return C_SEXT_H; 3'd4: return C_ZEXT_W; 3'd5: return C_NOT;
                             default: return C_ILLEGAL;
                           endcase
                         endcase
                       end
                     endcase
               3'd5: return C_J;
               3'd6: return C_BEQZ;
               default: return C_BNEZ;
             endcase
      2'b10: case (f3)
               3'd0: return C_SLLI;
               3'd1: return C_FLDSP;
               3'd2: return C_LWSP;
               3'd3: return C_LDSP;
               3'd4: begin
                 if (!h[12]) return (rs2 == 5'd0) ? C_JR : C_MV;
                 if (rs2 == 5'd0) return (rd == 5'd0) ? C_EBREAK : C_JALR;
                 return C_ADD;
               end
               3'd5: return C_FSDSP;
               3'd6: return C_SWSP;
               default: return C_SDSP;
             endcase
      default: return C_NONE;
    endcase
  endfunction

  // compressed -> base (expanded) mnemonic
  function automatic rv_instr_e c2base(input c_instr_e c);
    case (c)
      C_ADDI4SPN, C_NOP, C_ADDI, C_LI, C_ADDI16SP: return I_ADDI;
      C_FLD, C_FLDSP: return I_FLD;   C_FSD, C_FSDSP: return I_FSD;
      C_LW,  C_LWSP:  return I_LW;    C_LD,  C_LDSP:  return I_LD;
      C_SW,  C_SWSP:  return I_SW;    C_SD,  C_SDSP:  return I_SD;
      C_ADDIW: return I_ADDIW;  C_LUI: return I_LUI;
      C_SRLI: return I_SRLI; C_SRAI: return I_SRAI; C_ANDI: return I_ANDI; C_SLLI: return I_SLLI;
      C_SUB: return I_SUB; C_XOR: return I_XOR; C_OR: return I_OR; C_AND: return I_AND;
      C_SUBW: return I_SUBW; C_ADDW: return I_ADDW;
      C_J: return I_JAL; C_BEQZ: return I_BEQ; C_BNEZ: return I_BNE;
      C_JR, C_JALR: return I_JALR; C_MV, C_ADD: return I_ADD; C_EBREAK: return I_EBREAK;
      C_LBU: return I_LBU; C_LHU: return I_LHU; C_LH: return I_LH; C_SB: return I_SB; C_SH: return I_SH;
      C_ZEXT_B: return I_ANDI; C_SEXT_B: return I_SEXT_B; C_ZEXT_H: return I_ZEXT_H;
      C_SEXT_H: return I_SEXT_H; C_ZEXT_W: return I_ADD_UW; C_NOT: return I_XORI; C_MUL: return I_MUL;
      default: return I_UNKNOWN;
    endcase
  endfunction

  // architectural register indices of a compressed instruction (expanded form)
  function automatic void c_regs(input logic [15:0] h, input c_instr_e c,
                                 output logic [4:0] rd, output logic [4:0] rs1, output logic [4:0] rs2);
    rd = 5'd0; rs1 = 5'd0; rs2 = 5'd0;
    case (c)
      C_ADDI4SPN:                      begin rd = cr(h[4:2]); rs1 = 5'd2; end
      C_FLD, C_LW, C_LD, C_LBU, C_LHU, C_LH: begin rd = cr(h[4:2]); rs1 = cr(h[9:7]); end
      C_FSD, C_SW, C_SD, C_SB, C_SH:   begin rs2 = cr(h[4:2]); rs1 = cr(h[9:7]); end
      C_NOP, C_ADDI, C_ADDIW, C_SLLI:  begin rd = h[11:7]; rs1 = h[11:7]; end
      C_LI, C_LUI:                     begin rd = h[11:7]; end
      C_ADDI16SP:                      begin rd = 5'd2; rs1 = 5'd2; end
      C_SRLI, C_SRAI, C_ANDI, C_ZEXT_B, C_SEXT_B, C_ZEXT_H, C_SEXT_H, C_ZEXT_W, C_NOT:
                                       begin rd = cr(h[9:7]); rs1 = cr(h[9:7]); end
      C_SUB, C_XOR, C_OR, C_AND, C_SUBW, C_ADDW, C_MUL:
                                       begin rd = cr(h[9:7]); rs1 = cr(h[9:7]); rs2 = cr(h[4:2]); end
      C_J:                             begin rd = 5'd0; end
      C_BEQZ, C_BNEZ:                  begin rs1 = cr(h[9:7]); end
      C_FLDSP, C_LWSP, C_LDSP:         begin rd = h[11:7]; rs1 = 5'd2; end
      C_JR:                            begin rd = 5'd0; rs1 = h[11:7]; end
      C_JALR:                          begin rd = 5'd1; rs1 = h[11:7]; end
      C_MV:                            begin rd = h[11:7]; rs2 = h[6:2]; end
      C_ADD:                           begin rd = h[11:7]; rs1 = h[11:7]; rs2 = h[6:2]; end
      C_FSDSP, C_SWSP, C_SDSP:         begin rs1 = 5'd2; rs2 = h[6:2]; end
      default: ;
    endcase
  endfunction

  // compressed immediate (sign/zero extended as the ISA defines it)
  function automatic longint c_imm(input logic [15:0] h, input c_instr_e c);
    logic [63:0] v; v = '0;
    case (c)
      C_ADDI4SPN: v = {54'd0, h[10:7], h[12:11], h[5], h[6], 2'b00};
      C_NOP, C_ADDI, C_ADDIW, C_LI, C_ANDI: v = {{58{h[12]}}, h[12], h[6:2]};
      C_LUI:      v = {{46{h[12]}}, h[12], h[6:2], 12'd0};
      C_ADDI16SP: v = {{54{h[12]}}, h[12], h[4:3], h[5], h[2], h[6], 4'd0};
      C_SLLI, C_SRLI, C_SRAI: v = {58'd0, h[12], h[6:2]};
      default: v = '0;
    endcase
    return longint'(v);
  endfunction

  // legal [min,max] immediate range for the compressed ALU forms (matrix COV-032)
  function automatic void c_imm_range(input c_instr_e c, output longint mn, output longint mx, output bit zero_legal);
    mn = 0; mx = 0; zero_legal = 1'b1;
    case (c)
      C_ADDI4SPN:                 begin mn = 4;      mx = 1020;    zero_legal = 1'b0; end
      C_ADDI, C_ADDIW, C_LI, C_ANDI: begin mn = -32; mx = 31;      zero_legal = 1'b1; end
      C_NOP:                      begin mn = 0;      mx = 0;       zero_legal = 1'b1; end
      C_LUI:                      begin mn = -32*4096; mx = 31*4096; zero_legal = 1'b0; end
      C_ADDI16SP:                 begin mn = -512;   mx = 496;     zero_legal = 1'b0; end
      C_SLLI, C_SRLI, C_SRAI:     begin mn = 1;      mx = 63;      zero_legal = 1'b0; end
      default: ;
    endcase
  endfunction

  // decoded register indices for a 32-bit word
  function automatic void rv_regs(input logic [31:0] w, output logic [4:0] rd, output logic [4:0] rs1, output logic [4:0] rs2);
    rd = w[11:7]; rs1 = w[19:15]; rs2 = w[24:20];
  endfunction

  // --- value classification --------------------------------------------------
  function automatic int_cls_e int_cls(input logic [63:0] v);
    if (v == 64'h0)                   return IC_ZERO;
    if (v == 64'h1)                   return IC_ONE;
    if (v == 64'hFFFF_FFFF_FFFF_FFFF) return IC_ALL_ONES;
    if (v == 64'h8000_0000_0000_0000) return IC_MIN_S;
    if (v == 64'h7FFF_FFFF_FFFF_FFFF) return IC_MAX_S;
    return IC_OTHER;
  endfunction

  function automatic bitpat_e bitpat(input logic [63:0] v);
    if (v == 64'h0)                   return BP_ZERO;
    if (v == 64'h1)                   return BP_ONE;
    if (v == 64'hFFFF_FFFF_FFFF_FFFF) return BP_ALL_ONES;
    if ($onehot(v))                   return BP_SPARSE;
    if ($onehot(~v))                  return BP_DENSE;
    return BP_OTHER;
  endfunction

  function automatic fp_cls_e f32_cls(input logic [31:0] b);
    logic s; logic [7:0] e; logic [22:0] m;
    s = b[31]; e = b[30:23]; m = b[22:0];
    if (e == 8'h00 && m == '0) return s ? FC_NEG_ZERO : FC_POS_ZERO;
    if (e == 8'hFF && m == '0) return s ? FC_NEG_INF  : FC_POS_INF;
    if (e == 8'hFF)            return m[22] ? FC_QNAN : FC_SNAN;
    if (e == 8'h00)            return (m == 23'd1) ? FC_SUBN_MIN : FC_SUBN_OTHER;
    if (b[30:0] == 31'h3F80_0000) return s ? FC_NEG_ONE : FC_POS_ONE;
    return FC_NORM_OTHER;
  endfunction

  function automatic fp_cls_e f64_cls(input logic [63:0] b);
    logic s; logic [10:0] e; logic [51:0] m;
    s = b[63]; e = b[62:52]; m = b[51:0];
    if (e == 11'h000 && m == '0) return s ? FC_NEG_ZERO : FC_POS_ZERO;
    if (e == 11'h7FF && m == '0) return s ? FC_NEG_INF  : FC_POS_INF;
    if (e == 11'h7FF)            return m[51] ? FC_QNAN : FC_SNAN;
    if (e == 11'h000)            return (m == 52'd1) ? FC_SUBN_MIN : FC_SUBN_OTHER;
    if (b[62:0] == 63'h3FF0_0000_0000_0000) return s ? FC_NEG_ONE : FC_POS_ONE;
    return FC_NORM_OTHER;
  endfunction

  function automatic bit is_nan32(input logic [31:0] b); return (b[30:23] == 8'hFF) && (b[22:0] != 0); endfunction
  function automatic bit is_nan64(input logic [63:0] b); return (b[62:52] == 11'h7FF) && (b[51:0] != 0); endfunction

  // --- instruction groups -----------------------------------------------------
  function automatic bit is_load_mn(input rv_instr_e m);  return m inside {I_LB, I_LH, I_LW, I_LD, I_LBU, I_LHU, I_LWU}; endfunction
  function automatic bit is_store_mn(input rv_instr_e m); return m inside {I_SB, I_SH, I_SW, I_SD}; endfunction
  function automatic bit is_lr(input rv_instr_e m);       return m inside {I_LR_W, I_LR_D}; endfunction
  function automatic bit is_sc(input rv_instr_e m);       return m inside {I_SC_W, I_SC_D}; endfunction
  function automatic bit is_amo_rmw(input rv_instr_e m);  return m inside {[I_AMOSWAP_W:I_AMOMAXU_W], [I_AMOSWAP_D:I_AMOMAXU_D]}; endfunction
  function automatic bit is_atomic(input rv_instr_e m);   return is_lr(m) || is_sc(m) || is_amo_rmw(m); endfunction
  function automatic bit is_csr_mn(input rv_instr_e m);   return m inside {[I_CSRRW:I_CSRRCI]}; endfunction
  function automatic bit is_branch_mn(input rv_instr_e m);return m inside {[I_BEQ:I_BGEU]}; endfunction
  function automatic bit is_fp_load(input rv_instr_e m);  return m inside {I_FLW, I_FLD}; endfunction
  function automatic bit is_fp_store(input rv_instr_e m); return m inside {I_FSW, I_FSD}; endfunction
  function automatic bit is_any_load(input rv_instr_e m); return is_load_mn(m) || is_fp_load(m) || is_lr(m); endfunction
  function automatic bit is_any_store(input rv_instr_e m);return is_store_mn(m) || is_fp_store(m); endfunction
  function automatic bit is_mem(input rv_instr_e m);      return is_any_load(m) || is_any_store(m) || is_sc(m) || is_amo_rmw(m); endfunction
  function automatic bit is_fp_mn(input rv_instr_e m);    return m inside {[I_FLW:I_FMV_D_X]}; endfunction
  function automatic bit is_dp_mn(input rv_instr_e m);    return m inside {[I_FLD:I_FMV_D_X]}; endfunction
  function automatic bit has_rm(input rv_instr_e m);
    return m inside {I_FMADD_S, I_FMSUB_S, I_FNMSUB_S, I_FNMADD_S, I_FADD_S, I_FSUB_S, I_FMUL_S, I_FDIV_S, I_FSQRT_S,
                     I_FCVT_W_S, I_FCVT_WU_S, I_FCVT_L_S, I_FCVT_LU_S, I_FCVT_S_W, I_FCVT_S_WU, I_FCVT_S_L, I_FCVT_S_LU,
                     I_FMADD_D, I_FMSUB_D, I_FNMSUB_D, I_FNMADD_D, I_FADD_D, I_FSUB_D, I_FMUL_D, I_FDIV_D, I_FSQRT_D,
                     I_FCVT_S_D, I_FCVT_D_S, I_FCVT_W_D, I_FCVT_WU_D, I_FCVT_L_D, I_FCVT_LU_D,
                     I_FCVT_D_W, I_FCVT_D_WU, I_FCVT_D_L, I_FCVT_D_LU};
  endfunction
  // access size in bytes (log2) of a memory instruction
  function automatic int unsigned mem_size_log2(input rv_instr_e m);
    case (m)
      I_LB, I_LBU, I_SB: return 0;
      I_LH, I_LHU, I_SH: return 1;
      I_LW, I_LWU, I_SW, I_FLW, I_FSW, I_LR_W, I_SC_W,
      I_AMOSWAP_W, I_AMOADD_W, I_AMOXOR_W, I_AMOAND_W, I_AMOOR_W, I_AMOMIN_W, I_AMOMAX_W, I_AMOMINU_W, I_AMOMAXU_W: return 2;
      default: return 3;
    endcase
  endfunction

  // --- CSR classification for pulp-v1.0.0 csr_regfile -------------------------
  // (cv64a6_imafdc_sv39: RVS/RVU=1, RVH=0, RVSCLIC=0, DebugEn=1, FPU, PERF_COUNTER_EN,
  //  MHPMCounterNum=6, accelerator off)
  function automatic csr_class_e csr_class(input logic [11:0] a);
    // implemented, write ignored / read fixed (WARL no-op)
    if (a inside {12'h301 /*misa*/,
                  [12'hB09:12'hB1F] /*mhpmcounter9..31*/, [12'h329:12'h33F] /*mhpmevent9..31*/})
      return CSRC_WARL_NOOP;
    // implemented read-only
    if (a inside {12'hF11, 12'hF12, 12'hF13, 12'hF14, 12'hF15 /*mvendorid..mconfigptr*/,
                  12'hC00 /*cycle*/, 12'hC02 /*instret*/, [12'hC03:12'hC1F] /*hpmcounter3..31*/})
      return CSRC_RO;
    // implemented read/write
    if (a inside {12'h001, 12'h002, 12'h003, 12'h800,                         // fflags frm fcsr ftran
                  12'h7B0, 12'h7B1, 12'h7B2, 12'h7B3,                         // dcsr dpc dscratch0/1
                  12'h100, 12'h104, 12'h105, 12'h106, 12'h10A,                // sstatus sie stvec scounteren senvcfg
                  12'h140, 12'h141, 12'h142, 12'h143, 12'h144, 12'h180,       // sscratch sepc scause stval sip satp
                  12'h300, 12'h302, 12'h303, 12'h304, 12'h305, 12'h306, 12'h307, 12'h30A, // .. mcounteren mtvt menvcfg
                  12'h320,                                                    // mcountinhibit
                  12'h340, 12'h341, 12'h342, 12'h343, 12'h344,
                  12'h3A0, 12'h3A2, [12'h3B0:12'h3BF],                        // pmpcfg0/2 pmpaddr0..15
                  12'hB00, 12'hB02, [12'hB03:12'hB08], [12'h323:12'h328],     // mcycle minstret mhpm3..8
                  CSR_ICACHE_ADDR, CSR_DCACHE_ADDR, CSR_FENCE_T_PAD_ADDR, CSR_FENCE_T_CEIL_ADDR})
      return CSRC_RW;
    return CSRC_UNIMPL;
  endfunction

  // --- memory map -------------------------------------------------------------
  function automatic region_e region_of(input logic [63:0] a);
    for (int i = 0; i < NREG; i++)
      if (a >= REG_BASE[i] && a < REG_BASE[i] + REG_SIZE[i]) return region_e'(i);
    return R_NONE;
  endfunction
  // does [a, a+2^sz) contain boundary bclass of region r?
  function automatic bit hits_boundary(input logic [63:0] a, input int unsigned sz_bytes, input int r, input bnd_e b);
    logic [63:0] t;
    case (b)
      B_START:  t = REG_BASE[r];
      B_MIDDLE: t = REG_BASE[r] + REG_MID[r];
      B_END_M1: t = REG_BASE[r] + REG_SIZE[r] - 1;
      default:  return 1'b0;
    endcase
    return (t >= a) && (t < a + sz_bytes);
  endfunction

  // 0 -> zero, 1 -> all ones, 2+k -> walking one at bit k, -1 -> other
  function automatic int walk_code(input logic [63:0] v, input int unsigned width);
    logic [63:0] m; m = (width >= 64) ? '1 : ((64'h1 << width) - 1);
    v = v & m;
    if (v == 0) return 0;
    if (v == m) return 1;
    if ($onehot(v)) for (int k = 0; k < width; k++) if (v[k]) return 2 + k;
    return -1;
  endfunction

endpackage
