import json,sys,shutil
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path.insert(0,str(R/'tools'))
import cva6_coverage_plan_v114 as p
import cva6_generators_v116 as g
import cva6_feedback_plan_v115 as f
import cva6_orchestrator_v116 as orch
D=R/'experiments/cva6_closure/orchestrator_v116/sequence_goal_audit_final_20261025';A=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8';s=json.loads((D/'result.json').read_text());plan=json.loads((D/'plan.json').read_text());assert s['status']=='ROUND_COMPLETED' and s['coverage_merge']=='NOT_RUN';g.validate_manifest(D/'generator',plan)
report=p.old.load_report(p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json');baseline=orch.baseline_check(p.DEFAULT_CVA6,report);assert p.sha(baseline)=='7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba'
fb=f.verified_feedback(Path(s['dut_result']).parent,p.DEFAULT_CVA6,report);assert fb==json.loads((D/'feedback.json').read_text());assert fb['isolated_hit']==242 and fb['candidate_new_count']==52
p.write_new(A/'final_integrity.json',dict(status='PASS',baseline_sha256=p.sha(baseline),official_cumulative='506/2275',sequence_result=str(D/'result.json'),generator_manifest='REVALIDATED',feedback='REVALIDATED',coverage_merge='NOT_RUN',architectural_equivalence='NOT_CHECKED',tests_passed=77))
local=Path('/mnt/c/Users/kiman/OneDrive/Tài liệu/ChatGPT/TT Viettel');shutil.copy2(local/'Bao_cao_CVA6_campaign_1aab56780ef8.md',A/'REPORT.md');dest=local/'CVA6_audit_campaign_1aab56780ef8';dest.mkdir(exist_ok=False)
for name in ['evidence.json','limited_trace_comparison.json','fsqrt_rational_check.json','bmc_readiness.json','tests.log','changes.patch','changed_file_hashes.json','review_source_hashes.json','final_integrity.json','reverified_feedback_round1.json','reverified_feedback_round2.json']:
 shutil.copy2(A/name,dest/name)
for name in ['result.json','plan_response_1.json','feedback.json','plan_rejection_0.json']:
 shutil.copy2(D/name,dest/('sequence_'+name))
print(json.dumps(dict(final_integrity='PASS',report=str(A/'REPORT.md'),local_artifacts=str(dest))))
