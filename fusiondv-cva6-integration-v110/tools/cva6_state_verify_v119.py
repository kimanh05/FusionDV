"""Read-only revalidation of v119 evidence; no ledger promotion."""
import json,re,sys,importlib.util
from pathlib import Path
import cva6_state_bmc_v118 as b
import cva6_coverage_plan_v114 as p
import cva6_pending_coverage_v116 as ledger
from cva6_state_jalr_v119 import witness,TARGET
def check_trace(text,a,i):
 regs={};rows=[]
 for line in text.splitlines():
  m=re.match(r"3 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)",line)
  if not m:continue
  pc,insn=int(m[1],16),int(m[2],16)
  row=dict(pc=pc,instruction=insn)
  if (insn&0x7f)==0x67 and ((insn>>7)&31)==1:
   rs=(insn>>15)&31;imm=insn>>20;imm=imm-4096 if imm&2048 else imm
   if regs.get(rs)==a and imm==i:
    row["match"]=True
    write=re.search(r"x\s*1 0x([0-9a-f]+)",m[3])
    if not write or int(write[1],16)!=pc+4:raise ValueError("link mismatch")
  for reg,val in re.findall(r"x\s*(\d+) 0x([0-9a-f]+)",m[3]):regs[int(reg)]=int(val,16)
  rows.append(row)
 matched=[n for n,r in enumerate(rows) if r.get("match")]
 if len(matched)!=1:raise ValueError("witness JALR missing/ambiguous")
 n=matched[0]
 if n+1>=len(rows) or rows[n+1]["pc"]!=((a+i)&~1):raise ValueError("target mismatch")
 return dict(status="RVFI_INPUT_TARGET_LINK_MATCH",pc=hex(rows[n]["pc"]),base=hex(a),immediate=i,raw_target=hex(a+i),next_retired_pc=hex(rows[n+1]["pc"]),link=hex(rows[n]["pc"]+4),internal_fsm_equivalence="NOT_CHECKED")
def verify(path):
 path=Path(path).resolve();r=json.loads(path.read_text());root=path.parent
 if r["status"]!="DUT_COMPLETED_CANDIDATE_AUDIT" or r.get("execution_ready") is not False:raise ValueError("invalid status")
 for collection in ("inputs","artifacts"):
  for name,digest in r[collection].items():
   q=Path(name)
   if collection=="artifacts" and not q.resolve().is_relative_to(root):raise ValueError("artifact outside run")
   if b.sha(q)!=digest:raise ValueError("hash mismatch: "+name)
 a,i=witness((root/"witness.vcd").read_text())
 trace=check_trace((root/"trace_rvfi_hart_00.dasm").read_text(),a,i)
 spec=importlib.util.spec_from_file_location("bridge",p.DEFAULT_CVA6/"tests/round1e/cva6_verilator_bridge.py");br=importlib.util.module_from_spec(spec);spec.loader.exec_module(br)
 old=br.read_covergroups(p.DEFAULT_CVA6/"logs/round1g/coverage_round1g_merged.dat");new=br.read_covergroups(root/"logs/round1b/coverage_smoke.dat")
 if old.keys()!=new.keys() or br.fingerprint(new)!="cva6_cov_8006298144a3ce6c":raise ValueError("universe mismatch")
 before=json.loads((root/"ledger_before.json").read_text())
 candidates=sorted(k for k in old if old[k]==0 and new[k]>0)
 novel=sorted(set(candidates)-set(before["distinct_candidate_bins"]))
 if old[TARGET]!=0 or TARGET in before["distinct_candidate_bins"] or new[TARGET]<=0:raise ValueError("target not novel hit")
 if candidates!=r["candidate_bins"] or novel!=r["new_over_union"]:raise ValueError("coverage claim mismatch")
 return dict(status="EVIDENCE_REVERIFIED",target=TARGET,target_hits=new[TARGET],new_over_baseline=candidates,new_over_saved_union=novel,rvfi=trace,execution_ready=False,coverage_merge="NOT_RUN")
if __name__=="__main__":print(json.dumps(verify(sys.argv[1]),indent=2))
