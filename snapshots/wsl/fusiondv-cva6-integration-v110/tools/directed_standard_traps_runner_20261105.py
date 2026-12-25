#!/usr/bin/env python3
"""Open-source CVA6 directed HPM, RAM and compressed trap tests."""
import collections
import csv
from pathlib import Path
import shutil
import sys

import directed_standard_irq_20261105 as irq

F, fp, cp, sc = irq.F, irq.fp, irq.cp, irq.sc
BASE = F / 'reports/directed_standard_irq_final_20261105'


EXTRA_DEVIATIONS = {}


def main():
    out=Path(sys.argv[1]).resolve()
    out.mkdir()
    fp.m.O=out
    shutil.copy2(BASE/'test.ld',out/'test.ld')
    pins=cp.read_json(BASE/'protected_sha256.json')
    pins.update({str(BASE/n):fp.m.sha(BASE/n) for n in ('observed.dat','validated.dat','scope_exclusions.tsv')})
    assert all(fp.m.sha(p)==h for p,h in pins.items())
    obs=cp.native((BASE/'observed.dat').read_bytes())
    val=cp.native((BASE/'validated.dat').read_bytes())
    assert obs.keys()==val.keys()
    ids={k:sc.prior.bin_id(k) for k in obs}
    with (sc.prior.OLD/'exact_bin_policy.tsv').open() as f:
        ignored={r['id'] for r in csv.DictReader(f,delimiter='\t') if r['disposition']=='NATIVE_IGNORE'}
    dropped=exclusions(ids,obs)
    assert len(ignored)==6 and not (ignored & dropped.keys())
    with (out/'scope_exclusions.tsv').open('w') as f:
        w=csv.writer(f,delimiter='\t')
        w.writerow(['bin','reason','source'])
        w.writerows((bid,*fields) for bid,fields in sorted(dropped.items()))
    scope=ignored | dropped.keys()
    def score():
        return {label:{kind:{'hit':sum(bool(n) for k,n in bins.items() if ids[k] not in exc),
                             'total':sum(ids[k] not in exc for k in bins)}
                       for kind,exc in [('raw',set()),('native_applicable',ignored),('standard_scope',scope)]}
                for label,bins in [('observed',obs),('validated',val)]}
    before=score()
    inventory=[]
    for name,body,targets,gate in programs():
        assert set(targets) <= set(ids.values()) - scope, targets
        test=sc.prior.make_test(out,name,body,targets)
        test['gate']=gate
        inventory.append(test)
    fp.m.save(out/'inventory.json',inventory)
    results=[]
    for i,test in enumerate(inventory):
        if test['compile_returncode']:
            results.append(test)
            continue
        row=fp.run((i,test))
        rtl,spike=row['strict_first_tohost']
        row['contract_pass']=bool(rtl==1 and row.get('dut_completion') and set(row['deviations']) <= EXTRA_DEVIATIONS.get(test['gate'], set())
                                  and (test['gate']=='CVA6_CONTRACT'
                                       or (spike==1 and row['spike']['returncode']==0)))
        check = additional_check(row)
        row['contract_pass'] = row['contract_pass'] and check
        row['new_observed'],row['new_validated']=[],[]
        if row['coverage_eligible']:
            hits=cp.native(Path(row['coverage_output']).read_bytes())
            assert hits.keys()==obs.keys()
            for k,n in hits.items():
                bid=ids[k]
                if n and not obs[k]:
                    row['new_observed'].append(bid)
                obs[k]+=n
                if n and row['contract_pass'] and bid in test['target']:
                    if not val[k]:
                        row['new_validated'].append(bid)
                    val[k]+=n
        results.append(row)
        fp.m.save(out/'results.json',results)
        print('CONTRACT',test['name'],row['strict_first_tohost'],row['contract_pass'],
              row['new_observed'],row['new_validated'],flush=True)
    sc.write_native(out/'observed.dat',obs)
    sc.write_native(out/'validated.dat',val)
    with (out/'remaining_standard.tsv').open('w') as f:
        w=csv.writer(f,delimiter='\t')
        w.writerow(['group','bin','observed_hit','validated_hit'])
        for k,bid in sorted(ids.items(),key=lambda kv:kv[1]):
            if bid not in scope and not val[k]:
                w.writerow([bid.split('.')[0],bid,int(bool(obs[k])),0])
    assert all(fp.m.sha(p)==h for p,h in pins.items())
    fp.m.save(out/'protected_sha256.json',pins)
    summary=dict(before=before,after=score(),tests=len(results),
                 build_errors=sum(bool(r['compile_returncode']) for r in results),
                 dut_completed=sum(bool(r.get('dut_completion')) for r in results),
                 contract_pass=sum(bool(r.get('contract_pass')) for r in results),
                 excluded_by_reason=collections.Counter(reason for reason,_ in dropped.values()),
                 new_observed=sorted(b for r in results for b in r.get('new_observed',[])),
                 new_validated=sorted(b for r in results for b in r.get('new_validated',[])))
    fp.m.save(out/'summary.json',summary)
    print(summary)


if __name__=='__main__':
    main()
