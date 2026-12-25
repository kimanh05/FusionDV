"""Offline derived target view. Original checkpoint/capability/issue files remain authoritative."""
import csv
import hashlib
import json
import sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'fusiondv-cva6-integration-v110/tools'))
import fusiondv_checkpoints as cp
SOURCES=['r7/review/observed_metric_audit_20261111/results_final/unobserved_271.json',
 'r7/knowledge/known_issues.json','fusiondv-cva6-integration-v110/configs/backend_capabilities.json',
 'fusiondv-cva6-integration-v110/configs/wt_scope_r7.json','fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json',
 'r7/review/observed_metric_audit_20261111/results_final/observed_unvalidated_125.json']

def build():
    _,scope,obs,val=cp.r7()
    detail={h['bin_id']:h for h in json.loads((ROOT/SOURCES[0]).read_text())}
    issues=json.loads((ROOT/SOURCES[1]).read_text())['entries']
    rows=[]
    for b in sorted(scope):
        h=detail.get(b,{})
        ids=[e['id'] for e in issues if b in [x['id'] for x in e.get('bin_summary',{}).get('bins',[])]]
        group=b.split('.')[0]
        state='UNRESOLVED'
        if group=='cg_fence_t' or 'cache_csr' in b:state='HOLD_CUSTOM_SCOPE'
        elif group=='cg_memory_map' and b not in obs:state='HOLD_PLATFORM_PREFLIGHT'
        elif any(i.startswith('KI-') for i in ids):state='HOLD_KNOWN_ISSUE_REVIEW'
        rows.append(dict(bin_id=b,feature_group=group,applicability='IN_FROZEN_DENOMINATOR; semantic applicability requires evidence',
            scope_status=state,observed=b in obs,validated=b in val,
            hit_condition=h.get('trigger',{'status':'SEE_FROZEN_SAMPLER; detail not imported'}),
            known_issues=ids,backend_candidate_routes=h.get('current_executable_routes',[]),
            admitted_exact_backends=[],execution_status='NOT_ADMITTED_BY_THIS_VIEW',
            acceptance='Test PASS + no untriaged mismatch + target sampling evidence; validated uses unchanged per-bin oracle',
            evidence=h.get('source','frozen R7 checkpoint'),
            reason=h.get('generation_gap','Baseline state only; no new reachability claim')))
    return dict(schema='fusiondv.target_view.v1',denominator=1935,baseline='R7',
        metric_policy='Recorded raw observed, run-gate observed, plan-qualified observed and validated remain separate for both E0/R7',
        input_sha256={p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in SOURCES},targets=rows)

def load(path):
    d=json.loads(Path(path).read_text())
    for p,digest in d['input_sha256'].items():
        if hashlib.sha256((ROOT/p).read_bytes()).hexdigest()!=digest:raise ValueError('STALE_REGISTRY: '+p)
    return d

if __name__=='__main__':
    out=Path(sys.argv[1]);out.mkdir(parents=True,exist_ok=False)
    data=build();(out/'registry.json').write_text(json.dumps(data,ensure_ascii=False,indent=2))
    with (out/'registry.tsv').open('w') as f:
        fields=list(data['targets'][0]);w=csv.DictWriter(f,fieldnames=fields,delimiter='\t');w.writeheader()
        for row in data['targets']:w.writerow({k:json.dumps(v,ensure_ascii=False) if isinstance(v,(dict,list)) else v for k,v in row.items()})
