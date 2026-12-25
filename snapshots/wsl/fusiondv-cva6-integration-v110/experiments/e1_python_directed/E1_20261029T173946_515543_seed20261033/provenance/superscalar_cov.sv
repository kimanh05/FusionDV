// =============================================================================
// superscalar_cov.sv  -  COV-004 cg_superscalar
// =============================================================================
`include "cva6_cov_defines.svh"
module superscalar_cov (cva6_cov_if cif);
  import cva6_cov_pkg::*;

  // ---------------------------------------------------------------------------
  // COV-004 / FL-006  [CORE] Superscalar / predictor transparency
  // issue_count : scoreboard decoded_instr_valid_i && decoded_instr_ack_o &&
  //               !flush_unissued_instr_i  (ariane_pkg::ISSUE_WIDTH = 1 -> "2" is NA)
  // retire_count: popcount(commit_stage_i.commit_ack_o)
  // branch/mispredict: ex_stage_i.resolved_branch_o in the branch_valid cycle
  // ---------------------------------------------------------------------------
  covergroup cg_superscalar with function sample(logic [1:0] icnt, logic [1:0] rcnt,
                                                  logic brv, logic is_cond, logic taken, logic mis);
    `CVA6_CG_OPTS("cg_superscalar")
    cp_issue_count : coverpoint icnt {
      bins issue_0 = {2'd0};
      bins issue_1 = {2'd1};
      `CVA6_COV_NA_BINS issue_2 = {2'd2};   // NA: single-issue (ariane_pkg::ISSUE_WIDTH=1)
    }
    cp_retire_count : coverpoint rcnt {
      bins retire_0 = {2'd0};
      bins retire_1 = {2'd1};
      bins retire_2 = {2'd2};
    }
    cp_branch_outcome : coverpoint taken iff (brv && is_cond) {
      bins taken     = {1'b1};
      bins not_taken = {1'b0};
    }
    cp_mispredict : coverpoint mis iff (brv) {
      bins mispredict_0 = {1'b0};
      bins mispredict_1 = {1'b1};
    }
  endgroup

  cg_superscalar cg_superscalar_i = new();

  always `CVA6_COV_EDGE begin
    if (cif.rst_n)
      cg_superscalar_i.sample(cif.issue_cnt, cif.retire_cnt, cif.br_resolve,
                              ariane_pkg::op_is_branch(cif.br_op), cif.rbr.is_taken, cif.rbr.is_mispredict);
  end

endmodule
