// Narrow package shims: branch arithmetic proxy, not complete CVA6 configuration.
package config_pkg;
 typedef struct packed {bit TvalEn;bit RVH;bit RVC;} cva6_cfg_t;
 localparam cva6_cfg_t cva6_cfg_empty='0;
endpackage
package riscv;
 localparam VLEN=64,XLEN=64,GPLEN=41,INSTR_ADDR_MISALIGNED=0;
endpackage
package ariane_pkg;
 typedef enum logic [3:0] {JALR,EQ,NE,LTS,GES,LTU,GEU} fu_op;
 typedef enum logic [2:0] {NoCF,Branch,Jump,JumpR,Return} cf_t;
 typedef struct packed {logic valid;logic[63:0] pc,target_address;logic is_mispredict,is_taken;cf_t cf_type;} bp_resolve_t;
 typedef struct packed {cf_t cf;logic[63:0] predict_address;} branchpredict_sbe_t;
 typedef struct packed {logic[63:0] cause,tval;logic[40:0] tval2;logic[63:0] tinst;logic gva,valid;} exception_t;
 typedef struct packed {fu_op operation;logic[63:0] operand_a,operand_b,imm;} fu_data_t;
 function automatic logic op_is_branch(input fu_op op);
  return op inside {EQ,NE,LTS,GES,LTU,GEU};
 endfunction
endpackage
module jalr_formal(input logic clk_i,input logic[63:0] base,input logic[11:0] offset);
 import ariane_pkg::*;
 fu_data_t f;
 bp_resolve_t resolved;
 exception_t ex;
 logic[63:0] link;
 logic ready;
 always_comb begin
  f='0;f.operation=EQ;f.operand_a=base-64'h80000000;f.operand_b={52'b0,offset};f.imm=64'h1f8;
 end
 branch_unit #(.CVA6Cfg(3'b101)) dut(
 .clk_i(clk_i),.rst_ni(1'b1),.v_i(1'b0),.debug_mode_i(1'b0),
 .fu_data_i(f),.pc_i(64'h80000008),.is_compressed_instr_i(1'b0),
 .fu_valid_i(1'b1),.branch_valid_i(1'b1),.branch_comp_res_i(f.operand_a==f.operand_b),
 .branch_predict_i('0),.branch_result_o(link),.resolved_branch_o(resolved),
 .resolve_branch_o(ready),.branch_exception_o(ex));
 always @(posedge clk_i) begin
 assume(base>=64'h80000110 && base<=64'h8000011f);
 assume(offset>0 && offset<2048);
 cover(f.operand_a==f.operand_b && resolved.target_address==64'h80000200
 && resolved.valid && resolved.is_taken && ready && !ex.valid && link==64'h8000000c);
 end
endmodule
