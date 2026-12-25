"""Offline coverage metric audit. Reads archived evidence; never executes DUT/model/solver."""
import argparse
import collections
import csv
import gzip
import hashlib
import json
from pathlib import Path
import re
import sys

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'fusiondv-cva6-integration-v110/tools'))
import fusiondv_orchestrate as orch
import cva6_oracle as oracle
import cva6_deviation as deviation

INPUTS=set()
def read(p):
    INPUTS.add(p)
    return json.loads(p.read_text())
def text(p):
    if p.exists():INPUTS.add(p);return p.read_text(errors='replace')
    p=Path(str(p)+'.gz');INPUTS.add(p)
    with gzip.open(p,'rt',errors='replace') as f:return f.read()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def decompose(o0,v0,no,nv):
    return dict(both=sorted(no&nv),observed_only=sorted(no-nv),validated_only=sorted(nv-no),
                validated_from_baseline_observed=sorted(nv&o0),
                observed_but_not_validated_final=sorted((o0|no)-(v0|nv)))
def campaign_paths(root):
    return (list((root/'runs').glob('*/campaign_config.json'))+
            list((root/'r7/runs').glob('*/*/campaign_config.json'))+
            list((root/'r7/bench/runs').glob('*/*/*/seed*/campaign_config.json')))

MEMORY10=[f'cg_memory_map.cross_boundary_access.{r}_start_x_{k}' for r in ['CC','UART'] for k in ['R','W']]
MEMORY10 += [f'cg_memory_map.cross_window_boundary_access.{r}_x_start_base_x_{k}'
             for r in ['clock_0x00100000','peripheral_0x00001000','reset_0x00110000'] for k in ['R','W']]

def generation(row):
    b=row['bin_id'];g=row['feature_group'];p=row['point']
    if row['primary_gap']=='SAMPLER_CONTRADICTION_REVIEW':return 'SAMPLER_PREDICATE_OR_NATIVE_SEMANTICS_REVIEW'
    if row['primary_gap']=='KNOWN_ISSUE_BLOCKING_CURRENT_CREDIT':return 'KNOWN_ISSUE_EXPECTATION_OR_SAMPLER_MODE_BARRIER'
    if g=='cg_fence_t':
        return 'CUSTOM_CSR_PATTERN_STIMULUS_MISSING' if p in ('cp_pad_pattern','cp_ceil_high_zero') else 'FENCE_T_DECODE_SEQUENCE_OR_TRIGGER_MISSING'
    if g=='cg_memory_map':return 'ADDRESS_ACCESS_SCENARIO_AND_DUT_MAP_REVIEW'
    if g in ('cg_f_ext_conv','cg_d_ext_conv'):return 'FP_OPERAND_ROUNDING_AND_REPRESENTABILITY_CONSTRAINT'
    if g in ('cg_interrupt','cg_trap_vector'):return 'IRQ_SOURCE_PRIVILEGE_OR_TRAP_SEQUENCE_MISSING'
    if g=='cg_compressed':return 'EXACT_ENCODING_AND_TRAP_SAMPLING_REVIEW'
    return 'SOURCE_SCENARIO_OR_ENVIRONMENT_NOT_YET_ESTABLISHED'

