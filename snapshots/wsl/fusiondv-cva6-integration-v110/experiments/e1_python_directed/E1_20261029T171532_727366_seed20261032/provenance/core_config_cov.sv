// =============================================================================
// core_config_cov.sv  -  COV-001 cg_core_config, COV-003 cg_pa_width,
//                        COV-005 cg_rv64_width
// =============================================================================
`include "cva6_cov_defines.svh"
module core_config_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // COV-001 / FL-001  [CORE] RTL configuration
  // WHERE: misa (csr_regfile_i.IsaCode, constant), priv_lvl, satp_q.MODE
  // WHEN : every RETIRE after reset (configuration stable)
  // ---------------------------------------------------------------------------
  covergroup cg_core_config with function sample(logic [1:0] mxl, riscv::priv_lvl_t priv, logic [3:0] satp_mode);
    `CVA6_CG_OPTS("cg_core_config")
    cp_xlen : coverpoint mxl {
      bins XLEN_64 = {2'b10};
    }
    cp_priv_support : coverpoint priv {
      bins M = {riscv::PRIV_LVL_M};
      bins S = {riscv::PRIV_LVL_S};
      bins U = {riscv::PRIV_LVL_U};
    }
    cp_translation_mode_support : coverpoint satp_mode {
      bins Bare = {4'h0};
      bins Sv39 = {4'h8};
    }
  endgroup

  // ---------------------------------------------------------------------------
  // COV-003 / FL-004  [CORE] Physical-address width
  // pmpaddr holds PA[55:2]: bit0 = PA[2] (lowest storable), bit53 = PA[55],
  // bits 63:54 unsupported (csr_regfile_i.pmpaddr_q is [PLEN-3:0] = [53:0]).
  // WHEN: committed pmpaddr write, then the next committed read of the same
  // pmpaddr (architectural readback).
  // ---------------------------------------------------------------------------
  covergroup cg_pa_width with function sample(logic [2:0] wcls, logic wcls_v, logic [1:0] rbcls, logic rb_v);
    `CVA6_CG_OPTS("cg_pa_width")
    cp_pmpaddr_write_class : coverpoint wcls iff (wcls_v) {
      wildcard bins low_supported_bit    = {3'b??1};
      wildcard bins high_supported_bit   = {3'b?1?};
      wildcard bins unsupported_high_bit = {3'b1??};
    }
    cp_pmpaddr_readback_class : coverpoint rbcls iff (rb_v) {
      wildcard bins supported_bit_kept        = {2'b?1};
      wildcard bins unsupported_bit_discarded = {2'b1?};
    }
  endgroup

  // ---------------------------------------------------------------------------
  // COV-005 / FL-003  [I] RV64 architectural width
  // WHEN: RETIRE(i); SAMPLE: decoded mnemonic + wdata_o[i]
  // ---------------------------------------------------------------------------
  covergroup cg_rv64_width with function sample(rv_instr_e mn, logic is_w, logic [63:0] res);
    `CVA6_CG_OPTS("cg_rv64_width")
    cp_width_op : coverpoint mn {
      bins LD    = {I_LD};    bins SD    = {I_SD};
      bins ADDIW = {I_ADDIW}; bins SLLIW = {I_SLLIW}; bins SRLIW = {I_SRLIW}; bins SRAIW = {I_SRAIW};
      bins ADDW  = {I_ADDW};  bins SUBW  = {I_SUBW};  bins SLLW  = {I_SLLW};
      bins SRLW  = {I_SRLW};  bins SRAW  = {I_SRAW};
    }
    cp_w_result_bit31 : coverpoint res[31] iff (is_w) {
      bins bit31_0 = {1'b0};
      bins bit31_1 = {1'b1};
    }
    cp_w_signext_ok : coverpoint (res[63:32] == {32{res[31]}}) iff (is_w) {
      bins signext_ok = {1'b1};
    }
  endgroup

  cg_core_config cg_core_config_i = new();
  cg_pa_width    cg_pa_width_i    = new();
  cg_rv64_width  cg_rv64_width_i  = new();

  // pmpaddr readback tracking (COV-003)
  logic [63:0] pmpaddr_last_wr [16];
  bit          pmpaddr_wr_vld  [16];

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid) begin
          cg_core_config_i.sample(cif.isa_code[63:62], r.priv, cif.st.satp.mode);
          cg_rv64_width_i.sample(r.mn, r.mn inside {[I_ADDIW:I_SRAW]}, r.result);
        end
      end
      // ---- COV-003 pmpaddr write / readback
      if (cif.csr.valid && !cif.csr.illegal && cif.csr.addr inside {[12'h3B0:12'h3BF]}) begin
        int k;
        k = cif.csr.addr - 12'h3B0;
        if (cif.csr.kind != CK_READ) begin
          logic [63:0] w;
          w = cif.csr.wval;
          cg_pa_width_i.sample({|w[63:54], w[53], w[0]}, 1'b1, 2'b00, 1'b0);
          pmpaddr_last_wr[k] = w;
          pmpaddr_wr_vld[k]  = 1'b1;
        end else if (pmpaddr_wr_vld[k]) begin
          logic [1:0] rb;
          rb[0] = pmpaddr_last_wr[k][53]     && cif.csr.rdata[53];
          rb[1] = (|pmpaddr_last_wr[k][63:54]) && (cif.csr.rdata[63:54] == '0);
          cg_pa_width_i.sample(3'b000, 1'b0, rb, 1'b1);
        end
      end
    end
  end

endmodule
