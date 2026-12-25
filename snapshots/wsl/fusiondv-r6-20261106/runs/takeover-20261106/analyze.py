#!/usr/bin/env python3
"""Summarise takeover arms and re-account every delta against the R6 final set (1623)."""
import json, sys, glob, os, hashlib
from pathlib import Path
R = Path.home()/'fusiondv-r6-20261106'
sys.path.insert(0, str(R/'fusiondv-cva6-integration-v110/tools'))
sys.path.insert(0, str(R/'evidence/r6'))
from cva6_hole_analysis import baseline
from r6_replay_identity import load_image_sha256 as lis
keys, scope, obs, val = baseline()
holes = json.load(open(R/'wt_evidence.json'))['holes']
r6 = R/'evidence/r6/r6-deterministic'
r6val = set(val)
for f in sorted(r6.glob('round1wt_*/feedback.json')): r6val |= set(json.load(open(f)).get('validated_delta', []))
print('R6 reference', len(obs), len(val), '->', len(r6val))
out = {}
for arm in ('A_wtevi_det','A_wtevi_qwen','B_profile_det','B_profile_qwen'):
    p = Path('campaign')/arm
    s = json.load(open(p/'summary.json'))
    print('\n==', arm, {k: s.get(k) for k in ('scope','provider','model','baseline','final','stop','seconds','observed_delta_total','validated_delta_total','reported_dut_cycles')}, s.get('performance'))
    cum_llm = cum_sim = 0; arm_new_val=set(); arm_new_obs=set(); rows=[]
    for r in s['rounds']:
        d = p/f"round1wt_{r['round']}"
        mets = []
        for m in sorted(d.glob('decision_*_metrics.json')):
            if 'bridge' in m.name: continue
            mets.append(json.load(open(m)))
        decs = sorted(x.name for x in d.glob('decision_*') if 'metrics' not in x.name and 'bridge' not in x.name and 'request' not in x.name)
        ap = r.get('agent_plan') or {}
        nv = set(r.get('validated_delta') or []) - r6val
        no = set(r.get('observed_delta') or []) - obs
        arm_new_val |= nv; arm_new_obs |= no
        print(f" r{r['round']} st={r.get('status')} act={r.get('action')} by={r.get('selected_by')} tgt={ap.get('target_id')} pst={ap.get('status')} gate={r.get('gate')} cm={r.get('commits')} th={r.get('first_tohost')} cyc={r.get('cycles')} secs={r.get('seconds')} obsΔ={len(r.get('observed_delta') or [])} valΔ={len(r.get('validated_delta') or [])} valΔ_vs_R6={sorted(nv)} obsΔ_new={sorted(no)} decs={decs} err={(r.get('error') or '')[:160]}")
        for m in mets: print('    metrics', {k:v for k,v in m.items() if not isinstance(v,(dict,list))})
    print('  union new vs R6 val', len(arm_new_val), 'new obs', len(arm_new_obs))
