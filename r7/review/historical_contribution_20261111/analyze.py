import json,sys,zipfile,hashlib,csv,collections
from pathlib import Path
ROOT=Path.cwd();OUT=ROOT/'r7/review/historical_contribution_20261111';HOST=Path('/home/kiman/fusiondv-cva6-integration-v110/reports')
sys.path.insert(0,str(ROOT/'fusiondv-cva6-integration-v110/tools'))
import cva6_campaign_wt as wt
import fusiondv_checkpoints as cp
_,scope,ro,rv=cp.r7(); prov=json.load(open(ROOT/'r7/provenance/credit_provenance.json'))
inputs={}
def sets(data):return {b for b,row in wt.native(data).items() if row[1]>0}&scope
def read(p):
 p=Path(p);d=p.read_bytes();inputs[str(p)]=hashlib.sha256(d).hexdigest();return d
timeline=[];prev_o=set();prev_v=set();first_o={};first_v={}
def add(name,o,v,path,method):
 global prev_o,prev_v
 no=o-prev_o;nv=v-prev_v
 for b in no:first_o.setdefault(b,name)
 for b in nv:first_v.setdefault(b,name)
 timeline.append(dict(stage=name,method=method,observed_before=len(prev_o),new_observed=len(no),new_validated=len(nv),observed_after=len(o),validated_after=len(v),lost_observed=sorted(prev_o-o),lost_validated=sorted(prev_v-v),new_observed_ids=sorted(no),new_validated_ids=sorted(nv),evidence=path))
 prev_o=o;prev_v=v
zpath=ROOT/'evidence/C70_traditional_20261105.zip'
with zipfile.ZipFile(zpath) as z:
 for stage,of,vf in [('C70_archive_E0','scope/E0_scoped_observed.dat','scope/E0_scoped_validated.dat'),('C70_cumulative','scope/cumulative_scoped_observed.dat','scope/cumulative_scoped_validated.dat')]:
  add(stage,sets(z.read(of)),sets(z.read(vf)),str(zpath)+'!'+of,'arch/riscv-dv + post-E0 directed/retry corpus (archive accounting, not current R7 oracle)')
 for e in prov['_meta']['chain'][1:]:
  stage=e['layer'];report=e.get('report')
  if not report:
   q=HOST/'reaudit_directed_final_20261105T085152Z/adjudicated/validated.dat'
   v=sets(read(q)) if q.exists() else prev_v
   add(stage,prev_o,v,str(q),'manual adjudication; validation-only');continue
  q=HOST/report
  op=next((q/n for n in ('observed.dat','observed_merged.dat') if (q/n).exists()),None)
  vp=next((q/n for n in ('validated.dat','validated_merged.dat') if (q/n).exists()),None)
  if vp is None:continue
  add(stage,sets(read(op)) if op else prev_o,sets(read(vp)),str(q),'directed/FP/IRQ/HPM/re-audit; no recorded main-orchestrator selection in this layer')
add('Frozen_Stage_F',sets(read(ROOT/'evidence/wt_stage_f/observed.dat')),sets(read(ROOT/'evidence/wt_stage_f/validated.dat')),'evidence/wt_stage_f','frozen native chain')
for stage,summarypath in [('R2','evidence/r2/auto-r2/summary.json'),('R3','evidence/r3/auto-final/summary.json'),('R6','evidence/r6/r6-deterministic/summary.json')]:
 s=json.loads(read(ROOT/summarypath));v=prev_v|{b for x in prov['_meta']['r_chain'] if x['stage']==stage for b in x['delta']}&scope
 add(stage,prev_o,v,summarypath,'FusionDV campaign '+ ('directed FP reference, not DRVFuzz/Cascade/BMC' if stage=='R6' else 'windows-ollama backend orchestration'))
add('R7',ro,rv,'r7/audit_result/credit_ledger.json','revalidation, pending withheld, one promotion; not generation')
(OUT/'timeline.json').write_text(json.dumps(timeline,indent=2))
with (OUT/'timeline.tsv').open('w') as f:
 fields=[k for k in timeline[0] if not k.endswith('_ids') and not k.startswith('lost_')];w=csv.DictWriter(f,fieldnames=fields,delimiter='\t');w.writeheader();w.writerows({k:r[k] for k in fields} for r in timeline)
with (OUT/'first_seen_checkpoint.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['bin_id','first_observed_checkpoint','first_validated_checkpoint','in_r7_observed','in_r7_validated'])
 for b in sorted(scope):w.writerow([b,first_o.get(b,'UNKNOWN'),first_v.get(b,'UNKNOWN'),b in ro,b in rv])
(OUT/'input_hashes.json').write_text(json.dumps(inputs,indent=2))
print([(r['stage'],r['observed_before'],r['new_observed'],r['new_validated'],r['observed_after'],r['validated_after']) for r in timeline])
print('stageF==R7',sets((ROOT/'evidence/wt_stage_f/observed.dat').read_bytes())==ro)
