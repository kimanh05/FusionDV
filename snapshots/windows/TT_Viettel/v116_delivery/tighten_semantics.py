from pathlib import Path
import json,time
root=Path('/home/kiman/fusiondv-cva6-integration-v110')
f=root/'tools/cva6_orchestrator_v116.py'
s=f.read_text().replace("r'generat|round|testcase|elf'","r'\\b(?:generate|generating|generation|testcase|elf)\\b'")
s=s.replace("    context_data = compact.retrieval(report, plan, feedback, [])","    context_data = compact.retrieval(report, plan, feedback, [])\n    context_data['requested_round'] = (binding or {}).get('round','NEXT_PLAN_ONLY_NOT_BOUND')\n    context_data['first_check_requirement'] = 'A concrete sentence requesting generation of one NEW ELF/testcase for requested_round. Never return a previous round name or a diagnostic/inspection step.'")
s=s.replace("    created = datetime.fromisoformat(plan['created_at_utc'])","    mentioned = re.findall(r'\\bround[0-9]+[a-z][a-z0-9_-]*\\b',plan['decision']['first_check'].lower())\n    if any(x != binding['round'] for x in mentioned): raise ValueError('Stale first_check refers to another round')\n    created = datetime.fromisoformat(plan['created_at_utc'])")
f.write_text(s)
f=root/'tools/test_cva6_compact_v116.py'
s=f.read_text().replace("planner='WINDOWS_OLLAMA_QWEN')","planner='WINDOWS_OLLAMA_QWEN',decision={'first_check':'Generate one new ELF for round1i.'})")
s=s.replace("('model_id','wrong')","('decision',{'first_check':'Generate one ELF for round1h.'}),('model_id','wrong')")
pos=s.index('    def bridge(')
s=s[:pos]+'''    def test_bare_historical_round_is_not_a_generation_request(self):
        with patch.object(o.runner,'checked_plan',return_value=dict(id='EXPLORE_M_GENERATOR',profile='DRVFUZZ_CVA6_RV64_PROVEN')):
            with self.assertRaises(ValueError):o.feasible({'decision':{'first_check':'round1h'}})

'''+s[pos:]
f.write_text(s)
out=root/'experiments/cva6_closure/orchestrator_v116/20261024T101933Z-203f217123'
for directory in [out,root/'experiments/cva6_closure/orchestrator_v116/20261024T102103Z-c29c850b51']:
    original=json.loads((directory/'result.json').read_text())
    (directory/'result_before_semantic_review.json').write_text(json.dumps(original,indent=2))
    original.update(status='PLAN_REJECTED_ON_REVIEW',error='Live response first_check=round1h references completed round and requests no new generation. Validator tightened; plan is not reusable.')
    (directory/'result.json').write_text(json.dumps(original,indent=2))
    (directory/'semantic_review.json').write_text(json.dumps(dict(status='REJECTED',first_check='round1h',new_dut='NOT_RUN',merge='NOT_RUN',reason=original['error']),indent=2))
print('Historical live response retained and marked rejected; no new model call.')
