import json,glob,collections,sys,pickle,os
R='/home/kiman/fusiondv-r7-wip'
SP=os.path.dirname(os.path.abspath(__file__))
def load():
    p=SP+'/runs.pkl'
    if os.path.exists(p): return pickle.load(open(p,'rb'))
    runs=[json.load(open(f)) for f in sorted(glob.glob(R+'/r7/audit/*/summary.json'))]
    pickle.dump(runs,open(p,'wb'))
    return runs
sys.path.insert(0,R+'/fusiondv-cva6-integration-v110/tools')
sys.dont_write_bytecode=True
import cva6_oracle as oracle
led=json.load(open(R+'/r7/audit_result/ledger.json'))
tbl=json.load(open(R+'/r7/provenance/oracle_classes.json'))['bins']
base=json.load(open(R+'/r7/boot_baseline/hits.json'))

def usable_runs(runs):
    return [r for r in runs if not oracle.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
def reval(runs, override):
    """override: dict id->{class:status}. return KEEP bins with zero supporters after override"""
    us=usable_runs(runs)
    res=dict(led['results']);res.update(led['new_eligible'])
    lost={}
    for b,v in res.items():
        if v['verdict']!='KEEP': continue
        ok=False
        for r in us:
            if b not in r['hits']: continue
            c=dict(r['classes'])
            for k,s in override.get(r['ids'][0],{}).items():
                c[k]=dict(c[k],status=s)
            if not oracle.unmet(b,tbl,c,r['hits'][b],base): ok=True;break
        if not ok: lost[b]=v
    return lost
