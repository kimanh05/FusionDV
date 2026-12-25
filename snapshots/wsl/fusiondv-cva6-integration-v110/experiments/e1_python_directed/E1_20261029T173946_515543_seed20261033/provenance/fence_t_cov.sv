// =============================================================================
// fence_t_cov.sv  -  COV-085..087  cg_fence_t
// =============================================================================
`include "cva6_cov_defines.svh"
module fence_t_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [4:0] {
    FP_ALL0, FP_ALL1, FP_F3_0, FP_F3_1, FP_F3_2, FP_F3_3, FP_F3_4, FP_F3_5, FP_F3_6, FP_F3_7,
    FP_RD_X0, FP_RD_X1, FP_RD_OTHER, FP_RS1_X0, FP_RS1_X1, FP_RS1_OTHER, FP_RS2_X0, FP_RS2_X1, FP_RS2_OTHER,
    FP_RANDOM16, FP_NONE
  } fpat_e;
  typedef enum logic [1:0] { PA_NONE_ACT, PA_OUTSTANDING_LS, PA_CACHE_ACT, PA_NA } pact_e;
  typedef enum logic [1:0] { OE_DRAIN, OE_FLUSH, OE_COMPLETION, OE_NONE } oeff_e;
  typedef enum logic [1:0] { CT_MTIP_EDGE, CT_U_EXIT, CT_NONE } ctrig_e;
  typedef enum logic [1:0] { CR_SAME, CR_INCREASE, CR_NONE } crel_e;

  // ---------------------------------------------------------------------------
  // pulp-v1.0.0 fence.t (pulp-v0.1.0+):
  //   decode : decoder.sv OpcodeCustom0 (0x0B) -> op FENCE_T, all other fields
  //            ignored (field-blind); commits on port 0 once no_st_pending
  //   effect : commit_stage_i.fence_t_o -> controller_i FSM
  //            IDLE -> FLUSH_DCACHE -> DRAIN_REQS -> PAD -> RST_UARCH -> IDLE
  //   CSRs   : fence_t_pad 0x7C3 (csr_regfile_i.fence_t_pad_q[31:0]),
  //            fence_t_ceil 0x7C4 (fence_t_ceil_q: [31:0] running max of the
  //            padding measurement, [32] = src_sel, [63:33] = 0)
  //   trigger: controller_i.load_pad_cnt = MTIP rising edge (src_sel=0) or
  //            leaving U-mode (src_sel=1)
  // fence_t_ceil[31:0] exact value is timing dependent: never binned, only the
  // relation new-measurement vs stored maximum.
  // ---------------------------------------------------------------------------
  covergroup cg_fence_t with function sample(bit op_v, fpat_e fp, bit pad_nz, bit pad_v, pact_e pa, oeff_e oe,
                                              int padc, bit padc_v, ctrig_e ct, bit hz, bit hz_v, crel_e cr);
    `CVA6_CG_OPTS("cg_fence_t")
    // ---- COV-085 ------------------------------------------------------------
    cp_opcode0b : coverpoint op_v {
      bins opcode_0x0B = {1'b1};
    }
    cp_field_pattern : coverpoint fp {
      bins all_nonopcode_fields_zero = {FP_ALL0};
      bins all_nonopcode_fields_one  = {FP_ALL1};
      bins funct3_each_0_to_7[]      = {[FP_F3_0:FP_F3_7]};
      bins rd_x0 = {FP_RD_X0};   bins rd_x1 = {FP_RD_X1};   bins rd_other = {FP_RD_OTHER};
      bins rs1_x0 = {FP_RS1_X0}; bins rs1_x1 = {FP_RS1_X1}; bins rs1_other = {FP_RS1_OTHER};
      bins rs2_x0 = {FP_RS2_X0}; bins rs2_x1 = {FP_RS2_X1}; bins rs2_other = {FP_RS2_OTHER};
      bins at_least_16_random_nonopcode_patterns = {FP_RANDOM16};
    }
    // ---- COV-086 ------------------------------------------------------------
    cp_pad_class : coverpoint pad_nz iff (pad_v) {
      bins pad_0       = {1'b0};
      bins pad_nonzero = {1'b1};
    }
    cp_prefence_activity : coverpoint pa {
      bins none                         = {PA_NONE_ACT};
      bins outstanding_load_or_store    = {PA_OUTSTANDING_LS};
      bins cache_activity_if_observable = {PA_CACHE_ACT};
    }
    cp_observed_effect : coverpoint oe {
      bins pipeline_drain_seen = {OE_DRAIN};
      bins required_flush_seen = {OE_FLUSH};
      bins completion_seen     = {OE_COMPLETION};
    }
    // ---- COV-087 ------------------------------------------------------------
    cp_pad_pattern : coverpoint padc iff (padc_v) {
      bins pattern_0x00000000          = {0};
      bins pattern_0xFFFFFFFF          = {1};
      bins pattern_0x00000001          = {2};
      bins walking_1_each_of_32_bits[] = {[2:33]};
    }
    cp_ceil_trigger : coverpoint ct {
      bins MTIP_edge   = {CT_MTIP_EDGE};
      bins U_mode_exit = {CT_U_EXIT};
    }
    cp_ceil_high_zero : coverpoint hz iff (hz_v) {
      bins bits63_33_all_zero = {1'b1};
    }
    cp_ceil_relation : coverpoint cr {
      bins same_when_new_measurement_not_larger = {CR_SAME};
      bins increase_when_new_measurement_larger = {CR_INCREASE};
    }
  endgroup

  cg_fence_t cg_fence_t_i = new();

  task automatic s(bit op_v = 0, fpat_e fp = FP_NONE, bit pad_nz = 0, bit pad_v = 0, pact_e pa = PA_NA,
                   oeff_e oe = OE_NONE, int padc = -1, bit padc_v = 0, ctrig_e ct = CT_NONE,
                   bit hz = 0, bit hz_v = 0, crel_e cr = CR_NONE);
    cg_fence_t_i.sample(op_v, fp, pad_nz, pad_v, pa, oe, padc, padc_v, ct, hz, hz_v, cr);
  endtask

  bit          rand_pat [logic [24:0]];
  logic [2:0]  ft_q;
  bit          seq_v, seq_st_wait, seq_cache_busy, seq_drain, seq_flush;

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      rand_pat.delete();
      ft_q  = FT_IDLE;
      seq_v = 1'b0; seq_st_wait = 1'b0; seq_cache_busy = 1'b0; seq_drain = 1'b0; seq_flush = 1'b0;
    end else begin
      cov_csr_t c;
      cov_rec_t h;
      c = cif.csr;
      h = cif.ret[0];
      // ---- fence.t waiting at the commit head for pending stores (COV-086)
      if (cif.head_valid && h.op == ariane_pkg::FENCE_T && !h.valid && !cif.no_st_pending)
        seq_st_wait = 1'b1;
      // ---- decode / retire (COV-085)
      if (h.valid && h.op == ariane_pkg::FENCE_T && h.raw_vld && !h.is_c) begin
        logic [24:0] f;
        f = h.raw[31:7];
        s(.op_v(h.raw[6:0] == 7'h0B));
        if (f == '0) s(.fp(FP_ALL0));
        if (f == '1) s(.fp(FP_ALL1));
        s(.fp(fpat_e'(int'(FP_F3_0) + h.raw[14:12])));
        s(.fp(h.raw[11:7]  == 0 ? FP_RD_X0  : h.raw[11:7]  == 1 ? FP_RD_X1  : FP_RD_OTHER));
        s(.fp(h.raw[19:15] == 0 ? FP_RS1_X0 : h.raw[19:15] == 1 ? FP_RS1_X1 : FP_RS1_OTHER));
        s(.fp(h.raw[24:20] == 0 ? FP_RS2_X0 : h.raw[24:20] == 1 ? FP_RS2_X1 : FP_RS2_OTHER));
        if (f != '0 && f != '1) rand_pat[f] = 1'b1;
        if (rand_pat.num() >= 16) s(.fp(FP_RANDOM16));
        s(.pad_nz(cif.st.fence_t_pad[31:0] != '0), .pad_v(1'b1));
        seq_v = 1'b1;
      end
      // ---- controller FSM (COV-086)
      if (seq_v) begin
        if (cif.ft_state inside {FT_FLUSH_DCACHE, FT_DRAIN_REQS} && cif.cache_busy) seq_cache_busy = 1'b1;
        if (cif.ft_state == FT_FLUSH_DCACHE && cif.flush_dcache_ack)                 seq_flush      = 1'b1;
        if (cif.ft_state == FT_DRAIN_REQS)                                           seq_drain      = 1'b1;
        if (ft_q == FT_RST_UARCH && cif.ft_state == FT_IDLE) begin
          if (seq_drain) s(.oe(OE_DRAIN));
          if (seq_flush) s(.oe(OE_FLUSH));
          s(.oe(OE_COMPLETION));
          if (seq_st_wait)    s(.pa(PA_OUTSTANDING_LS));
          if (seq_cache_busy) s(.pa(PA_CACHE_ACT));
          if (!seq_st_wait && !seq_cache_busy) s(.pa(PA_NONE_ACT));
          seq_v = 1'b0; seq_st_wait = 1'b0; seq_cache_busy = 1'b0; seq_drain = 1'b0; seq_flush = 1'b0;
        end
      end
      // ---- padding measurement vs stored maximum (COV-087)
      if (cif.ft_state == FT_DRAIN_REQS && cif.ft_drain_cnt == 4'hF) begin
        if (cif.ft_ceil_meas >  cif.st.fence_t_ceil[31:0]) s(.cr(CR_INCREASE));
        else                                                s(.cr(CR_SAME));
      end
      if (cif.ft_load_pad) s(.ct(cif.ft_src_sel ? CT_U_EXIT : CT_MTIP_EDGE));
      ft_q = cif.ft_state;
      // ---- CSRs (COV-087)
      if (c.valid && !c.illegal && c.addr == CSR_FENCE_T_PAD_ADDR && c.kind != CK_READ)
        s(.padc(walk_code(c.wval, 32)), .padc_v(1'b1));
      if (c.valid && !c.illegal && c.addr == CSR_FENCE_T_CEIL_ADDR && (c.kind == CK_READ || c.rd != 0))
        s(.hz(c.rdata[63:33] == '0), .hz_v(1'b1));
    end
  end

endmodule
