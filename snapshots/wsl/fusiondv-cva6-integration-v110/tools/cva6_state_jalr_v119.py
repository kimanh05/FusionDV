"""Bounded JALR RTL proxy to native coverage audit; STATE stays fail-closed."""
import sys,json,time,uuid,os,importlib.util,re,shlex,fcntl
from pathlib import Path
import cva6_state_bmc_v118 as b
import cva6_coverage_plan_v114 as p
import cva6_pending_coverage_v116 as ledger
ROOT=b.ROOT
C=p.DEFAULT_CVA6
TARGET="cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_1"
def witness(text):
 ids={}; vals={}
 for line in text.splitlines():
  f=line.split()
  if len(f)>4 and f[0]=="$var" and f[4] in ("base","offset"):ids[f[3]]=f[4]
  if line.startswith("b") and len(f)==2 and f[1] in ids:
   n=ids[f[1]];v=int(f[0][1:],2)
   if n in vals and vals[n]!=v:raise ValueError("unstable input")
   vals[n]=v
 if set(vals)!={"base","offset"}:raise ValueError("missing input")
 a,i=vals["base"],vals["offset"]
 if not (0x80000100<=a<=0x80000200 and 0<i<2048 and a+i==0x80000201):raise ValueError("illegal witness")
 return a,i
