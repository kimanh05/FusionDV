import json
from pathlib import Path
r=Path('/home/kiman/fusiondv-cva6-integration-v110')
for i in (1,2):
 d=r/f'experiments/cva6_closure/orchestrator_v116/campaign_1aab56780ef8_{i}'
 x=json.loads((d/'result.json').read_text()); dut=Path(x['dut_result']); v=json.loads(dut.read_text())
 print('ROUND',i,'deviation',v['deviation_lines'])
 for n in ('trace_hart_0.dasm','trace_rvfi_hart_00.dasm'):
  p=dut.parent/n; lines=p.read_text().splitlines(); print(n,'lines',len(lines),'head',lines[:4]);print('ebreak',[s for s in lines if 'ebreak' in s.lower() or '80000476' in s or '7fffffffffffffff' in s][:30])
 for p in (d/'generator').rglob('*'):
  if p.is_file() and ('spike' in p.name or 'validation' in p.name): print(p,p.read_text()[:2200])
 p=d/'generator/generated/testcase.json';v=json.loads(p.read_text());print('TESTCASE KEYS',v.keys())
 print('TESTCASE',str(v)[:1300])
 q=json.loads((d/'plan_0_request.json').read_text()); ctx=json.loads(q['messages'][1]['content']);print('PROMPT keys',ctx.keys());print('FB',ctx['latest_verified_feedback'])
