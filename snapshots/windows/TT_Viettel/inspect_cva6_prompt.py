import json
from pathlib import Path
r=Path('/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/orchestrator_v116/sequence_goal_audit_retry_20261025');q=json.loads((r/'plan_0_request.json').read_text());c=json.loads(q['messages'][1]['content']);print('PROMPT BYTES',sum(len(x['content'].encode()) for x in q['messages']));print('GOAL',c['requested_goal']);print('PENDING',c['pending_coverage']);print('FB',c['latest_verified_feedback']);print('process pending')
