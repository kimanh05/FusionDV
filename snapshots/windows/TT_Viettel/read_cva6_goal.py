import json
from pathlib import Path
r=Path('/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/orchestrator_v116/sequence_goal_audit_retry_20261025')
for name in ['plan_response_0.json','plan_0_metrics.json','dut_worker.log','generator/result.json','generator/spike_validation.json']:
 p=r/name; print(name,p.read_text()[:4500] if p.exists() else 'MISSING')
