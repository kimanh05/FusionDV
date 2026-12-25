// =============================================================================
// rv64i_mem_cov.sv  -  COV-008 / COV-009  cg_rv64i_mem
// =============================================================================
`include "cva6_cov_defines.svh"
module rv64i_mem_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(i) of a legal (non-trapping) integer load / store
  // SAMPLE: vaddr = fu_data.operand_a + imm captured at lsu_valid (the value
  //         ex_stage_i.lsu_i.i_load_unit / i_store_unit receive in
  //         lsu_ctrl_i.vaddr), loaded value = commit_stage_i.wdata_o[i].
  // so = {log2(size)[1:0], vaddr[2:0]}  (offset inside the 8-byte beat)
  // ---------------------------------------------------------------------------
  covergroup cg_rv64i_mem with function sample(rv_instr_e mn, bit is_ld, bit is_st, bit msb, logic [4:0] so);
    `CVA6_CG_OPTS("cg_rv64i_mem")
    // ---- COV-008 ------------------------------------------------------------
    cp_load_opcode : coverpoint mn iff (is_ld) {
      bins LB = {I_LB}; bins LBU = {I_LBU}; bins LH = {I_LH}; bins LHU = {I_LHU};
      bins LW = {I_LW}; bins LWU = {I_LWU}; bins LD = {I_LD};
    }
    cp_load_data_class : coverpoint msb iff (is_ld) {
      bins msb0_data = {1'b0};
      bins msb1_data = {1'b1};
    }
    cp_addr_offset_class : coverpoint so iff (is_ld) {
      bins byte_off[]  = {[5'b00_000:5'b00_111]};                      // 0..7
      bins half_off[]  = {5'b01_000, 5'b01_010, 5'b01_100, 5'b01_110}; // 0,2,4,6
      bins word_off[]  = {5'b10_000, 5'b10_100};                       // 0,4
      bins dword_off0  = {5'b11_000};                                  // 0
    }
    // ---- COV-009 ------------------------------------------------------------
    cp_store_opcode : coverpoint mn iff (is_st) {
      bins SB = {I_SB}; bins SH = {I_SH}; bins SW = {I_SW}; bins SD = {I_SD};
    }
    cp_store_byte_lane : coverpoint so iff (is_st) {
      bins SB_lane[] = {[5'b00_000:5'b00_111]};
      bins SH_lane[] = {5'b01_000, 5'b01_010, 5'b01_100, 5'b01_110};
      bins SW_lane[] = {5'b10_000, 5'b10_100};
      bins SD_lane0  = {5'b11_000};
    }
  endgroup

  cg_rv64i_mem cg_rv64i_mem_i = new();

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t    r;
        int unsigned lg;
        bit          ld, st, msb;
        r  = cif.ret[i];
        ld = is_load_mn(r.mn);
        st = is_store_mn(r.mn);
        if (r.valid && r.ops_vld && (ld || st)) begin
          lg  = mem_size_log2(r.mn);
          msb = r.result[(8 << lg) - 1];
          cg_rv64i_mem_i.sample(r.mn, ld, st, msb, {lg[1:0], r.vaddr[2:0]});
        end
      end
    end
  end

endmodule
