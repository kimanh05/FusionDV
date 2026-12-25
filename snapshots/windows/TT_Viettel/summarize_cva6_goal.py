import json,sys
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');d=R/'experiments/cva6_closure/orchestrator_v116/sequence_goal_audit_final_20261025'
for name in ['feedback.json','generator/result.json','result.json']:
 p=d/name
 if not p.exists():print(name,'PENDING');continue
 x=json.loads(p.read_text());print(name,json.dumps({k:v for k,v in x.items() if k in ['status','isolated_hit','candidate_new_count','candidate_new_bins','target','deviation_review','deviation_ids','seed','stages','next_plan_status','error','action','round']}))
