"""Run standard RV64 sources missing from the supplied target testlist."""
from pathlib import Path
import runpy,json,os,re,fcntl,shlex,sys
c=runpy.run_path(str(Path(__file__).parent/'atomic_arch_campaign.py'),run_name='lib');o=c['O'];r=c['R'];call=c['call'];sha=c['sha'];save=c['save']
prior=json.loads((o/'inventory.json').read_text());seen={x['source'] for x in prior};items=[]
if '--retry-missing-flen' in sys.argv:
    for x in json.loads((o/'results.json').read_text()):
        if x['group']=='F' and x['status']=='BUILD_ERROR' and '-DFLEN=' not in x['gcc_opts']:
            items.append({k:x[k] for k in ('source','source_sha256','group','gcc_opts')} | {'name':x['name']+'-flen64','gcc_opts':x['gcc_opts']+' -DFLEN=64','selection':'Corrected FPU register-width configuration: CVA6 FLEN=64; earlier undefined-FLEN preflight retained separately'})
for group in ('I','M','A','F','D','C'):
    for src in sorted((c['S']/f'riscv-test-suite/rv64i_m/{group}/src').glob('*.S')):
        if str(src) in seen:continue
        opts=f'-DXLEN=64 -DTEST_CASE_1=True -static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles -I{c["S"]}/riscv-test-suite/env -I{c["S"]}/riscv-target/spike'
        items.append({'name':f'extra-rv64-{group}-'+src.stem,'source':str(src),'source_sha256':sha(src),'group':group,'gcc_opts':opts,'selection':'Standard RV64 source absent from provided target testlist'})
if '--inventory-only' in sys.argv:
    print(json.dumps({'extra_count':len(items),'tests':[x['name'] for x in items]},indent=2));raise SystemExit
lock=(r/'.fusiondv-dut-worker.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
results=json.loads((o/'results.json').read_text());inventory=json.loads((o/'inventory.json').read_text())
for item in items:
    d=o/'tests'/item['name'];(d/'logs/round1b').mkdir(parents=True,exist_ok=True);elf=d/'test.elf'
    x={**item,'seed':20261026,'status':'UNKNOWN','coverage_merge':'EXCLUDED'}
    x['compile']=call(['riscv64-unknown-elf-gcc','-march='+c['ISA'],'-mabi=lp64d',*shlex.split(item['gcc_opts']),'-T',c['S']/'riscv-target/spike/link.ld',item['source'],'-o',elf],d,d/'compile.log')
    if x['compile']['returncode']:x.update(status='BUILD_ERROR',reason='See compile.log; source/toolchain compatibility not established')
    else:
        try:
            sy,initial=c['elf_info'](elf);a,b=sy['begin_signature'],sy['end_signature'];tohost=sy['tohost'];x['elf_sha256']=sha(elf)
            x['reference']=call(['timeout','-k','2s','30s',c['SPIKE'],'--isa='+c['ISA'],'+signature='+str(d/'spike.signature'),'+signature-granularity=4',elf],d,d/'spike.log',35)
            x['dut']=call([c['HARNESS'],'--seed=20261026','--max-cycles=200000','+debug_disable=1',elf,'+tohost_addr='+format(tohost,'x')],d,d/'dut.log',60,env={**os.environ,'SIG_START':hex(a),'SIG_END':hex(b)})
            trace=d/'trace_rvfi_hart_00.dasm';info,_=c['trace_info'](trace,initial,a,b,tohost);x.update(info);x['trace_sha256']=sha(trace)
            x['signature_match']=(d/'dut.signature').read_text().split()==(d/'spike.signature').read_text().split() if (d/'dut.signature').exists() and (d/'spike.signature').exists() else False
            log=(d/'dut.log').read_text();cycles=re.findall(r'after (\d+) cycles',log);x['cycles']=int(cycles[-1]) if cycles else None
            x['observed_deviations']=sorted(set(re.findall(r'\[CVA6_COV\]\[DEVIATION\] (DEV_\w+) #',log)))
            if x['observed_deviations']:x.update(status='BUG_OBSERVED',reason='Native monitor deviation; no waiver')
            elif x['reference']['returncode']:x.update(status='REFERENCE_INCOMPLETE',reason='Spike did not finish under the supplied model environment')
            elif x['dut']['returncode']==124:x.update(status='TIMEOUT',reason='DUT did not complete within 200000 cycles or 60 seconds')
            elif x['signature_match'] and x['dut']['returncode']==0 and info['retired'] and info['signature_stores'] and 1 in info['tohost_writes'] and x['cycles'] and x['cycles']>10:x.update(status='PASS',reason='Post-reset retirement and full SRAM signature equals Spike',coverage_merge='INCLUDED')
            else:x.update(status='SIGNATURE_MISMATCH' if not x['signature_match'] else 'UNKNOWN',reason='See full logs and signatures')
        except Exception as e:x.update(status='INFRA_ERROR',reason=repr(e))
    save(d/'result.json',x);results.append(x);inventory.append(item);save(o/'results.json',results);save(o/'inventory.json',inventory)
    print(json.dumps({'test':x['name'],'status':x['status'],'signature_match':x.get('signature_match')},ensure_ascii=False),flush=True)