def main():
 b.preflight()
 baseline=C/"logs/round1g/coverage_round1g_merged.dat"
 official="7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba"
 assert b.sha(baseline)==official
 report=p.old.load_report(C/"logs/round1g/bridge/round1g_coverage.json")
 snap=ledger.snapshot(C,report)
 assert next(x.hits for x in report.bins if x.id==TARGET)==0
 assert TARGET not in snap["distinct_candidate_bins"]
 out=ROOT/"experiments/cva6_closure/state_jalr_v119"/(time.strftime("%Y%m%dT%H%M%SZ",time.gmtime())+"-"+uuid.uuid4().hex[:8]);out.mkdir(parents=True)
 (out/"ledger_before.json").write_text(json.dumps(snap,indent=2))
 result=dict(target=TARGET,target_before="MISS_BASELINE_AND_UNION",execution_ready=False,witness_to_dut="PROXY_ONLY",coverage_merge="NOT_RUN",architectural_equivalence="NOT_CHECKED",formal_status="NOT_RUN",output=str(out))
 sources=[b.PROFILE,Path(json.loads(b.PROFILE.read_text())["tool_bin"])/"yosys",Path(json.loads(b.PROFILE.read_text())["tool_bin"])/"yosys-smtbmc",Path(json.loads(b.PROFILE.read_text())["tool_bin"])/"z3",C/"core/branch_unit.sv",C/"src/cov/rv64i_ctrl_cov.sv",C/"src/cov/cva6_cov_top.sv",C/"core/include/ariane_pkg.sv",Path(__file__),baseline,C/"work-ver-cov/Variane_testharness"]
 result["inputs"]={str(x):b.sha(x) for x in sources}
 try:
  harness="""// Narrow package shims: branch arithmetic proxy, not complete CVA6 configuration.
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
  f='0;f.operation=JALR;f.operand_a=base;f.imm={{52{offset[11]}},offset};
 end
 branch_unit #(.CVA6Cfg(3'b101)) dut(
 .clk_i(clk_i),.rst_ni(1'b1),.v_i(1'b0),.debug_mode_i(1'b0),
 .fu_data_i(f),.pc_i(64'h8000000c),.is_compressed_instr_i(1'b0),
 .fu_valid_i(1'b1),.branch_valid_i(1'b1),.branch_comp_res_i(1'b1),
 .branch_predict_i('0),.branch_result_o(link),.resolved_branch_o(resolved),
 .resolve_branch_o(ready),.branch_exception_o(ex));
 always @(posedge clk_i) begin
 assume(base>=64'h80000100 && base<=64'h80000200);
 assume(offset>0 && offset<2048);
 cover((base+offset)==64'h80000201 && resolved.target_address==64'h80000200
 && resolved.valid && resolved.is_taken && ready && !ex.valid && link==64'h80000010);
 end
endmodule
"""
  (out/"harness.sv").write_text(harness)
  tool=Path(json.loads(b.PROFILE.read_text())["tool_bin"]);os.environ["PATH"]=str(tool)+":"+os.environ["PATH"]
  (out/"build.ys").write_text(f"read_slang --top jalr_formal {out/'harness.sv'} {C/'core/branch_unit.sv'}; prep -top jalr_formal -flatten; async2sync; dffunmap; write_smt2 -wires model.smt2\n")
  b.run([str(tool/"yosys"),"-m","slang","-s","build.ys"],out,"elaborate.log",60)
  b.run([str(tool/"yosys-smtbmc"),"-s","z3","-c","-t","2","--dump-vcd","witness.vcd","--dump-yw","witness.yw","model.smt2"],out,"cover.log",30)
  assert "Status: PASSED" in (out/"cover.log").read_text()
  a,i=witness((out/"witness.vcd").read_text())
  result.update(formal_status="RTL_PROXY_COVER_REACHED",operand_base=a,immediate=i,raw_target=a+i,cleared_target=(a+i)&~1,
   proxy_scope="Unchanged branch_unit RTL, narrow type/config shims; no full-core temporal-state equivalence.")
  asm=f""".option norvc
.section .text.init
.globl _start
_start:
 li t0, {a}
 jalr ra, {i}(t0)
return_pc:
 j fail
.org 0x200
target:
 la t1, return_pc
 bne ra, t1, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""
  (out/"program.S").write_text(asm)
  (out/"link.ld").write_text("OUTPUT_ARCH(riscv)\nENTRY(_start)\nSECTIONS { . = 0x80000000; .text : { *(.text.init) *(.text*) } . = 0x80001000; .tohost : { *(.tohost) } }\n")
  b.run(["/usr/bin/riscv64-unknown-elf-gcc","-march=rv64im","-mabi=lp64","-nostdlib","-nostartfiles","-Wl,--no-relax","-T",str(out/"link.ld"),str(out/"program.S"),"-o",str(out/"program.elf")],out,"compile.log",30)
  b.run(["/usr/bin/riscv64-unknown-elf-objdump","-d",str(out/"program.elf")],out,"disassembly.log",15)
  (out/"logs/round1b").mkdir(parents=True)
  cmd=[str(C/"work-ver-cov/Variane_testharness"),"--max-cycles=30000",str(out/"program.elf"),"+tohost_addr=0x80001000"]
  with (C/".fusiondv-dut-worker.lock").open("a") as lock:
   fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
   b.run(["timeout","-k","5s","120s","script","-q","-e","-c",shlex.join(cmd),"/dev/null"],out,"dut.log",140)
  assert re.search(r"\*\*\* SUCCESS \*\*\* \(tohost = 0\)",(out/"dut.log").read_text(errors="replace"))
  spec=importlib.util.spec_from_file_location("bridge",C/"tests/round1e/cva6_verilator_bridge.py");br=importlib.util.module_from_spec(spec);spec.loader.exec_module(br)
  old=br.read_covergroups(baseline);new=br.read_covergroups(out/"logs/round1b/coverage_smoke.dat")
  assert old.keys()==new.keys() and br.fingerprint(new)=="cva6_cov_8006298144a3ce6c"
  from cva6_state_verify_v119 import check_trace
  trace_check=check_trace((out/"trace_rvfi_hart_00.dasm").read_text(),a,i)
  result["rvfi_validation"]=trace_check
  result["witness_to_dut"]="INPUT_TARGET_LINK_CORRELATED_RVFI_AND_NATIVE_BIN"
  candidates=sorted(k for k in old if old[k]==0 and new[k]>0)
  novel=sorted(set(candidates)-set(snap["distinct_candidate_bins"]))
  result.update(status="DUT_COMPLETED_CANDIDATE_AUDIT",target_hits=new[TARGET],isolated_hit=sum(v>0 for v in new.values()),candidate_bins=candidates,new_over_union=novel,new_over_baseline_count=len(candidates),new_over_union_count=len(novel),
   union_before=report.covered+len(snap["distinct_candidate_bins"]),union_after_audit=report.covered+len(snap["distinct_candidate_bins"])+len(novel),ledger_registration="NOT_RUN",
   blocker="No full-core internal branch trace or verified STATE agent handoff. Native bin and ELF link check are observed, not full-state equivalence.")
 except Exception as e:
  result.update(status="FAILED_CLOSED",error=repr(e))
 finally:
  drift=[str(x) for x in sources if b.sha(x)!=result["inputs"][str(x)]]
  if drift:result.update(status="FAILED_CLOSED",error="input drift: "+repr(drift),target_hits=0)
  result["baseline_sha256_after"]=b.sha(baseline)
  assert result["baseline_sha256_after"]==official
  result["artifacts"]={str(x):b.sha(x) for x in out.rglob("*") if x.is_file()}
  (out/"result.json").write_text(json.dumps(result,indent=2)+"\n")
  print(json.dumps(result,indent=2))
 return 0 if result.get("target_hits",0)>0 else 1
if __name__=="__main__":sys.exit(main())
