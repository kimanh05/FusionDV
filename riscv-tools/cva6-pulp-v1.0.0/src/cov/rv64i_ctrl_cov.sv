// =============================================================================
// rv64i_ctrl_cov.sv  -  COV-010 / COV-011  cg_rv64i_ctrl
// =============================================================================
`include "cva6_cov_defines.svh"
module rv64i_ctrl_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // WHEN  : RETIRE(i)
  // taken : ex_stage_i.resolved_branch_o.is_taken captured in the branch_valid
  //         cycle (keyed by fu_data.trans_id)
  // direction: sign of the decoded branch offset (fu_data.imm); offset 0 is
  //         neither forward nor backward and is not binned
  // JALR pre-clear bit0: (rs1 + imm)[0] before the architectural bit-0 clear
  // ---------------------------------------------------------------------------
  covergroup cg_rv64i_ctrl with function sample(rv_instr_e mn, bit taken, logic [1:0] dir,
                                                 logic [4:0] rd, bit jalr_b0);
    `CVA6_CG_OPTS("cg_rv64i_ctrl")
    // ---- COV-010 ------------------------------------------------------------
    cp_branch_opcode : coverpoint mn {
      bins BEQ = {I_BEQ}; bins BNE  = {I_BNE};  bins BLT  = {I_BLT};
      bins BGE = {I_BGE}; bins BLTU = {I_BLTU}; bins BGEU = {I_BGEU};
    }
    cp_taken : coverpoint taken iff (mn inside {[I_BEQ:I_BGEU]}) {
      bins taken     = {1'b1};
      bins not_taken = {1'b0};
    }
    cp_target_direction : coverpoint dir iff (mn inside {[I_BEQ:I_BGEU]}) {
      bins forward  = {2'b10};   // target > PC
      bins backward = {2'b01};   // target < PC
    }
    cross_branch_opcode_taken     : cross cp_branch_opcode, cp_taken;
    cross_branch_opcode_direction : cross cp_branch_opcode, cp_target_direction;
    // ---- COV-011 ------------------------------------------------------------
    cp_jump_opcode : coverpoint mn {
      bins JAL  = {I_JAL};
      bins JALR = {I_JALR};
    }
    cp_rd_class : coverpoint rd iff (mn inside {I_JAL, I_JALR}) {
      bins x0              = {5'd0};
      bins x1              = {5'd1};
      bins other_x2_to_x31 = {[5'd2:5'd31]};
    }
    cp_jalr_preclear_bit0 : coverpoint jalr_b0 iff (mn == I_JALR) {
      bins preclear_bit0_0 = {1'b0};
      bins preclear_bit0_1 = {1'b1};
    }
    // added: "rd classes x0/x1/other hit where legal" for each jump opcode
    cross_jump_opcode_rd_class : cross cp_jump_opcode, cp_rd_class;
  endgroup

  cg_rv64i_ctrl cg_rv64i_ctrl_i = new();

  always `CVA6_COV_EDGE begin
    if (cif.rst_n) begin
      for (int i = 0; i < NCP; i++) begin
        cov_rec_t   r;
        logic [1:0] dir;
        r = cif.ret[i];
        if (r.valid && r.ops_vld && (is_branch_mn(r.mn) || r.mn inside {I_JAL, I_JALR})) begin
          dir = {($signed(r.imm) > 0), ($signed(r.imm) < 0)};
          cg_rv64i_ctrl_i.sample(r.mn, r.br_taken, dir, r.rd, r.vaddr[0]);
        end
      end
    end
  end

endmodule
