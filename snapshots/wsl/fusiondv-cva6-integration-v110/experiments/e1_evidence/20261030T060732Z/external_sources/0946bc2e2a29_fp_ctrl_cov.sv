// =============================================================================
// fp_ctrl_cov.sv  -  COV-030  cg_fp_ctrl
// =============================================================================
`include "cva6_cov_defines.svh"
module fp_ctrl_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  typedef enum logic [2:0] { AL_FFLAGS_TO_FCSR, AL_FRM_TO_FCSR, AL_FCSR_TO_FFLAGS, AL_FCSR_TO_FRM, AL_NONE } alias_e;

  // ---------------------------------------------------------------------------
  // WHEN  : CSR instruction on fflags(0x001)/frm(0x002)/fcsr(0x003)/ftran(0x800)
  //         committed or trapped (port 0), plus any FP instruction RETIRE/TRAP
  //         for the FS state bin.
  // SAMPLE: csr_regfile_i.mstatus_q.fs, fcsr_q (fflags[4:0], frm[7:5]),
  //         CSR rdata/wdata.  ftran is the fcsr.fprec field (7 bits, CSR 0x800).
  // alias_direction: write X then a later read of Y observes the written field
  //   (tracker cleared when an FP instruction accrues flags in between).
  // ---------------------------------------------------------------------------
  covergroup cg_fp_ctrl with function sample(riscv::xs_t fs, bit fs_v,
                                              logic [11:0] csr, bit csr_v,
                                              alias_e al,
                                              logic [2:0] rm, bit rm_v,
                                              logic [4:0] ff, bit ff_v,
                                              int ftc, bit ft_v,
                                              bit off_illegal);
    `CVA6_CG_OPTS("cg_fp_ctrl")
    cp_fs_state : coverpoint fs iff (fs_v) {
      bins Off = {riscv::Off}; bins Initial = {riscv::Initial};
      bins Clean = {riscv::Clean}; bins Dirty = {riscv::Dirty};
    }
    cp_fp_csr : coverpoint csr iff (csr_v) {
      bins fflags = {12'h001}; bins frm = {12'h002}; bins fcsr = {12'h003}; bins ftran = {12'h800};
    }
    cp_alias_direction : coverpoint al {
      bins fflags_to_fcsr = {AL_FFLAGS_TO_FCSR};
      bins frm_to_fcsr    = {AL_FRM_TO_FCSR};
      bins fcsr_to_fflags = {AL_FCSR_TO_FFLAGS};
      bins fcsr_to_frm    = {AL_FCSR_TO_FRM};
    }
    cp_rm : coverpoint rm iff (rm_v) {
      bins RNE = {3'd0}; bins RTZ = {3'd1}; bins RDN = {3'd2}; bins RUP = {3'd3}; bins RMM = {3'd4};
    }
    cp_fflags : coverpoint ff iff (ff_v) {
      wildcard bins NV = {5'b1????};
      wildcard bins DZ = {5'b?1???};
      wildcard bins OF = {5'b??1??};
      wildcard bins UF = {5'b???1?};
      wildcard bins NX = {5'b????1};
      bins          none = {5'b00000};
    }
    cp_ftran_pattern : coverpoint ftc iff (ft_v) {
      bins pattern_0x00 = {0};
      bins pattern_0x7F = {1};
      bins walking_1_over_bits0_to6[] = {[2:8]};
    }
    // added: "FS=Off negative accesses must hit Illegal Instruction scenario"
    cp_fs_off_access : coverpoint off_illegal {
      bins FS_Off_access_IllegalInstruction = {1'b1};
    }
  endgroup

  cg_fp_ctrl cg_fp_ctrl_i = new();

  // alias tracker
  logic [11:0] last_wr_csr;
  logic [7:0]  last_wr_val;
  bit          last_wr_vld;

  always `CVA6_COV_EDGE begin
    if (!cif.rst_n) begin
      last_wr_vld = 1'b0;
    end else begin
      cov_csr_t c;
      c = cif.csr;
      // ---- FP CSR accesses
      if (c.valid && c.addr inside {12'h001, 12'h002, 12'h003, 12'h800}) begin
        alias_e     al;
        bit         reads, writes;
        logic [2:0] rmv;
        logic [4:0] ffv;
        reads  = (c.kind == CK_READ) || (c.rd != 5'd0) || (c.kind inside {CK_SET, CK_CLEAR});
        writes = (c.kind != CK_READ);
        al     = AL_NONE;
        if (!c.illegal && reads && last_wr_vld) begin
          if (c.addr == 12'h003 && last_wr_csr == 12'h001 && c.rdata[4:0] == last_wr_val[4:0]) al = AL_FFLAGS_TO_FCSR;
          if (c.addr == 12'h003 && last_wr_csr == 12'h002 && c.rdata[7:5] == last_wr_val[2:0]) al = AL_FRM_TO_FCSR;
          if (c.addr == 12'h001 && last_wr_csr == 12'h003 && c.rdata[4:0] == last_wr_val[4:0]) al = AL_FCSR_TO_FFLAGS;
          if (c.addr == 12'h002 && last_wr_csr == 12'h003 && c.rdata[2:0] == last_wr_val[7:5]) al = AL_FCSR_TO_FRM;
        end
        // rm / fflags value carried by this access (written value if writing, else read value)
        rmv = (c.addr == 12'h002) ? (writes ? c.wval[2:0] : c.rdata[2:0]) : (writes ? c.wval[7:5] : c.rdata[7:5]);
        ffv = writes ? c.wval[4:0] : c.rdata[4:0];
        cg_fp_ctrl_i.sample(cif.st.mstatus.fs, 1'b1, c.addr, 1'b1, al,
                            rmv, !c.illegal && c.addr inside {12'h002, 12'h003},
                            ffv, !c.illegal && c.addr inside {12'h001, 12'h003},
                            walk_code(c.wval, 7), !c.illegal && writes && c.addr == 12'h800,
                            c.illegal && cif.st.mstatus.fs == riscv::Off);
        if (!c.illegal && writes && c.addr != 12'h800) begin
          last_wr_csr = c.addr;
          last_wr_val = (c.addr == 12'h002) ? {c.wval[2:0], 5'b0} : c.wval[7:0];
          last_wr_vld = 1'b1;
        end
      end
      // ---- FP instructions: FS state + FS=Off illegal
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t r;
        r = cif.ret[i];
        if (r.valid && is_fp_mn(r.mn)) begin
          cg_fp_ctrl_i.sample(cif.st.mstatus.fs, 1'b1, '0, 1'b0, AL_NONE, '0, 1'b0, '0, 1'b0, 0, 1'b0, 1'b0);
          if (r.fflags != '0) last_wr_vld = 1'b0;
        end
      end
      if (cif.trap.valid && !cif.trap.is_irq && cif.trap.rec.raw_vld && is_fp_mn(cif.trap.rec.mn))
        cg_fp_ctrl_i.sample(cif.st.mstatus.fs, 1'b1, '0, 1'b0, AL_NONE, '0, 1'b0, '0, 1'b0, 0, 1'b0,
                            cif.trap.cause == riscv::ILLEGAL_INSTR && cif.st.mstatus.fs == riscv::Off);
    end
  end

endmodule
