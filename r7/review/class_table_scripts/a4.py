from load import *
import pickle
byrun=pickle.load(open('byrun.pkl','rb'))
# classify skip addresses per PARTIAL run
c=collections.Counter()
for sha,(ids,sk,st) in byrun.items():
    if st!='PARTIAL': continue
    kinds=set()
    for (k,a) in sk:
        ai=int(a,16)
        if ai in (0xb00,0xb02): kinds.add('mcycle/minstret write')
        elif 0xb03<=ai<=0xb08: kinds.add('mhpmcounter3-8 write')
        elif 0x323<=ai<=0x328: kinds.add('mhpmevent3-8 write')
        elif 0xb09<=ai<=0xb1f or 0x329<=ai<=0x33f: kinds.add('WARL noop hpm write')
        elif ai==0x320: kinds.add('mcountinhibit P, Spike silent')
        elif 0x3a0<=ai<=0x3bf: kinds.add('pmp '+a+' '+k)
        else: kinds.add('other '+a+' '+k)
    c[tuple(sorted(kinds))]+=1
for k,v in c.most_common(): print(v,k)
