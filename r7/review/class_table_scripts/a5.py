import sys
sys.dont_write_bytecode=True
from load import *
import oracle_p as p
from concurrent.futures import ProcessPoolExecutor
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
def work(path):
    r=json.loads(Path(path).read_text())
    if r.get('classes') is None or o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation']): return None
    d=R/'r7/audit'/r['sha'][:16]
    rd=lambda n: gzip.open(d/n,'rt',errors='replace').read()
    e=p.evaluate(rd('trace_rvfi_hart_00.dasm.gz'),rd('spike.log.gz'),rd('cov_commit_hart_0.log.gz'),int(m[r['sha']]['tohost'],16))
    return r['sha'],r['ids'],e['classes']
if __name__=='__main__':
    ps=sorted(glob.glob(str(R/'r7/audit/*/summary.json')))
    with ProcessPoolExecutor(8) as ex: res=[x for x in ex.map(work,ps,chunksize=8) if x]
    json.dump(res,open('patched.json','w'))
    print(len(res))
