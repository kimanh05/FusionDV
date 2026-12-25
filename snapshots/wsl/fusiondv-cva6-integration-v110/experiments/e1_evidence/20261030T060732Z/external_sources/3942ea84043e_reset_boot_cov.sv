// =============================================================================
// reset_boot_cov.sv  -  COV-002 cg_reset_boot
// =============================================================================
`include "cva6_cov_defines.svh"
module reset_boot_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // COV-002 / FL-002  [CORE] Reset / boot state
  // WHEN : first RETIRE after reset deassert (cif.first_retire)
  // SAMPLE: commit pc, priv_lvl_o, satp_q, mtvec_q (== boot_addr + 0x40)
  // A mismatch is a checker FAIL, it simply leaves the bin un-hit here.
  // ---------------------------------------------------------------------------
  covergroup cg_reset_boot with function sample(bit pc_is_boot, riscv::priv_lvl_t priv,
                                                 logic [63:0] satp, bit mtvec_ok);
    `CVA6_CG_OPTS("cg_reset_boot")
    cp_first_pc : coverpoint pc_is_boot {
      bins boot_addr = {1'b1};
    }
    cp_reset_priv : coverpoint priv {
      bins M = {riscv::PRIV_LVL_M};
    }
    cp_reset_satp : coverpoint (satp == 64'h0) {
      bins Bare = {1'b1};
    }
    cp_reset_mtvec : coverpoint mtvec_ok {
      bins boot_addr_plus_0x40 = {1'b1};
    }
  endgroup

  cg_reset_boot cg_reset_boot_i = new();

  always `CVA6_COV_EDGE begin
    if (cif.rst_n && cif.first_retire) begin
      cov_rec_t r;
      r = cif.ret[0];
      cg_reset_boot_i.sample(r.pc == cif.boot_addr, r.priv, cif.st.satp,
                             cif.st.mtvec == (cif.boot_addr + 64'h40));
    end
  end

endmodule
