"""Unit tests do not call Ollama, WSL, DRVFuzz or native BMCFuzz."""
import json
from pathlib import Path
import sys
import subprocess
import unittest
from unittest.mock import patch
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from src.core import fusiondv_agent_v110 as ag
from src.backends.state import bmcfuzz_adapter_v110 as bmc

class TestThreeStrategy(unittest.TestCase):
    def test_six_goals(self):
        self.assertEqual(len(ag.GOALS),6)
        self.assertEqual(ag.expected_strategy('DIV_OVERFLOW'),'DATA')
        self.assertEqual(ag.expected_strategy('LW_ADD_ADJACENT_RAW'),'SEQUENCE')
        self.assertEqual(ag.expected_strategy('RTL_TOGGLE_COVERAGE'),'STATE')

    def test_registry_all(self):
        for goal in ag.GOALS:
            p=ag.choose(goal,'registry')
            self.assertTrue(p['capability_match'])

    def test_wrong_state_route_is_rejected(self):
        p=ag.validate_plan({'strategy':'STATE','probability':1,'profile':'hazard'},'DIV_OVERFLOW')
        self.assertFalse(p['capability_match'])

    def test_invalid_probability(self):
        with self.assertRaises(ValueError):
            ag.validate_plan({'strategy':'STATE','probability':1.1,'profile':'hazard'},'RTL_TOGGLE_COVERAGE')

    def test_invalid_cpu(self):
        with self.assertRaises(ValueError):bmc.validate(bmc.BMCConfig(cpu='cva6'))

    def test_native_never_executes_without_optin(self):
        with patch.object(bmc,'_wsl',side_effect=AssertionError('Should not call WSL')):
            out=bmc.run_native(bmc.BMCConfig(),allow_native=False,log_dir=ROOT/'tests'/'tmp_should_not_exist')
            self.assertEqual(out['status'],'NOT_RUN')
            self.assertFalse(out['backend_executed'])

    def test_noop_required(self):
        out=bmc.probe(bmc.BMCConfig(noop_home=''))
        self.assertEqual(out['status'],'NOT_CONFIGURED')
        self.assertIn('--noop-home',out['missing'])

    def test_probe_missing_files(self):
        fake=subprocess.CompletedProcess(args=[],returncode=8,stdout='MISSING:BMCFuzz.py\n',stderr='')
        result=bmc.probe(bmc.BMCConfig(noop_home='/tmp/NOOP'),invoke=lambda *args:fake)
        self.assertFalse(result['ready'])
        self.assertIn('BMCFuzz.py',result['missing'])

    def test_real_exit0_not_hit(self):
        import tempfile
        cfg=bmc.BMCConfig(noop_home='/tmp/NOOP',timeout_seconds=60)
        fake=subprocess.CompletedProcess(args=[],returncode=0,stdout='done',stderr='')
        with tempfile.TemporaryDirectory() as d:
            out=bmc.run_native(cfg,allow_native=True,log_dir=Path(d),
                               invoke=lambda *args:fake,perform_probe=False)
            self.assertEqual(out['status'],'COMPLETED_UNVERIFIED')
            self.assertNotEqual(out['status'],'HIT')
            self.assertFalse(out['dut_functional_coverage_measured'])
            self.assertTrue((Path(d)/'bmcfuzz.stdout.log').is_file())

    def test_timeout_not_hit(self):
        import tempfile
        cfg=bmc.BMCConfig(noop_home='/tmp/NOOP',timeout_seconds=60)
        fake=subprocess.CompletedProcess(args=[],returncode=124,stdout='',stderr='')
        with tempfile.TemporaryDirectory() as d:
            out=bmc.run_native(cfg,allow_native=True,log_dir=Path(d),
                               invoke=lambda *args:fake,perform_probe=False)
            self.assertEqual(out['status'],'TIMEOUT')

    def test_mock_llm_choice_state(self):
        from io import BytesIO
        class FakeResponse:
            def __enter__(self):return self
            def __exit__(self,*args):return False
            def read(self):return json.dumps({'message':{'content':json.dumps({'strategy':'STATE','probability':1.0,'profile':'hazard','reason':'RTL'})}}).encode()
        with patch.object(ag,'urlopen',return_value=FakeResponse()):
            p=ag.choose('RTL_TOGGLE_COVERAGE','llm')
        self.assertTrue(p['capability_match'])

    def test_plan_does_not_execute_bmc(self):
        with patch.object(bmc,'_wsl',side_effect=AssertionError('should not run')):
            self.assertEqual(ag.main(['--goal','RTL_TOGGLE_COVERAGE','--policy','registry','--plan-only']),0)

if __name__=='__main__':unittest.main()
