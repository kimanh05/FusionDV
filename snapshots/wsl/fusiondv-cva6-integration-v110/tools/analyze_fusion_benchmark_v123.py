#!/usr/bin/env python3
"""Read-only native revalidation and detailed cost tables for benchmark roots."""
import argparse,csv,json,sys
from pathlib import Path
import cva6_benchmark_v121 as b
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--root',required=True,type=Path);a=ap.parse_args();root=a.root.resolve();data=json.loads((root/'results.json').read_text());rows=data['rows'];manifest=json.loads((root/'manifest.json').read_text());out=root/'analysis';out.mkdir(exist_ok=True)
 report=b.p.old.load_report(b.p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json');stats={};records=[]
 for row in rows:
  key=f'{row["arm"]}:{row["trial"]}';s=stats.setdefault(key,dict(attempts=0,generated=0,valid=0,dut_completed=0,new_hit_tests=0,new_bins=set(),llm_seconds=0,prompt_tokens=0,output_tokens=0,by_strategy={}))
  s['attempts']+=1
  for k in ('generated','valid','dut_completed'):s[k]+=row[k]
  s['new_hit_tests']+=row['new_hit_test'];s['llm_seconds']+=row.get('llm_seconds',0);s['wall_seconds']=row['elapsed_seconds']
  if row['dut_completed']:
   fb=b.feedback.verified_feedback(Path(row['dut_result']).parent,b.p.DEFAULT_CVA6,report)
   if fb['candidate_new_bins']!=row['new_bins']:raise ValueError('native checkpoint discrepancy')
   s['new_bins'].update(fb['candidate_new_bins'])
  test=root/f'{row["arm"]}_trial{row["trial"]}'/f'test{row["attempt"]-1:05d}';metrics=json.loads((test/'qwen_metrics.json').read_text()) if (test/'qwen_metrics.json').exists() else {}
  s['prompt_tokens']+=metrics.get('prompt_eval_count') or 0;s['output_tokens']+=metrics.get('eval_count') or 0
  strategy=row.get('action') or 'NO_VALID_ACTION';st=s['by_strategy'].setdefault(strategy,dict(attempts=0,completed=0,unique_new=0,wall_seconds=0));st['attempts']+=1;st['completed']+=row['dut_completed'];st['unique_new']+=row['unique_new'];st['wall_seconds']+=row.get('round_seconds',0)
  records.append(dict(arm=row['arm'],trial=row['trial'],attempt=row['attempt'],action=strategy,prompt_tokens=metrics.get('prompt_eval_count'),output_tokens=metrics.get('eval_count'),llm_seconds=row.get('llm_seconds'),generation_seconds=row.get('generation_seconds'),dut_seconds=row.get('dut_seconds'),round_seconds=row.get('round_seconds'),native_sha256=row.get('native_sha256'),error=row.get('error')))
 for s in stats.values():
  s['new_bins']=sorted(s['new_bins']);s['unique_new']=len(s['new_bins']);s['candidate_hit']=506+s['unique_new'];s['candidate_pct']=100*s['candidate_hit']/2275;s['money_cost']='NOT_MEASURED_LOCAL';s['energy_cost']='NOT_MEASURED';s['data_seed_reproducibility']='NO_SEED_INTERFACE_ARCHIVED_ELF_REPLAY_ONLY'
 b.save(out/'verified_statistics.json',dict(status='PRELIMINARY_SNAPSHOT',baseline_sha256=manifest['baseline_sha256'],by_arm_trial=stats,bootstrap_wall_time='NOT_INCLUDED_IN_PER_ARM_TIMERS',candidate_only=True))
 if records:
  with (out/'costs.csv').open('w',newline='') as f:
   w=csv.DictWriter(f,fieldnames=list(records[0]));w.writeheader();w.writerows(records)
 print(json.dumps({k:{kk:v[kk] for kk in ('attempts','dut_completed','candidate_hit','unique_new','wall_seconds','prompt_tokens','output_tokens')} for k,v in stats.items()},indent=2))
if __name__=='__main__':main()
