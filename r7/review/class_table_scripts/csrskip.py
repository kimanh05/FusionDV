from load import *
import pickle
rs=runs()
out={}
skip_addr=collections.Counter(); 
perrun={}
for r in rs:
    if r.get('classes') is None: continue
    if o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation']): continue
    d=R/'r7/audit'/r['sha'][:16]
    clog=gzip.open(d/'cov_commit_hart_0.log.gz','rt',errors='replace').read()
    slog=gzip.open(d/'spike.log.gz','rt',errors='replace').read()
    # find tohost from manifest later
    perrun[r['sha']]=(clog,)
    # replicate skip accounting
    cl=o.parse_commit_log(clog)
    tohost=None
    st=o.committed_stream(cl)
    # csr rows
    sk=collections.Counter()
    # need ref: tohost
    out[r['sha']]=(r['ids'][0],)
