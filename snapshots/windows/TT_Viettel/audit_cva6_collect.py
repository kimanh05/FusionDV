import json,sys,re,subprocess,time,hashlib
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path.insert(0,str(R/'tools'))
import cva6_coverage_plan_v114 as p
import cva6_feedback_plan_v115 as f
out=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8';out.mkdir(exist_ok=False)
report=p.old.load_report(p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json')
rows=[];union=set()
for i in (1,2):
 d=R/f'experiments/cva6_closure/orchestrator_v116/campaign_1aab56780ef8_{i}';result=json.loads((d/'result.json').read_text());run=Path(result['dut_result']).parent
 fb=f.verified_feedback(run,p.DEFAULT_CVA6,report);union.update(fb['candidate_new_bins'])
 elf=d/'generator/generated/program.elf';trace=run/'trace_rvfi_hart_00.dasm'; regs={0:0};events=[];traps=[]
 for line in trace.read_text().splitlines():
  m=re.match(r'core\s+0:\s+(0x[\da-f]+)\s+\((0x[\da-f]+)\)',line)
  if m:
   pc,raw=map(lambda x:int(x,16),m.groups());op=raw&127;funct=(raw>>12)&7
   if op in (0x33,0x3b) and raw>>25==1 and (funct<=3 if op==0x33 else funct==0):
    a,b=(raw>>15)&31,(raw>>20)&31
    events.append(dict(pc=hex(pc),raw=hex(raw),rs1=a,rs2=b,opa=hex(regs[a]) if a in regs else None,opb=hex(regs[b]) if b in regs else None,max_signed=regs.get(a)==0x7fffffffffffffff or regs.get(b)==0x7fffffffffffffff))
  m=re.match(r'3\s+0x[\da-f]+\s+\(0x[\da-f]+\)\s+x\s*(\d+)\s+(0x[\da-f]+)',line)
  if m and int(m[1]):regs[int(m[1])]=int(m[2],16)
  if 'exception @' in line:traps.append(line)
 cmd=['/home/kiman/riscv-tools/install/bin/spike','-l','--log-commits','--isa=rv64gc','--pc=0x80000000',str(elf)]
 start=time.monotonic()
 with (out/f'spike_round{i}.log').open('x') as log:
  try: proc=subprocess.run(cmd,stdout=log,stderr=subprocess.STDOUT,timeout=30);rc=proc.returncode;status='COMPLETED' if rc==0 else 'FAILED'
  except subprocess.TimeoutExpired:rc=None;status='TIMEOUT'
 row=dict(round=i,dut_result=str(run/'result.json'),isolated_hit=fb['isolated_hit'],candidate_new_count=fb['candidate_new_count'],target=fb['target'],deviations=fb['deviations'],mul_events=events,traps=traps,spike=dict(command=cmd,status=status,returncode=rc,seconds=time.monotonic()-start,elf_sha256=p.sha(elf),spike_sha256=p.sha(cmd[0]),log_sha256=p.sha(out/f'spike_round{i}.log'),architectural_equivalence='NOT_CHECKED'),provenance=dict(fb['provenance'],**{str(trace):p.sha(trace)}))
 rows.append(row);print(json.dumps({k:row[k] for k in ('round','target','deviations','mul_events','spike')}))
p.write_new(out/'evidence.json',dict(rounds=rows,union_candidate_count=len(union),union_candidate_bins=sorted(union),official_cumulative='506/2275',coverage_merge='NOT_RUN',architectural_equivalence='NOT_CHECKED'))
print(out)
