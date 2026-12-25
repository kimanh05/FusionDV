"""STATE contract regression, including real bounded solver/ELF and tampering."""
import copy,json,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
from types import SimpleNamespace
import cva6_state_proxy_v120 as s
import cva6_generators_v116 as g
import cva6_qwen_compact_v116 as q
import cva6_orchestrator_v116 as o

def plan():
 return dict(candidates=[s.candidate(None)],state_binding=dict(profile=s.ID,target=s.TARGET,profile_sha256=s.PROFILE_SHA,scope=s.SCOPE),requested_goal='STATE',resume_binding={'round':'round1state'},decision=dict(action_id=s.ACTION,reason='Bounded proxy experiment.',first_check='Generate one NEW ELF using a fresh bounded proxy formal witness.'))

class StateContract(unittest.TestCase):
 def test_only_pinned_proxy_enabled(self):
  _,cfg=s.preflight();self.assertFalse(cfg['full_core_bmc'])
  self.assertEqual(cfg['targets'],[s.TARGET]);self.assertFalse(s.candidate(None)['execution_ready'])
 def test_goals_profiles_targets_fail_closed(self):
  for key,val in [('requested_goal','DATA'),('state_binding',{}),('decision',{'action_id':g.DATA}),('candidates',[dict(s.candidate(None),target='fake')]),('candidates',[dict(s.candidate(None),profile='FULL_CORE_BMC')])]:
   with self.subTest(key=key),self.assertRaises(ValueError):s.validate_plan(dict(plan(),**{key:val}))
 def test_profile_drift(self):
  with patch.object(s,'PROFILE_SHA','0'*64),self.assertRaisesRegex(ValueError,'pin mismatch'):s.preflight()
 def test_three_choices_auto_and_goal_filter(self):
  choices=[dict(id=g.DATA,profile=g.PROFILES[g.DATA],example_bin_ids=['m']),g.candidate(SimpleNamespace(bins=[])),s.candidate(None)]
  p=dict(candidates=choices,coverage={},relevant_matrix_rows=[],executable_generator_actions=list(g.PROFILES))
  self.assertEqual(len(q.retrieval(SimpleNamespace(model_id='m'),p,{},[])['candidates']),3)
  p['requested_goal']='STATE'
  self.assertEqual([x['id'] for x in q.retrieval(SimpleNamespace(model_id='m'),p,{},[])['candidates']],[g.STATE])
  p['executable_generator_actions']=[g.DATA,g.SEQUENCE]
  with self.assertRaises(ValueError):q.retrieval(SimpleNamespace(model_id='m'),p,{},[])
 def test_goal_action_mismatch(self):
  with patch.object(o.runner,'checked_plan',return_value=dict(id=g.SEQUENCE,profile=g.PROFILES[g.SEQUENCE])),self.assertRaisesRegex(ValueError,'goal/action'):o.feasible(plan())
 def test_old_manual_evidence_is_not_manifest(self):
  old=s.ROOT/'experiments/cva6_closure/state_jalr_v119/20261025T165441Z-84fbc196'
  with self.assertRaises((ValueError,KeyError)):s.validate_manifest(old,plan())
 def test_dry_run_no_formal_or_compile(self):
  with tempfile.TemporaryDirectory() as d:
   root=Path(d);pp=root/'plan.json';pp.write_text(json.dumps(plan()));out=root/'gen';out.mkdir()
   with patch.object(s,'run') as run:
    r=s.generate(out,pp,'round1state',30,False)
    run.assert_not_called();self.assertEqual(r['status'],'DRY_RUN_VALIDATED');self.assertFalse((out/'generated').exists())
 def test_wrong_rvfi_inputs_link_target(self):
  trace='3 0x80000008 (0x10128293) x 5 0x80000101\n3 0x8000000c (0x100280e7) x 1 0x80000010\n3 0x80000200 (0x00000317) x 6 0x80000200\n'
  for t,a,i in [(trace,0x80000103,256),(trace.replace('x 1 0x80000010','x 1 0x80000014'),0x80000101,256),(trace.replace('3 0x80000200','3 0x80000204'),0x80000101,256)]:
   with self.assertRaises(ValueError):s.check_trace(t,a,i)

class RealBoundedGenerator(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.tmp=tempfile.TemporaryDirectory(prefix='cva6-v120-test-');cls.root=Path(cls.tmp.name)
  cls.pp=cls.root/'plan.json';cls.pp.write_text(json.dumps(plan()));cls.out=cls.root/'generator';cls.out.mkdir()
  s.generate(cls.out,cls.pp,'round1state',90,True)
 @classmethod
 def tearDownClass(cls):cls.tmp.cleanup()
 def test_fresh_formal_and_real_elf(self):
  self.assertEqual(s.validate_manifest(self.out,plan())['tohost'],0x80001000)
  tc=json.loads((self.out/'generated/testcase.json').read_text());self.assertEqual(tc['raw_target'],0x80000201)
 def mutate(self,name,mutate,recompute=False):
  f=self.out/name;old=f.read_bytes();manifest=self.out/'result.json';saved=manifest.read_bytes()
  try:
   f.write_bytes(mutate(old))
   if recompute:
    r=json.loads(saved);r['artifacts'][str(f)]=s.p.sha(f);manifest.write_text(json.dumps(r))
   with self.assertRaises((ValueError,KeyError)):s.validate_manifest(self.out,plan())
  finally:f.write_bytes(old);manifest.write_bytes(saved)
 def test_hash_tampering(self):
  for name in ['witness.vcd','model.smt2','generated/program.elf','generated/program.S','cover.log']:
   with self.subTest(name=name):self.mutate(name,lambda b:b+b'\ntamper')
 def test_semantic_tampering_even_rehashed(self):
  self.mutate('model.smt2',lambda b:b.replace(b'(and ',b'(or ',1),True)
  self.mutate('generated/program.S',lambda b:b.replace(b'jalr ra,',b'jalr zero,'),True)
  self.mutate('generated/program.elf',lambda b:b+b'tamper',True)
  self.mutate('harness.sv',lambda b:b.replace(b'cover(',b'assert('),True)
  self.mutate('cover.log',lambda b:b.replace(b'Status: PASSED',b'Status: FAILED'),True)
  self.mutate('witness.vcd',lambda b:b'$enddefinitions $end\n',True)
 def test_missing_required_artifact(self):
  f=self.out/'witness.yw';old=f.read_bytes()
  try:
   f.unlink()
   with self.assertRaises((ValueError,OSError)):s.validate_manifest(self.out,plan())
  finally:f.write_bytes(old)
 def test_wrong_round_rejected(self):
  p=plan();p['resume_binding']['round']='round1other'
  with self.assertRaises(ValueError):s.validate_manifest(self.out,p)

if __name__=='__main__':unittest.main()
