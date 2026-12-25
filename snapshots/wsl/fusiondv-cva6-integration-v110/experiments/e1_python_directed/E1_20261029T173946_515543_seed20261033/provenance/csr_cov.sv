// =============================================================================
// csr_cov.sv  -  COV-038, COV-039, COV-040, COV-047  cg_csr
// =============================================================================
`include "cva6_cov_defines.svh"
module csr_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [3:0] { SF_MIE, SF_SIE, SF_MPIE, SF_SPIE, SF_MPP, SF_SPP, SF_MPRV, SF_SUM, SF_MXR, SF_FS, SF_NONE } stf_e;
  typedef enum logic [2:0] { DO_INTERRUPT, DO_XRET, DO_MEMORY_ACCESS, DO_FP_ACCESS, DO_NONE } dep_e;
  typedef enum logic [1:0] { CA_RESET_READ, CA_READ, CA_WRITE, CA_NONE } cacc_e;

  // ---------------------------------------------------------------------------
  // CSR instruction events (COV-038/039/047):
  //   WHEN = CSR retire on port0 (commit_ack_o[0] && commit_instr_i[0] is
  //          Zicsr) or TRAP cause 2 on a Zicsr instruction
  //   SAMPLE = raw funct3 / rd / rs1 (zimm), csr_regfile_i.csr_addr_i (== raw
  //          [31:20]), priv_lvl_o, csr_rdata (old value), written value.
  //   CSR class table = cva6_cov_pkg::csr_class() (pulp-v1.0.0 csr_regfile).
  // Status-field events (COV-040): field value sampled at its dependent op:
  //   MIE/SIE  @ pending-and-enabled interrupt edge or interrupt trap
  //   MPIE/MPP @ MRET retire,  SPIE/SPP @ SRET retire
  //   MPRV/SUM/MXR @ load/store/AMO retire or trap
  //   FS       @ FP instruction retire/trap or FP CSR access
  // ---------------------------------------------------------------------------
  covergroup cg_csr with function sample(cov_csr_t c, bit csr_v, csr_class_e cls,
                                          stf_e fld, logic [1:0] fval, dep_e dep,
                                          cacc_e cak, bit cval);
    `CVA6_CG_OPTS("cg_csr")
    // ---- COV-038 ------------------------------------------------------------
    cp_csr_op : coverpoint c.mn iff (csr_v) {
      bins CSRRW  = {I_CSRRW};  bins CSRRS  = {I_CSRRS};  bins CSRRC  = {I_CSRRC};
      bins CSRRWI = {I_CSRRWI}; bins CSRRSI = {I_CSRRSI}; bins CSRRCI = {I_CSRRCI};
    }
    // legal accesses only (illegal RO writes belong to COV-039)
    cp_access_class : coverpoint cls iff (csr_v && !c.illegal) {
      bins RW        = {CSRC_RW};
      bins RO        = {CSRC_RO};
      bins WARL_noop = {CSRC_WARL_NOOP};
    }
    cp_zero_semantic : coverpoint {c.rd == 5'd0, c.rs1 == 5'd0} iff (csr_v) {
      bins rd_x0            = {2'b10, 2'b11};
      bins rs1_x0_or_zimm0  = {2'b01, 2'b11};
      bins ordinary_nonzero = {2'b00};
    }
    // ---- COV-039 ------------------------------------------------------------
    cp_csr_addr_class : coverpoint cls iff (csr_v) {
      bins implemented_RW = {CSRC_RW};
      bins implemented_RO = {CSRC_RO};
      bins WARL_noop      = {CSRC_WARL_NOOP};
      bins unimplemented  = {CSRC_UNIMPL};
    }
    cp_priv : coverpoint c.priv iff (csr_v) {
      bins M = {riscv::PRIV_LVL_M}; bins S = {riscv::PRIV_LVL_S}; bins U = {riscv::PRIV_LVL_U};
    }
    cp_access_kind : coverpoint c.kind iff (csr_v) {
      bins read = {CK_READ}; bins write = {CK_WRITE}; bins set = {CK_SET}; bins clear = {CK_CLEAR};
    }
    cp_outcome : coverpoint c.illegal iff (csr_v) {
      bins commit              = {1'b0};
      bins Illegal_Instruction = {1'b1};
    }
    // "every defined legal/illegal scenario"; nonsensical combinations removed
    cross_csr_legality : cross cp_csr_addr_class, cp_priv, cp_outcome {
      ignore_bins unimpl_commit = binsof(cp_csr_addr_class.unimplemented) && binsof(cp_outcome.commit);
      // NA: every WARL no-op CSR (misa, mhpmcounter/mhpmevent9..31) is M-level
      `CVA6_COV_NA_BINS warl_low_commit = binsof(cp_csr_addr_class.WARL_noop) && binsof(cp_priv) intersect {riscv::PRIV_LVL_S, riscv::PRIV_LVL_U} && binsof(cp_outcome.commit);
    }
    // ---- COV-040 ------------------------------------------------------------
    cp_status_field : coverpoint fld iff (fld != SF_NONE) {
      bins MIE = {SF_MIE}; bins SIE = {SF_SIE}; bins MPIE = {SF_MPIE}; bins SPIE = {SF_SPIE};
      bins MPP = {SF_MPP}; bins SPP = {SF_SPP}; bins MPRV = {SF_MPRV}; bins SUM = {SF_SUM};
      bins MXR = {SF_MXR}; bins FS = {SF_FS};
    }
    cp_field_value : coverpoint fval iff (fld != SF_NONE) {
      bins value_0 = {2'd0}; bins value_1 = {2'd1}; bins value_2 = {2'd2}; bins value_3 = {2'd3};
    }
    cp_dependent_operation : coverpoint dep iff (fld != SF_NONE) {
      bins interrupt = {DO_INTERRUPT}; bins xRET = {DO_XRET};
      bins memory_access = {DO_MEMORY_ACCESS}; bins FP_access = {DO_FP_ACCESS};
    }
    // added: "every field's legal values" (binary 0/1, MPP U/S/M, SPP U/S, FS 4 states)
    cross_status_field_value : cross cp_status_field, cp_field_value {
      ignore_bins binary_hi = binsof(cp_status_field) intersect {SF_MIE, SF_SIE, SF_MPIE, SF_SPIE, SF_MPRV, SF_SUM, SF_MXR, SF_SPP} &&
                              binsof(cp_field_value) intersect {2'd2, 2'd3};
      ignore_bins mpp_h     = binsof(cp_status_field.MPP) && binsof(cp_field_value.value_2);
    }
    // ---- COV-047 ------------------------------------------------------------
    cp_id_csr : coverpoint c.addr iff (csr_v && !c.illegal && (c.kind == CK_READ || c.rd != 5'd0)) {
      bins misa = {12'h301}; bins mvendorid = {12'hF11}; bins marchid = {12'hF12};
      bins mimpid = {12'hF13}; bins mhartid = {12'hF14};
      bins mconfigptr = {12'hF15};
    }
    cp_cache_csr : coverpoint c.addr iff (csr_v && !c.illegal) {
      bins icache_0x7C0 = {CSR_ICACHE_ADDR};
      bins dcache_0x7C1 = {CSR_DCACHE_ADDR};
    }
    // renamed from matrix "cp_access_kind" (name already used by COV-039 in cg_csr)
    cp_cache_access_kind : coverpoint cak iff (cak != CA_NONE) {
      bins reset_read = {CA_RESET_READ}; bins read = {CA_READ}; bins write = {CA_WRITE};
    }
    cp_cache_value : coverpoint cval iff (cak != CA_NONE) {
      bins value_0 = {1'b0}; bins value_1 = {1'b1};
    }
    cross_cache_csr_access_kind : cross cp_cache_csr, cp_cache_access_kind;
    cross_cache_csr_value       : cross cp_cache_csr, cp_cache_value;
  endgroup

  cg_csr cg_csr_i = new();

  bit icache_touched, dcache_touched;   // written since reset
  bit irq_pe_q;

  task automatic s_field(stf_e f, logic [1:0] v, dep_e d);
    cov_csr_t z; z = '0;
    cg_csr_i.sample(z, 1'b0, CSRC_UNIMPL, f, v, d, CA_NONE, 1'b0);
  endtask

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      icache_touched = 1'b0;
      dcache_touched = 1'b0;
      irq_pe_q       = 1'b0;
    end else begin
      cov_csr_t c;
      cacc_e    cak;
      bit       cval, irq_pe;
      riscv::mstatus_rv_t ms;
      c  = cif.csr;
      ms = cif.st.mstatus;
      // ---------------- CSR instructions
      if (c.valid) begin
        cak  = CA_NONE;
        cval = 1'b0;
        if (!c.illegal && c.addr inside {CSR_ICACHE_ADDR, CSR_DCACHE_ADDR}) begin
          bit touched;
          touched = (c.addr == CSR_ICACHE_ADDR) ? icache_touched : dcache_touched;
          if (c.kind != CK_READ) begin
            cak = CA_WRITE; cval = c.wval[0];
            // CSRRW/CSRRS/CSRRC with rd != x0 also read the old value
            if (c.rd != 5'd0)
              cg_csr_i.sample(c, 1'b1, csr_class(c.addr), SF_NONE, 2'd0, DO_NONE,
                              touched ? CA_READ : CA_RESET_READ, c.rdata[0]);
            if (c.addr == CSR_ICACHE_ADDR) icache_touched = 1'b1; else dcache_touched = 1'b1;
          end else begin
            cak = touched ? CA_READ : CA_RESET_READ; cval = c.rdata[0];
          end
        end
        cg_csr_i.sample(c, 1'b1, csr_class(c.addr), SF_NONE, 2'd0, DO_NONE, cak, cval);
      end
      // ---------------- status-field dependent operations
      // interrupt: rising edge of "some interrupt pending & enabled", and interrupt traps
      irq_pe = |((cif.st.mip | (64'(cif.irq[1]) << riscv::IRQ_S_EXT)) & cif.st.mie);
      if ((irq_pe && !irq_pe_q) || (cif.trap.valid && cif.trap.is_irq)) begin
        s_field(SF_MIE, {1'b0, ms.mie}, DO_INTERRUPT);
        s_field(SF_SIE, {1'b0, ms.sie}, DO_INTERRUPT);
      end
      irq_pe_q = irq_pe;
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid) begin
          if (r.mn == I_MRET) begin s_field(SF_MPIE, {1'b0, ms.mpie}, DO_XRET); s_field(SF_MPP, ms.mpp, DO_XRET); end
          if (r.mn == I_SRET) begin s_field(SF_SPIE, {1'b0, ms.spie}, DO_XRET); s_field(SF_SPP, {1'b0, ms.spp}, DO_XRET); end
          if (is_mem(r.mn)) begin
            s_field(SF_MPRV, {1'b0, ms.mprv}, DO_MEMORY_ACCESS);
            s_field(SF_SUM,  {1'b0, ms.sum},  DO_MEMORY_ACCESS);
            s_field(SF_MXR,  {1'b0, ms.mxr},  DO_MEMORY_ACCESS);
          end
          if (is_fp_mn(r.mn)) s_field(SF_FS, ms.fs, DO_FP_ACCESS);
        end
      end
      if (cif.trap.valid && !cif.trap.is_irq && cif.trap.rec.raw_vld) begin
        if (is_mem(cif.trap.rec.mn)) begin
          s_field(SF_MPRV, {1'b0, ms.mprv}, DO_MEMORY_ACCESS);
          s_field(SF_SUM,  {1'b0, ms.sum},  DO_MEMORY_ACCESS);
          s_field(SF_MXR,  {1'b0, ms.mxr},  DO_MEMORY_ACCESS);
        end
        if (is_fp_mn(cif.trap.rec.mn)) s_field(SF_FS, ms.fs, DO_FP_ACCESS);
      end
      if (c.valid && c.addr inside {12'h001, 12'h002, 12'h003, 12'h800})
        s_field(SF_FS, ms.fs, DO_FP_ACCESS);
    end
  end

endmodule
