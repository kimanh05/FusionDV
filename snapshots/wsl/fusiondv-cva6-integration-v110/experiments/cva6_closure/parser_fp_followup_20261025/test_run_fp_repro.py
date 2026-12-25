import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
spec=importlib.util.spec_from_file_location('runner',Path(__file__).with_name('run_fp_repro.py'))
m=importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
FIXTURE=Path(__file__).parent/'replay_20261025T141728Z'

class RunnerTests(unittest.TestCase):
 def exercise(self,scenario):
  with tempfile.TemporaryDirectory() as td:
   base=Path(td)
   (base/'replay_pins.json').write_text('{}')
   c=base/'cva6'; c.mkdir()
   def stage(cmd,cwd,log):
    spike=log.name=='spike.log'
    log.write_text((FIXTURE/'spike.log').read_text() if spike else (FIXTURE/'dut.log').read_text())
    rc=0
    if scenario=='spike_failed' and spike: rc=2
    if scenario=='dut_failed' and not spike: rc=-11
    if scenario=='timeout' and not spike: rc=124
    if not spike and scenario!='missing_trace':
     (cwd/'trace_rvfi_hart_00.dasm').write_text((FIXTURE/'dut_sandbox/trace_rvfi_hart_00.dasm').read_text())
    return dict(returncode=rc,failure_reason=m.classify_rc(rc),command=cmd,cwd=str(cwd))
   with patch.object(m,'BASE',base),patch.object(m,'C',c),patch.object(m,'sha',return_value='pin'),patch.object(m.json,'loads',return_value={str(q):'pin' for q in (base/'fp_repro.elf',c/'work-ver-cov/Variane_testharness',Path('/home/kiman/riscv-tools/install/bin/spike'),c/'logs/round1g/coverage_round1g_merged.dat')}),patch.object(m,'run_stage',side_effect=stage),patch.object(m.subprocess,'run',return_value=subprocess.CompletedProcess([],1)):
    code=m.main()
   output=next(base.glob('replay_*Z'))
   result=json.loads((output/'result.json').read_text())
   self.assertEqual(code,0 if scenario=='success' else 1)
   self.assertEqual(result['status'],'FAIL')
   self.assertTrue((output/'spike.log').exists())
   if scenario=='success':
    self.assertEqual(result['commit_counts'],[34,34])
    self.assertEqual(len(result['differences']),2)
    self.assertEqual(result['reproduction_status'],'REPRODUCED')
   else:
    self.assertTrue(result['failure_reason'])
    self.assertEqual(result['reproduction_status'],'FAILED')
 def test_missing_trace(self): self.exercise('missing_trace')
 def test_dut_failed(self): self.exercise('dut_failed')
 def test_timeout(self): self.exercise('timeout')
 def test_spike_failed(self): self.exercise('spike_failed')
 def test_success(self): self.exercise('success')
 def test_launch_failure(self):
  with tempfile.TemporaryDirectory() as td:
   result=m.run_stage(['/nonexistent/fp-simulator'],Path(td),Path(td)/'dut.log')
   self.assertIn('launch error',result['failure_reason'])
 def test_outer_timeout(self):
  with tempfile.TemporaryDirectory() as td:
   result=m.run_stage([sys.executable,'-c','import time; print("started",flush=True); time.sleep(30)'],Path(td),Path(td)/'dut.log',outer_timeout=0.2)
   self.assertEqual(result['failure_reason'],'outer timeout')
   self.assertIn('started',(Path(td)/'dut.log').read_text())
if __name__=='__main__': unittest.main()
