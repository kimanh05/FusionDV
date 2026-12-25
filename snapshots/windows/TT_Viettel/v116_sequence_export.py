from pathlib import Path
import json,hashlib,shutil,difflib
R=Path('/home/kiman/fusiondv-cva6-integration-v110');T=R/'tools';B=sorted((R/'backups').glob('sequence-v116-*'))[-1]
registry=R/'configs/cva6_sequence_pyflow_v116.json'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
module=T/'cva6_generators_v116.py'
s=module.read_text()
assert 'AUDITED_REGISTRY_SHA256' not in s
s=s.replace("DATA='EXPLORE_M_GENERATOR'", "AUDITED_REGISTRY_SHA256="+repr(sha(registry))+"\nDATA='EXPLORE_M_GENERATOR'")
s=s.replace("    else:\n        if value['root']", "    else:\n        if p.sha(REGISTRY)!=AUDITED_REGISTRY_SHA256: raise ValueError('audited PyFlow registry changed; explicit re-audit required')\n        if value['root']")
module.write_text(s)
test=T/'test_cva6_sequence_v116.py';s=test.read_text()
anchor='    def test_sequence_visible_to_qwen(self):'
assert anchor in s
s=s.replace(anchor,r'''    def test_round_seed_freshness_and_audit_seed(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);plan=root/'plan';plan.write_text('{}');seen=[]
            def command(action,directory,seed=None):
                seen.append(seed);return ['fake'],root,{}
            with patch.object(g,'command',side_effect=command),patch.object(g,'profile',return_value=(plan,{})):
                for name in ('one','two'):
                    out=root/name;out.mkdir();g.generate(g.SEQUENCE,out,plan,'round1j',1,False)
                plan.write_text('{"planner":"AUDIT_PREFLIGHT_NOT_AGENT"}')
                out=root/'audit';out.mkdir();g.generate(g.SEQUENCE,out,plan,'round1j',1,False)
            self.assertNotEqual(seen[0],seen[1]);self.assertEqual(seen[2],12571)
            self.assertTrue(all(1<=x<=2147483647 for x in seen))

    def test_sequence_visible_to_qwen(self):''')
test.write_text(s)
print('registry immutable audit pin and fresh seed test added')
