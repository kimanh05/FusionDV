from pathlib import Path
import json,sys,tarfile
from audit import BASE,C,F,OUT,native,rows,sha,write
sys.path.insert(0,str(F/'tools'))
from oracle import csr_reads,R

def main():
    summary=json.loads((OUT/'directed_summary.json').read_text())
    run=Path(summary['wsl_directory'])
    policy=rows(run/'frozen_policy.tsv')
    assert sha(run/'frozen_policy.tsv')==sha(OUT/'frozen_policy.tsv')
    scope={r['bin'] for r in policy if r['decision']=='include'}
    records=json.loads((run/'results.json').read_text())
    by_name={r['name']:r for r in records}
    pair=[by_name[x] for x in ('c_ebreak','c_ebreak_negative')]
    csr=[]
    for r in pair:
        sym=R.fp.m.symbols(Path(r['elf']))
        p=Path(r['directory'])
        dut,_=R.fp.parse(p/'trace_rvfi_hart_00.dasm',sym['tohost'])
        spike,_=R.fp.parse(p/'spike.log',sym['tohost'])
        csr.append(dict(epc=sym['break_pc'],dut_cause=csr_reads(dut,0x342),dut_epc=csr_reads(dut,0x341),
                        spike_cause=csr_reads(spike,0x342),spike_epc=csr_reads(spike,0x341)))
    pos,neg=csr
    ok=(pos['dut_cause']==pos['spike_cause']==neg['dut_cause']==neg['spike_cause']==[3]
        and pos['dut_epc']==pos['spike_epc']==[pos['epc']]
        and neg['dut_epc']==neg['spike_epc']==[]
        and pair[0]['strict_first_tohost']==[1,1] and pair[1]['strict_first_tohost']==[3,3]
        and pair[0]['dut_completion']
        and set(pair[0]['deviations']) <= {'DEV_074_EBREAK_TVAL'})
    obs,val=(R.cp.native((run/n).read_bytes()) for n in ('observed.dat','validated.dat'))
    target='cg_exception.cp_instruction_exception_cause.cause3_breakpoint'
    assert target in scope
    credit=[]
    if ok:
        k=next(k for k in val if R.sc.prior.bin_id(k)==target)
        if not val[k] and pair[0]['target_hits'].get(target,0):
            val[k]=pair[0]['target_hits'][target]
            credit.append(target)
    out=run/'adjudicated'
    out.mkdir(exist_ok=True)
    R.sc.write_native(out/'validated.dat',val)
    ids={k:R.sc.prior.bin_id(k) for k in val}
    write(OUT/'remaining_after.tsv',[dict(bin=ids[k],observed_count=obs[k],validated_count=val[k]) for k in sorted(ids,key=ids.get) if ids[k] in scope and not val[k]])
    score=[sum(n>0 and ids[k] in scope for k,n in d.items()) for d in (obs,val)]+[len(scope)]
    result=dict(c_ebreak_oracle_pass=ok,csr=csr,additional_credit=credit,retained_deviations=pair[0]['deviations'],final_score=score)
    R.fp.m.save(out/'decision.json',result)
    R.fp.m.save(OUT/'final_adjudication.json',result)
    print(result)
    pins=json.loads((OUT/'protected_sha256.json').read_text())
    assert all(sha(p)==h for p,h in pins.items())
    original=Path(json.loads((OUT/'replay_summary.json').read_text())['wsl_directory'])
    build=C/'work-ver-cov/Variane_testharness__verFiles.dat'
    line=next(x for x in build.read_text().splitlines() if x.startswith('C '))
    inputs=[x for x in build.read_text().splitlines() if 'cv64a6_imafdc_sv39_hpdcache_config_pkg.sv' in x]
    flags=['--coverage-user','CVA6_COV_KEEP_NA','CVA6_COV_ARIANE_SOC_MAP','COVERIGN']
    R.fp.m.save(OUT/'build_provenance.json',dict(
        compiler_command=line,config_dependency=inputs,flag_in_command={x:x in line for x in flags},
        simulator_sha256=sha(C/'work-ver-cov/Variane_testharness')))
    with tarfile.open(OUT/'evidence_wsl.tar.gz','w:gz') as tar:
        tar.add(run,arcname=run.name)
        tar.add(original,arcname=original.name)
        for n in ('observed.dat','validated.dat','scope_exclusions.tsv'):
            tar.add(BASE/n,arcname='seed/'+n)
if __name__=='__main__': main()

