"""Read-only audit and copied-evidence negative tests for an integrated STATE DUT run."""
import argparse,copy,json,shutil,tempfile
from pathlib import Path
import cva6_state_proxy_v120 as s
import cva6_feedback_plan_v115 as f
import cva6_orchestrator_v116 as o
import cva6_pending_coverage_v116 as l

def main():
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--dut',required=True,type=Path);ap.add_argument('--out',required=True,type=Path);args=ap.parse_args()
 report=s.p.old.load_report(s.C/'logs/round1g/bridge/round1g_coverage.json')
 original=f.verified_feedback(args.dut.resolve(),s.C,report)
 if original['selected']!=s.ACTION: raise ValueError('expected integrated STATE evidence')
 results=[]
 def negative(name,change):
  with tempfile.TemporaryDirectory(prefix='cva6-state-negative-') as td:
   dst=Path(td)/'dut';shutil.copytree(args.dut,dst)
   record=json.loads((dst/'result.json').read_text());change(dst,record)
   (dst/'result.json').write_text(json.dumps(record))
   try:f.verified_feedback(dst,s.C,report)
   except (ValueError,KeyError,OSError) as exc:results.append(dict(case=name,status='REJECTED',reason=str(exc)))
   else:raise ValueError('negative case accepted: '+name)
 negative('STATE disguised as DATA',lambda d,r:r.update(generator_action='EXPLORE_M_GENERATOR'))
 negative('missing RVFI hash',lambda d,r:r.pop('state_trace_sha256'))
 negative('missing RVFI file',lambda d,r:(d/'trace_rvfi_hart_00.dasm').unlink())
 negative('altered saved state target',lambda d,r:r['state_validation'].update(target='fake.target'))
 negative('failed DUT status',lambda d,r:r.update(status='DUT_ERROR'))
 negative('missing completion marker',lambda d,r:(d/'dut.log').write_text('forged success'))
 def wrong_trace(d,r):
  q=d/'trace_rvfi_hart_00.dasm';q.write_text('3 0x8000000c (0x100280e7) x 1 0x80000014\n');r['state_trace_sha256']=s.p.sha(q)
 negative('forged RVFI with refreshed hash',wrong_trace)
 def no_target(d,r):
  shutil.copy2(s.C/'logs/round1g/coverage_round1g_merged.dat',d/'coverage_isolated.dat')
  r['coverage_sha256']=s.p.sha(d/'coverage_isolated.dat')
  r['coverage_comparison']=o.worker.compare(o.bridge_at(s.C),s.C/'logs/round1g/coverage_round1g_merged.dat',d/'coverage_isolated.dat')
 negative('native target MISS with refreshed hashes and counts',no_target)
 before=l.snapshot(s.C,report);again=l.snapshot(s.C,report)
 if before!=again:raise ValueError('ledger scan is not stable')
 bins=original['candidate_new_bins']
 if l.union([dict(candidate_new_bins=bins),dict(candidate_new_bins=bins)])!=sorted(bins):raise ValueError('duplicate count inflation')
 result=dict(status='AUDIT_PASS',dut=str(args.dut.resolve()),state=original['state_evidence'],negative_cases=results,
  duplicate_reverification='STABLE_EXACT_BIN_UNION',active_runs=len(before['entries']),pending_unique=before['distinct_candidate_count'],
  cumulative_candidate_hit=506+before['distinct_candidate_count'],official_baseline_sha256=s.p.sha(s.C/'logs/round1g/coverage_round1g_merged.dat'),coverage_merge='NOT_RUN',hit_verification='NOT_VERIFIED')
 s.p.write_new(args.out,result);print(json.dumps(result,indent=2))
if __name__=='__main__':main()
