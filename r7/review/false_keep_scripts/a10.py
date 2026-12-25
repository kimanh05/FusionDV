from load import *
import gzip,json
runs=load()
r=[x for x in runs if 'c70:004' in x['ids']][0]
d=R+'/r7/audit/'+r['sha'][:16]
print(d, r['commits'],r['spike_args'])
L=gzip.open(d+'/cov_commit_hart_0.log.gz','rt').read().splitlines()
i=[n for n,l in enumerate(L) if l.startswith('C ') and ' 301 ' in l]
print(i)
for l in L[i[0]-3:i[0]+5]: print(l[:120])
S=gzip.open(d+'/spike.log.gz','rt').read().splitlines()
for n,l in enumerate(S):
    if 'c769' in l or 'misa' in l: print(n,S[n-1][:100]); print(n,l[:120]); print(n,S[n+1][:100])
