import json,sys,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
import cva6_generators_v116 as g
import cva6_cascade_backend_v117 as c
import cva6_coverage_plan_v114 as p

class CascadeTests(unittest.TestCase):
    def test_no_pyflow_default(self):
        self.assertEqual(g.SEQUENCE,'EXPLORE_SEQUENCE_CASCADE')
        self.assertEqual(g.PROFILES[g.DATA],'DRVFUZZ_CVA6_RV64_PROVEN')
    def test_negated_history_is_not_diagnostic(self):
        import cva6_orchestrator_v116 as o
        chosen=dict(id=g.DATA,profile=g.PROFILES[g.DATA])
        plan=dict(decision=dict(first_check='Generate one NEW ELF using DRVFuzz, ensuring no prior execution or inspection has been performed.'))
        with patch.object(o.runner,'checked_plan',return_value=chosen):
            self.assertEqual(o.feasible(plan),chosen)
            plan['decision']['first_check']='Generate one NEW ELF, ensuring no repeat of prior diagnostic or inspection steps.'
            self.assertEqual(o.feasible(plan),chosen)
            plan['decision']['first_check']='Inspect opcode presence before generation'
            with self.assertRaises(ValueError): o.feasible(plan)
    def test_invalid_seeds(self):
        for seed in (0,-1,True,2147483648):
            with self.assertRaises(ValueError): c.command({},Path('/tmp'),seed)
    def test_pin_drift(self):
        with tempfile.TemporaryDirectory() as d:
            f=Path(d)/'source';f.write_text('before')
            value=dict(id='CASCADE_CVA6_HANDOFF_V117',pins={str(f):p.sha(f)})
            c.preflight(value);f.write_text('after')
            with self.assertRaises(ValueError): c.preflight(value)
    def test_real_spike_evidence_and_tamper(self):
        sources=list((ROOT/'experiments/cva6_closure').glob('cascade_smoke_*/spike_validation.json'))
        self.assertTrue(sources)
        source=max(sources,key=lambda x:x.stat().st_mtime).parent
        c.verify_spike(source)
        import shutil
        with tempfile.TemporaryDirectory() as d:
            out=Path(d)
            shutil.copytree(source/'generated',out/'generated')
            for name in ('spike.log','spike_validation.json'): shutil.copy2(source/name,out/name)
            (out/'generated/program.elf').write_bytes(b'tampered')
            with self.assertRaises(ValueError): c.verify_spike(out)
if __name__=='__main__': unittest.main()
