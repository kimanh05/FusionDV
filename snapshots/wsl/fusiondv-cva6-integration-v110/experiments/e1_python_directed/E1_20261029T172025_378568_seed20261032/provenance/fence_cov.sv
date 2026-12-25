// =============================================================================
// fence_cov.sv  -  COV-012  cg_fence
// =============================================================================
`include "cva6_cov_defines.svh"
module fence_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // FENCE pred/succ : raw[27:24] / raw[23:20]  (bit3=I, bit2=O, bit1=R, bit0=W)
  // FENCE.I visibility (self-modifying code), oracle built from RTL:
  //   * the last SMC_DEPTH committed integer stores are kept (8-byte granule,
  //     data + byte mask + the FENCE.I epoch in which they retired)
  //   * on every RETIRE the instruction bytes at PC are compared with a store
  //     that covers them:
  //       store epoch == current epoch (no FENCE.I yet) and bytes differ
  //         -> old_instruction_observed_before_fence
  //       store epoch <  current epoch (FENCE.I retired after the store) and
  //         bytes equal -> new_instruction_observed_after_fence
  //   VA==PA is assumed (directed SMC tests run in Bare / M-mode).
  // ---------------------------------------------------------------------------
  covergroup cg_fence with function sample(bit is_fence, logic [3:0] pred, logic [3:0] succ,
                                            int unsigned vis);
    `CVA6_CG_OPTS("cg_fence")
    cp_fence_pred_set : coverpoint pred iff (is_fence) {
      bins R = {4'b0010}; bins W = {4'b0001}; bins RW   = {4'b0011};
      bins I = {4'b1000}; bins O = {4'b0100}; bins IORW = {4'b1111};
    }
    cp_fence_succ_set : coverpoint succ iff (is_fence) {
      bins R = {4'b0010}; bins W = {4'b0001}; bins RW   = {4'b0011};
      bins I = {4'b1000}; bins O = {4'b0100}; bins IORW = {4'b1111};
    }
    cp_fencei_visibility : coverpoint vis {
      bins old_instruction_observed_before_fence = {1};
      bins new_instruction_observed_after_fence  = {2};
    }
  endgroup

  cg_fence cg_fence_i = new();

  localparam int SMC_DEPTH = 16;
  typedef struct {
    bit          vld;
    logic [63:0] addr8;      // 8-byte aligned address
    logic [63:0] data;
    logic [7:0]  be;
    int unsigned epoch;
  } smc_t;
  smc_t        smc [SMC_DEPTH];
  int unsigned smc_wp;
  int unsigned fencei_epoch;

  function automatic int unsigned check_smc(cov_rec_t r);
    int unsigned len, off;
    len = r.is_c ? 2 : 4;
    off = r.pc[2:0];
    if (off + len > 8) return 0;
    for (int k = SMC_DEPTH - 1; k >= 0; k--) begin
      int idx;
      idx = (smc_wp + k) % SMC_DEPTH;      // newest first
      if (smc[idx].vld && smc[idx].addr8 == {r.pc[63:3], 3'b000}) begin
        bit covered, equal;
        covered = 1'b1; equal = 1'b1;
        for (int b = 0; b < len; b++) begin
          if (!smc[idx].be[off + b]) covered = 1'b0;
          if (smc[idx].data[8*(off+b) +: 8] != r.raw[8*b +: 8]) equal = 1'b0;
        end
        if (!covered) return 0;
        if (smc[idx].epoch == fencei_epoch && !equal) return 1;
        if (smc[idx].epoch <  fencei_epoch &&  equal) return 2;
        return 0;
      end
    end
    return 0;
  endfunction

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      foreach (smc[k]) smc[k].vld = 1'b0;
      smc_wp       = 0;
      fencei_epoch = 0;
    end else begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid) begin
          int unsigned vis;
          vis = r.raw_vld ? check_smc(r) : 0;
          cg_fence_i.sample(r.mn == I_FENCE, r.raw[27:24], r.raw[23:20], vis);
          if (r.mn == I_FENCE_I) fencei_epoch++;
          if (is_store_mn(r.mn) && r.ops_vld && !r.ldst_xlat) begin
            int unsigned sz, lane;
            sz = 1 << mem_size_log2(r.mn);
            smc[smc_wp % SMC_DEPTH].vld   = 1'b1;
            smc[smc_wp % SMC_DEPTH].addr8 = {r.vaddr[63:3], 3'b000};
            smc[smc_wp % SMC_DEPTH].data  = '0;
            smc[smc_wp % SMC_DEPTH].be    = '0;
            smc[smc_wp % SMC_DEPTH].epoch = fencei_epoch;
            for (int b = 0; b < sz; b++) begin
              lane = r.vaddr[2:0] + b;
              if (lane < 8) begin
                smc[smc_wp % SMC_DEPTH].data[8*lane +: 8] = r.opb[8*b +: 8];
                smc[smc_wp % SMC_DEPTH].be[lane]          = 1'b1;
              end
            end
            smc_wp = (smc_wp + 1) % SMC_DEPTH;
          end
        end
      end
    end
  end

endmodule
