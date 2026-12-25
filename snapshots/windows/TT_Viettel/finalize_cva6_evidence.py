import json,hashlib
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');o=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8'
import sys;sys.path.insert(0,str(R/'tools'))
import cva6_coverage_plan_v114 as p
import cva6_feedback_plan_v115 as f
import cva6_pending_coverage_v116 as l
report=p.old.load_report(p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json');rows=[]
for i in (1,2):
 d=R/f'experiments/cva6_closure/orchestrator_v116/campaign_1aab56780ef8_{i}';r=json.loads((d/'result.json').read_text());fb=f.verified_feedback(Path(r['dut_result']).parent,p.DEFAULT_CVA6,report);rows.append(fb);(o/f'reverified_feedback_round{i}.json').write_text(json.dumps(fb,indent=2))
bins=[set(x['candidate_new_bins']) for x in rows];print('union',len(bins[0]|bins[1]),'overlap',len(bins[0]&bins[1]))
sources=['core/decoder.sv','core/csr_regfile.sv','core/include/ariane_pkg.sv','src/cov/exception_cov.sv','src/cov/m_ext_cov.sv','src/cov/cva6_cov_pkg.sv'];data={str(p.DEFAULT_CVA6/s):p.sha(p.DEFAULT_CVA6/s) for s in sources};data[str(p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat')]=p.sha(p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat');(o/'review_source_hashes.json').write_text(json.dumps(data,indent=2))
print('baseline sha',data[str(p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat')])