def build(out):
    out.mkdir(exist_ok=False,parents=True)
    baselines={cp:orch.load_checkpoint(cp) for cp in ['E0','R7']}
    keys,scope,ro,rv,_=baselines['R7'];_,_,eo,ev,_=baselines['E0']
    table,boot=orch.wt.oracle_tables()
    old=read(ROOT/'r7/review/coverage_closure_20261111/results_complete/holes_396.json')
    holes=[dict(r,generation_gap=generation(r),prior_validated_gap=r['primary_gap'],primary_gap=generation(r),
                frozen_status='UNOBSERVED_IN_FROZEN_R7_RECORDED_SET',independent_oracle_absence_is_hit_blocker=False,
                qualification_status='NOT_REMEASURED; testcase PASS/self-check and sample legality need plan admission')
           for r in old if r['bin_id'] not in ro]
    assert len(holes)==271 and {r['bin_id'] for r in holes}==scope-ro
    observed125=[dict(r) for r in old if r['bin_id'] in ro-rv]
    all_raw=set();scope_pass=set();no_fail_diagnostic=set();scope_pass_runs=0
    hit_evidence=collections.defaultdict(list)
    for p in sorted((ROOT/'r7/audit').glob('*/summary.json')):
        d=read(p);h=set(d.get('hits') or {})&scope;all_raw|=h
        blockers=oracle.run_blockers(d.get('dut_success'),d.get('spike_rc')==0,d.get('classes'),d['deviation'])
        if not blockers:scope_pass|=h;scope_pass_runs+=1
        if not blockers and not any(x.get('status')=='FAIL' for x in d['classes'].values()):no_fail_diagnostic|=h
        for b in h&(ro-rv|scope-ro):
            hit_evidence[b].append(dict(source=str(p.relative_to(ROOT)),ids=d['ids'],run_blockers=blockers,
                class_status={k:v.get('status') for k,v in (d.get('classes') or {}).items()},
                validation_unmet=oracle.unmet(b,table,d['classes'] or {},d['hits'][b],boot)))
    for r in observed125:
        evidence=hit_evidence[r['bin_id']];r['audit_recheck']=evidence
        r['has_scope_pass_hit']=any(not x['run_blockers'] for x in evidence)
        r['functional_plan_admission']='UNKNOWN; PASS_SCOPED is not universal self-check or all-class PASS'
    campaigns=[]
    for p in sorted(campaign_paths(ROOT)):
        c=read(p)
        if c.get('arm')!='gpt':continue
        d=p.parent;s=read(d/'summary.json')
        if s['checkpoint']!='E0':raise ValueError('Unexpected new GPT checkpoint: review baseline separately')
        observed=set(eo);validated=set(ev);attempts=[];allhits=set();all_classes=[]
        events=[json.loads(x) for x in text(d/'events.jsonl').splitlines()]
        for event in sorted((e for e in events if e.get('type')=='attempt'),key=lambda e:e['index']):
            # Index-to-file binding avoids lexical attempt_10/attempt_2 ordering mistakes.
            matches=[]
            for ap in d.glob(f"round_{event['round']:03d}/attempt_*/attempt.json"):
                a=read(ap)
                if a['index']==event['index']:matches.append((ap,a))
            if len(matches)!=1:raise ValueError('Attempt index binding missing/ambiguous')
            ap,a=matches[0];ad=ap.parent
            native=read(ad/'native_bins.json');rinputs=read(ad/'replay_inputs.json')
            cp=ad/'logs/round1b/coverage_smoke.dat';INPUTS.add(cp)
            parsed=orch.wt.native(cp.read_bytes());counts={b:v[1] for b,v in parsed.items() if v[1]>0}
            assert keys=={b:v[0] for b,v in parsed.items()}
            assert counts==native['counts']
            assert set(native['observed'])==set(counts)&scope
            log=text(ad/'dut.log')
            monitor=log.replace(rinputs['dut'][4],'<ELF>').replace(str(ad),'<OUT>')
            review=deviation.parse(monitor)
            result=oracle.evaluate(text(ad/'trace_rvfi_hart_00.dasm'),text(ad/'spike.log'),
                                  text(ad/'cov_commit_hart_0.log'),a['tohost'])
            dut_ok=orch.worker.classify(0,log)=='DUT_COMPLETED' if hasattr(orch,'worker') else orch.wt.worker.classify(0,log)=='DUT_COMPLETED'
            blockers=oracle.run_blockers(dut_ok,True,result['classes'],review)
            gate='WITHHELD' if blockers else 'PASS_SCOPED'
            assert gate==a['gate']
            assert {k:v['status'] for k,v in result['classes'].items()}=={k:v['status'] for k,v in a['oracle'].items()}
            no,nv,withheld=orch.wt.credit_bins(scope,observed,validated,counts,gate=='PASS_SCOPED',result['classes'])
            assert no==a['new_observed'] and nv==a['new_validated']
            assert set(nv)==set(native['validated'])
            assert a['new_observed']==event['new_observed'] and a['new_validated']==event['new_validated']
            assert [len(observed),len(validated)]==a['cumulative']
            elf=Path(rinputs['dut'][4]);INPUTS.add(elf);assert sha(elf)==a['elf_sha256']==rinputs['sha256'][str(elf)]
            allhits|=set(counts)&scope
            attempts.append(dict(source=str(ap.relative_to(ROOT)),index=a['index'],round=a['round'],backend=a['backend'],
                knobs=a['knobs'],seconds=a['seconds'],t=a['t'],gate=gate,dut_success=dut_ok,
                new_observed=no,new_validated=nv,blockers=blockers,
                failing_classes=[k for k,v in result['classes'].items() if v['status']=='FAIL'],
                partial_or_unavailable_classes=[k for k,v in result['classes'].items() if v['status'] in ('PARTIAL','UNAVAILABLE')],
                oracle_status={k:v['status'] for k,v in result['classes'].items()},deviations=review['deviation_ids'],
                architectural_expected_status='No blanket test-plan self-check PASS inferred from completion or scoped gate',
                native_sha256=sha(cp),elf_sha256=sha(elf),archived_trace_oracles_recomputed=True,process_exit_status_basis='Historical gate plus success/termination trace; no new process executed'))
        assert len(attempts)==s['attempts']
        no=observed-eo;nv=validated-ev
        assert no==set(s['new_observed']) and nv==set(s['new_validated'])
        assert [len(observed),len(validated)]==s['final'] and s['start']==[len(eo),len(ev)]
        rounds=[]
        for dp in sorted(d.glob('round_*/decision.json')):
            decision=read(dp);context=read(dp.with_name('context.json'))
            rounds.append(dict(round=decision['round'],decision=decision['decision'],executed=decision['executed'],
                observed_gain=decision['new_observed'],validated_gain=decision['new_validated'],
                plan_seconds=decision['plan_seconds'],history_received=context['history'],agent=decision['agent']))
        campaigns.append(dict(path=str(d.relative_to(ROOT)),seed=s['seed'],start=s['start'],final=s['final'],
            observed_gain=sorted(no),validated_gain=sorted(nv),decomposition=decompose(eo,ev,no,nv),
            attempts=attempts,rounds=rounds,summary=s,config=c,
            new_observed_beyond_R7=sorted(no-ro),validated_beyond_R7=sorted(nv-rv),
            plan_qualified_observed_not_established=True))
    campaigns.sort(key=lambda x:x['seed'])
    uo=set().union(*(set(c['observed_gain']) for c in campaigns));uv=set().union(*(set(c['validated_gain']) for c in campaigns))
    union=dict(campaigns=len(campaigns),new_observed_union=sorted(uo),new_validated_union=sorted(uv),
        observed_overlap_101_102=sorted(set(campaigns[0]['observed_gain'])&set(campaigns[1]['observed_gain'])) if len(campaigns)==2 else None,
        validated_overlap_101_102=sorted(set(campaigns[0]['validated_gain'])&set(campaigns[1]['validated_gain'])) if len(campaigns)==2 else None,
        combined_E0_observed=sorted(eo|uo),combined_E0_validated=sorted(ev|uv),
        new_observed_beyond_R7=sorted(uo-ro),validated_beyond_R7=sorted(uv-rv),
        caveat='Set union is offline hypothetical aggregation of independent E0 starts, not a continued campaign or checkpoint update.')
    primary=collections.Counter(r['generation_gap'] for r in holes)
    prefix='cg_fence_t.cp_pad_pattern.'
    priority_ids=[prefix+x for x in ['pattern_0x00000000','pattern_0x00000001','pattern_0xFFFFFFFF']]
    priority_ids += [prefix+f'walking_1_each_of_32_bits[{i}]' for i in range(16)]
    priority_ids += ['cg_fence_t.cp_ceil_high_zero.bits63_33_all_zero']+MEMORY10
    assert len(priority_ids)==30 and len(set(priority_ids))==30
    lookup={r['bin_id']:r for r in holes};priority=[]
    for rank,b in enumerate(priority_ids,1):
        r=lookup[b];r['observed_priority_rank']=rank
        r['observed_priority_tier']='A_SOURCE_CLEAR_CUSTOM_CSR_SELF_CHECK_CONTRACT_REQUIRED' if rank<=20 else 'B_CONDITIONAL_BOUNDARY_ACCESS_PLAN_ADMISSION'
        r['hit_success_probability']='Not measured; source-supported feasibility, no empirical probability claimed'
        priority.append(r)
    summary=dict(denominator=1935,E0=dict(observed=812,validated=621),R7=dict(observed=1664,validated=1539),
        observed_target=1742,observed_gain_required=78,unobserved=271,observed_unvalidated=125,
        unobserved_groups=dict(collections.Counter(r['feature_group'] for r in holes)),generation_gaps=dict(primary),
        audit_raw_union=len(all_raw),audit_scope_pass_union=len(scope_pass),audit_scope_pass_runs=scope_pass_runs,
        baseline_observed_supported_by_scoped_pass=len(ro&scope_pass),baseline_observed_without_scoped_pass=len(ro-scope_pass),
        no_FAIL_class_union_diagnostic_not_an_admission_policy=len(no_fail_diagnostic),
        observed125_scope_pass=sum(r['has_scope_pass_hit'] for r in observed125),
        observed125_only_void=sum(not r['has_scope_pass_hit'] for r in observed125),
        observed125_no_reference=sum(bool(r['no_reference_classes']) for r in observed125),
        observed125_pending=sum(r['pending_audit'] for r in observed125),
        raw_audit_new_unobserved={b:hit_evidence[b] for b in sorted(all_raw-ro)},
        GPT_campaigns=len(campaigns),GPT_observed_union_gain=len(uo),GPT_validated_union_gain=len(uv),
        GPT_E0_final_observed=len(eo|uo),GPT_E0_final_validated=len(ev|uv),
        GPT_observed_overlap=len(union['observed_overlap_101_102']) if len(campaigns)==2 else None,
        GPT_validated_overlap=len(union['validated_overlap_101_102']) if len(campaigns)==2 else None,
        GPT_new_observed_beyond_R7=len(uo-ro),GPT_validated_beyond_R7=len(uv-rv))
    for name,data in [('summary.json',summary),('campaigns.json',campaigns),('campaign_union.json',union),
                      ('unobserved_271.json',holes),('observed_unvalidated_125.json',observed125),('priority_30.json',priority)]:
        (out/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n')
    fields=['bin_id','feature_group','generation_gap','qualification_status','condition','source','current_executable_routes',
            'historical_requested_count','audit_hit_count','known_issue_ids','proposed_stimulus','formal_assessment','confidence']
    with (out/'unobserved_271.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=fields,delimiter='\t');w.writeheader()
        for r in holes:
            x={k:r.get(k) for k in fields};x.update(condition=r['trigger']['point']+'; '+r['trigger']['declaration'],
              source=r['source']+':'+str(r['trigger']['line']),historical_requested_count=len(r['historical_requested_tests']),
              audit_hit_count=len(r['audit_runs']),known_issue_ids=[i['id'] for i in r['known_issues']])
            w.writerow({k:json.dumps(v,ensure_ascii=False) if isinstance(v,(dict,list)) else v for k,v in x.items()})
    (out/'input_sha256.json').write_text(json.dumps({str(p.relative_to(ROOT)):sha(p) for p in sorted(INPUTS)},indent=2)+'\n')
    print(json.dumps(summary,ensure_ascii=False,indent=2))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True);build(p.parse_args().out.resolve())
