// =============================================================================
// memory_map_cov.sv  -  COV-050..056  cg_memory_map
// =============================================================================
`include "cva6_cov_defines.svh"
module memory_map_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [2:0] {
    SP_NORMAL_DBG_FAULT, SP_DEBUG_DBG_ALLOWED, SP_UNMAPPED_DATA_FAULT, SP_BEYOND_RAM_FETCH, SP_NONE
  } spec_e;

  // ---------------------------------------------------------------------------
  // Region table: cva6_cov_pkg::REG_BASE/REG_SIZE/REG_MID (matrix VtCPU map by
  // default, +define+CVA6_COV_ARIANE_SOC_MAP for tb/ariane_soc_pkg.sv).
  // WHEN : RETIRE or TRAP of a load/store/AMO/LR/SC (data), and of every
  //        instruction (fetch = X).  A bin is hit when the byte range of the
  //        access [addr, addr+size) contains the exact boundary address.
  // addr : data -> rs1+imm captured at lsu_valid (== load_unit/store_unit
  //        lsu_ctrl_i.vaddr); only accesses with ld/st translation OFF are
  //        binned (VA == PA). fetch -> commit PC with translation OFF.
  // outcome: access_fault = TRAP cause 1/5/7 on that access; allowed = RETIRE.
  // NOTE pulp-v1.0.0: instruction fetch is checked against PMA execute regions
  //        (CVA6Cfg.ExecuteRegion*) and PMP; data accesses only against PMP.
  //        Region-attribute "denied" data combinations therefore reach
  //        access_fault only when software programs PMP to deny them.
  // ---------------------------------------------------------------------------
  covergroup cg_memory_map with function sample(int bcode, bit bnd_v, acc_e acc, bit fault,
                                                 region_e rg, bnd_e bc, bit win_v,
                                                 spec_e sp, bit buserr, bit bus_v);
    `CVA6_CG_OPTS("cg_memory_map")
    // ---- COV-050/051/052/053/055 --------------------------------------------
    cp_boundary_address : coverpoint bcode iff (bnd_v) {
      bins RAM_start           = {int'(R_RAM)*4     + int'(B_START)};
      bins RAM_middle          = {int'(R_RAM)*4     + int'(B_MIDDLE)};
      bins RAM_end_minus_1     = {int'(R_RAM)*4     + int'(B_END_M1)};
      bins CC_start            = {int'(R_CC)*4      + int'(B_START)};
      bins CC_middle           = {int'(R_CC)*4      + int'(B_MIDDLE)};
      bins CC_end_minus_1      = {int'(R_CC)*4      + int'(B_END_M1)};
      bins UART_start          = {int'(R_UART)*4    + int'(B_START)};
      bins UART_middle         = {int'(R_UART)*4    + int'(B_MIDDLE)};
      bins UART_end_minus_1    = {int'(R_UART)*4    + int'(B_END_M1)};
      bins PLIC_start          = {int'(R_PLIC)*4    + int'(B_START)};
      bins PLIC_middle         = {int'(R_PLIC)*4    + int'(B_MIDDLE)};
      bins PLIC_end_minus_1    = {int'(R_PLIC)*4    + int'(B_END_M1)};
      bins CLINT_start         = {int'(R_CLINT)*4   + int'(B_START)};
      bins CLINT_middle        = {int'(R_CLINT)*4   + int'(B_MIDDLE)};
      bins CLINT_end_minus_1   = {int'(R_CLINT)*4   + int'(B_END_M1)};
      bins BOOTROM_start       = {int'(R_BOOTROM)*4 + int'(B_START)};
      bins BOOTROM_middle      = {int'(R_BOOTROM)*4 + int'(B_MIDDLE)};
      bins BOOTROM_end_minus_1 = {int'(R_BOOTROM)*4 + int'(B_END_M1)};
    }
    cp_access_type : coverpoint acc iff (bnd_v || win_v) {
      bins R = {A_R}; bins W = {A_W}; bins X = {A_X}; bins AMO = {A_AMO}; bins LRSC = {A_LRSC};
    }
    cp_outcome : coverpoint fault iff (bnd_v || win_v) {
      bins allowed      = {1'b0};
      bins access_fault = {1'b1};
    }
    // "all boundary addresses exercised with every applicable access type"
    // (every region lists all five kinds - denied kinds as *_denied)
    cross_boundary_access : cross cp_boundary_address, cp_access_type;
    // ---- COV-053 ------------------------------------------------------------
    cp_region : coverpoint rg iff (bnd_v && rg inside {R_PLIC, R_CLINT}) {
      bins PLIC = {R_PLIC}; bins CLINT = {R_CLINT};
    }
    // ---- COV-054 ------------------------------------------------------------
    cp_region_window : coverpoint rg iff (win_v) {
      bins control_0x02010000    = {R_CTRL};
      bins reset_0x00110000      = {R_RESET};
      bins clock_0x00100000      = {R_CLOCK};
      bins peripheral_0x00001000 = {R_PERIPH};
    }
    cp_boundary_class : coverpoint bc iff (win_v) {
      bins start_base = {B_START}; bins middle = {B_MIDDLE}; bins end_minus_1 = {B_END_M1};
    }
    cross_window_boundary_access : cross cp_region_window, cp_boundary_class, cp_access_type;
    // ---- COV-056 ------------------------------------------------------------
    cp_special_region_scenario : coverpoint sp {
      bins normal_mode_debug_region_access_fault = {SP_NORMAL_DBG_FAULT};
      bins Debug_mode_debug_region_access_allowed = {SP_DEBUG_DBG_ALLOWED};
      bins unmapped_data_access_fault            = {SP_UNMAPPED_DATA_FAULT};
      bins beyond_RAM_fetch_bus_error_case       = {SP_BEYOND_RAM_FETCH};
    }
    cp_bus_response : coverpoint buserr iff (bus_v) {
      bins error = {1'b1};
    }
  endgroup

  cg_memory_map cg_memory_map_i = new();

  int unsigned since_bus_err;

  task automatic access(logic [63:0] a, int unsigned sz, acc_e acc, bit fault, bit dbg, bit is_fetch, bit trapped);
    region_e rg;
    rg = region_of(a);
    for (int r = 0; r < NREG; r++) begin
      for (int b = 0; b < 3; b++) begin
        if (hits_boundary(a, sz, r, bnd_e'(b))) begin
          if (region_e'(r) inside {R_RAM, R_CC, R_UART, R_PLIC, R_CLINT, R_BOOTROM})
            cg_memory_map_i.sample(r*4 + b, 1'b1, acc, fault, region_e'(r), bnd_e'(b), 1'b0, SP_NONE, 1'b0, 1'b0);
          else if (region_e'(r) inside {R_CTRL, R_RESET, R_CLOCK, R_PERIPH})
            cg_memory_map_i.sample(0, 1'b0, acc, fault, region_e'(r), bnd_e'(b), 1'b1, SP_NONE, 1'b0, 1'b0);
        end
      end
    end
    // ---- special regions (COV-056)
    if (rg == R_DEBUG && !dbg && fault)
      cg_memory_map_i.sample(0, 1'b0, acc, fault, rg, B_NONE, 1'b0, SP_NORMAL_DBG_FAULT, 1'b0, 1'b0);
    if (rg == R_DEBUG && dbg && !trapped)
      cg_memory_map_i.sample(0, 1'b0, acc, fault, rg, B_NONE, 1'b0, SP_DEBUG_DBG_ALLOWED, 1'b0, 1'b0);
    if (!is_fetch && rg == R_NONE && fault)
      cg_memory_map_i.sample(0, 1'b0, acc, fault, rg, B_NONE, 1'b0, SP_UNMAPPED_DATA_FAULT, 1'b0, 1'b0);
    if (is_fetch && trapped && a >= REG_BASE[R_RAM] + REG_SIZE[R_RAM])
      cg_memory_map_i.sample(0, 1'b0, acc, fault, rg, B_NONE, 1'b0, SP_BEYOND_RAM_FETCH,
                             since_bus_err < OBS_WINDOW, 1'b1);
  endtask

  task automatic do_rec(cov_rec_t r, bit trapped, logic [63:0] cause);
    // instruction fetch of this instruction
    if (!cif.st.en_xlat) begin
      bit ffault;
      ffault = trapped && (cause == riscv::INSTR_ACCESS_FAULT);
      if (!trapped || cause inside {riscv::INSTR_ACCESS_FAULT, riscv::INSTR_PAGE_FAULT})
        access(r.pc, (r.raw_vld && !r.is_c) ? 4 : 2, A_X, ffault, r.dbg, 1'b1, trapped);
    end
    // data access
    if (r.raw_vld && r.ops_vld && is_mem(r.mn) && !r.ldst_xlat) begin
      acc_e        acc;
      bit          dfault;
      logic [63:0] a;
      if (is_amo_rmw(r.mn))                 acc = A_AMO;
      else if (is_lr(r.mn) || is_sc(r.mn))  acc = A_LRSC;
      else if (is_any_store(r.mn))          acc = A_W;
      else                                  acc = A_R;
      a      = is_atomic(r.mn) ? r.opa : r.vaddr;
      dfault = trapped && (cause inside {riscv::LD_ACCESS_FAULT, riscv::ST_ACCESS_FAULT});
      if (!trapped || dfault)
        access(a, 1 << mem_size_log2(r.mn), acc, dfault, r.dbg, 1'b0, trapped);
    end
  endtask

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      since_bus_err = OBS_WINDOW;
    end else begin
      if (cif.bus_err) since_bus_err = 0;
      else if (since_bus_err < OBS_WINDOW) since_bus_err++;
      for (int i = 0; i < NCP; i++)
        if (cif.ret[i].valid) do_rec(cif.ret[i], 1'b0, '0);
      if (cif.trap.valid && !cif.trap.is_irq)
        do_rec(cif.trap.rec, 1'b1, cif.trap.cause);
    end
  end

endmodule
