from pathlib import Path
import json,shutil,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110');b=R/'backups/candidate_state_20261025T131949Z';p=R/'tools/cva6_dut_adapter_v116.py';shutil.copy2(p,b/p.name);m=json.loads((b/'manifest.json').read_text());m[str(p.relative_to(R))]=hashlib.sha256(p.read_bytes()).hexdigest();(b/'manifest.json').write_text(json.dumps(m,indent=2))
s=p.read_text().replace('feedback_sha256=orchestrator.compact.digest(orchestrator.latest_feedback(cva6,report)))',"feedback_sha256=orchestrator.compact.digest(orchestrator.latest_feedback(cva6,report)),requested_goal=selected.get('requested_goal','AUTO'))");p.write_text(s)
p=R/'tools/cva6_orchestrator_v116.py';s=p.read_text();pos=s.index('\ndef choose(');s=s[:pos]+'''
def evidence_claims(raw, plan):
    text = raw['reason'].lower()
    if len(plan.get('executable_generator_actions', [])) > 1 and re.search(r'only executable (?:backend|generator)', text):
        raise ValueError('False capability premise: both DATA and SEQUENCE are executable; follow supplied status')
    if re.search(r'(?:proven|verified) capability for (?:exact )?operand targeting', text):
        raise ValueError('Exact operand targeting is UNPROVEN; candidate hit does not verify generator targeting')

''' +s[pos:]
s=s.replace("            plan['decision'] = p.validate_choice(raw, plan['candidates'])", "            evidence_claims(raw, plan)\n            plan['decision'] = p.validate_choice(raw, plan['candidates'])")
s=s.replace("    if plan.get('resume_binding') != binding:", "    if 'requested_goal' in binding and (binding['requested_goal'] not in ('AUTO','DATA','SEQUENCE') or plan.get('requested_goal') != binding['requested_goal']):\n        raise ValueError('Requested goal binding mismatch')\n    if plan.get('resume_binding') != binding:")
p.write_text(s)
p=R/'tools/test_cva6_candidate_state.py';s=p.read_text();idx=s.index("if __name__")
s=s[:idx]+'''    def test_reject_false_backend_and_targeting_premises(self):
        import cva6_orchestrator_v116 as o
        plan=dict(executable_generator_actions=['DATA','SEQUENCE'])
        for reason in ['M is the only executable backend', 'M has proven capability for operand targeting']:
            with self.assertRaises(ValueError):o.evidence_claims(dict(reason=reason),plan)
        o.evidence_claims(dict(reason='Exact targeting remains UNPROVEN; both generators can execute.'),plan)
    def test_goal_is_bound_at_resume(self):
        import cva6_orchestrator_v116 as o
        import tempfile,json
        from pathlib import Path
        from unittest.mock import patch
        with tempfile.TemporaryDirectory() as d,patch.object(o,'feasible'):
            p=Path(d)/'plan.json';p.write_text(json.dumps(dict(requested_goal='DATA')))
            with self.assertRaisesRegex(ValueError,'goal binding'):o.resume(p,dict(requested_goal='SEQUENCE'),None)
''' +s[idx:];p.write_text(s)
