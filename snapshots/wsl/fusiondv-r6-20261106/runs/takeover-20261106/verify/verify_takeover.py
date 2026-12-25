#!/usr/bin/env python3
"""Independent checks of the takeover campaign. Works only on copies under verify/."""
import json, sys, shutil, subprocess, re, types, os
from pathlib import Path
R=Path.home()/'fusiondv-r6-20261106'; T=R/'fusiondv-cva6-integration-v110/tools'
sys.path[:0]=[str(T),str(R/'evidence/r6')]
import cva6_campaign_wt as w
from r6_replay_identity import load_image_sha256 as lis
C=R/'runs/takeover-20261106/campaign'; V=R/'runs/takeover-20261106/verify'
BIN='cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range'
out={}
# 1. identity of A arms vs R6
ident={}
for arm,ref in (('A_wtevi_det','r6-deterministic'),('A_wtevi_qwen','r6-windows-ollama')):
    for r in (1,2):
        a=C/arm/f'round1wt_{r}'; b=R/'evidence/r6'/ref/f'round1wt_{r}'
        e=lambda p:lis(p/'generator/generated/program.elf') if (p/'generator/generated/program.elf').exists() else lis(next(p.glob('generator/**/*.elf')))
        ident[f'{arm}.r{r}']=dict(load_image_equal=e(a)==e(b),native_equal=w.sha(a/'logs/round1b/coverage_smoke.dat')==w.sha(b/'logs/round1b/coverage_smoke.dat'),
            rvfi_equal=w.sha(a/'trace_rvfi_hart_00.dasm')==w.sha(b/'trace_rvfi_hart_00.dasm'),spike_equal=w.sha(a/'spike.log')==w.sha(b/'spike.log'))
out['identity_vs_r6']=ident
# 2. re-replay candidate ELFs, twice
keys,scope,obs,val=w.checkpoint(False)
args=types.SimpleNamespace(max_cycles=30000,timeout=90)
rep={}
for name,rd in (('det_r2',C/'B_profile_det/round1wt_2'),('qwen_r4',C/'B_profile_qwen/round1wt_4')):
    orig=json.load(open(rd/'feedback.json')); elf0=rd/'generator/generated/program.elf'
    tohost=json.load(open(rd/'replay_inputs.json'))['dut']; tohost=int([x for x in tohost if x.startswith('+tohost_addr=')][0].split('=')[1],16)
    for i in (1,2):
        o=V/'rereplay'/f'{name}_{i}'; shutil.rmtree(o,ignore_errors=True); o.mkdir(parents=True)
        elf=o/'program.elf'; shutil.copyfile(elf0,elf)
        res,hits=w.replay(o,elf,tohost,args,keys,'EXPLORE_M_GENERATOR')
        rep[f'{name}_{i}']=dict(gate=res['gate'],commits=res['commits'],first_tohost=res['first_tohost'],cycles=res['cycles'],bin_hit=BIN in hits,
            native_same_as_campaign=res['native_sha256']==w.sha(rd/'logs/round1b/coverage_smoke.dat'),
            spike_same=w.sha(o/'spike.log')==w.sha(rd/'spike.log'),rvfi_same=w.sha(o/'trace_rvfi_hart_00.dasm')==w.sha(rd/'trace_rvfi_hart_00.dasm'))
out['rereplay']=rep
# 3. resume / tamper / interrupt on copies
F=['--post-r3','--wt-evidence',str(R/'wt_evidence.json'),'--rounds','3','--plateau','0','--timeout','90','--llm-timeout','240','--seconds','900','--max-cycles','30000','--agent-retries','1','--agent-fallback','stop']
def run(arm,prov,extra=F):
    p=subprocess.run(['bash',str(R/'run.sh'),'campaign',*extra,'--provider',prov,'--out',str(arm),'--resume'],capture_output=True,text=True,cwd=R,env={**os.environ,'PYTHONDONTWRITEBYTECODE':'1'})
    return p.returncode,(p.stdout+p.stderr).strip().splitlines()[-1][:160]
res={}
def copy(src,name):
    d=V/'resume'/name; shutil.rmtree(d,ignore_errors=True); d.parent.mkdir(exist_ok=True); shutil.copytree(C/src,d); return d
def nsha(d): return sum(len(json.load(open(f))['evidence_sha256']) for f in d.glob('round1wt_*/feedback.json'))
for src,prov in (('A_wtevi_det','deterministic'),('A_wtevi_qwen','windows-ollama')):
    d=copy(src,'ok_'+src); before=json.load(open(d/'summary.json'))['final']
    rc,last=run(d,prov); s=json.load(open(d/'summary.json'))
    res['clean_'+src]=dict(rc=rc,sha_entries=nsha(d),final_before=before,final_after=s['final'],rounds=len(s['rounds']),new_llm_decisions=0,last=last)
d=copy('A_wtevi_det','tamper'); (d/'round1wt_1/native_bins.json').open('a').write('\n')
res['tamper_byte']=dict(zip(('rc','last'),run(d,'deterministic')))
d=copy('A_wtevi_det','forged_config'); c=json.load(open(d/'campaign_config.json')); c['rounds']=4; json.dump(c,open(d/'campaign_config.json','w'))
res['changed_config']=dict(zip(('rc','last'),run(d,'deterministic')))
d=copy('A_wtevi_det','interrupted'); (d/'round1wt_3/feedback.json').unlink()
rc,last=run(d,'deterministic'); s=json.load(open(d/'summary.json'))
res['interrupted_round3']=dict(rc=rc,last=last,final=s['final'],rounds=[r['status'] for r in s['rounds']],moved=[p.name for p in d.iterdir() if p.name.startswith('interrupted')])
out['resume']=res
# 4. time split
tm={}
for arm in ('A_wtevi_det','A_wtevi_qwen','B_profile_det','B_profile_qwen'):
    s=json.load(open(C/arm/'summary.json')); inf=0;rows=0;gen=[];ol=[]
    for r in s['rounds']:
        d=C/arm/f"round1wt_{r['round']}"; rows+=r['seconds']
        for m in d.glob('decision_*_metrics.json'):
            if 'bridge' not in m.name: inf+=json.load(open(m)).get('seconds',0)
        for m in d.glob('decision_*_bridge_ollama.json'):
            o=json.load(open(m)); ol.append({k:round(o[k]/1e9,3) if k.endswith('duration') else o[k] for k in o if k.endswith('duration') or k.endswith('count')})
    tm[arm]=dict(wall=s['seconds'],agent_inference=round(inf,3),non_agent=round(s['seconds']-inf,3),dut_cycles=s['reported_dut_cycles'],replays=sum('dut_completed' in r for r in s['rounds']),ollama=ol)
out['time']=tm
json.dump(out,open(V/'verify_takeover.json','w'),indent=1); print(json.dumps(out,indent=0)[:6000])
