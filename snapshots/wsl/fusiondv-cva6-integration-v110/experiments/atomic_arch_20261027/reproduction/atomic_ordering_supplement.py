from pathlib import Path
import runpy,json,os,re,csv,fcntl
c=runpy.run_path(str(Path(__file__).parent/'atomic_arch_campaign.py'),run_name='lib');o=c['O'];r=c['R'];call=c['call'];sha=c['sha'];save=c['save']
lock=(r/'.fusiondv-dut-worker.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
d=o/'tests/directed-amo-ordering-alias';(d/'logs/round1b').mkdir(parents=True,exist_ok=True)
lines=['.section .text.init','.globl _start','_start:','la t0, atomic_data','la t3, begin_signature'];off=0;cases=[]
for op in ('amoadd','amoand','amoor','amoxor','amomax','amomaxu','amomin','amominu','amoswap'):
    for width in ('w','d'):
        for idx,order in enumerate(('', '.aq','.rl','.aqrl')):
            rd=('t2','zero','t2','t0')[idx];rs2=('t1','t1','t0','zero')[idx]
            initial=('0x8000000080000001','0','0xffffffffffffffff','0x7fffffff7fffffff')[idx]
            lines+=['mv t6,t0',f'li t4,{initial}','sd t4,0(t0)','li t1,0xf0000001fff00001',f'{op}.{width}{order} {rd},{rs2},(t0)',f'sd {rd},{off}(t3)',f'l{width} t4,0(t6)',f'sd t4,{off+8}(t3)','mv t0,t6']
            cases.append(f'{op}.{width}{order} rd={rd} rs2={rs2}');off+=16
for width in ('w','d'):
    for order in ('','.aq','.rl','.aqrl'):
        # No preceding LR: every SC must invalidate its reservation, so this chain must fail.
        lines += [f'sc.{width}{order} t5,t1,(t0)',f'sd t5,{off}(t3)'];off+=8
lines+=['fence rw,rw','li t1,1','la t0,tohost','sd t1,0(t0)','1: j 1b','.section .data','.balign 16','atomic_data: .dword 0,0','.globl begin_signature','.globl end_signature',f'begin_signature: .fill {off//8},8,0','end_signature:','.section .tohost,"aw",@progbits','.balign 8','.globl tohost','tohost: .dword 0','.globl fromhost','fromhost: .dword 0']
src=d/'test.S';src.write_text('\n'.join(lines)+'\n');elf=d/'test.elf'
item={'name':d.name,'source':str(src),'source_sha256':sha(src),'group':'A','gcc_opts':'-static -mcmodel=medany -nostdlib -nostartfiles','origin':'Supplemental directed 72 AMO ordering/alias variants and 8 SC-without-LR cases'}
result={**item,'seed':20261026,'status':'UNKNOWN','coverage_merge':'EXCLUDED','cases':cases}
result['compile']=call(['riscv64-unknown-elf-gcc','-march='+c['ISA'],'-mabi=lp64d','-static','-mcmodel=medany','-nostdlib','-nostartfiles','-T',c['S']/'riscv-target/spike/link.ld',src,'-o',elf],d,d/'compile.log')
if result['compile']['returncode']==0:
    sy,initial=c['elf_info'](elf);a,b=sy['begin_signature'],sy['end_signature'];tohost=sy['tohost'];result['elf_sha256']=sha(elf)
    result['reference']=call([c['SPIKE'],'--isa='+c['ISA'],'+signature='+str(d/'spike.signature'),'+signature-granularity=4',elf],d,d/'spike.log',30)
    result['dut']=call([c['HARNESS'],'--seed=20261026','--max-cycles=100000','+debug_disable=1',elf,'+tohost_addr='+format(tohost,'x')],d,d/'dut.log',60,env={**os.environ,'SIG_START':hex(a),'SIG_END':hex(b)})
    trace=d/'trace_rvfi_hart_00.dasm';info,_=c['trace_info'](trace,initial,a,b,tohost);result.update(info);result['trace_sha256']=sha(trace)
    result['signature_match']=(d/'dut.signature').read_text().split()==(d/'spike.signature').read_text().split()
    log=(d/'dut.log').read_text();cycles=re.findall(r'after (\d+) cycles',log);result['cycles']=int(cycles[-1]) if cycles else None
    result['observed_deviations']=sorted(set(re.findall(r'\[CVA6_COV\]\[DEVIATION\] (DEV_\w+) #',log)))
    if result['signature_match'] and result['dut']['returncode']==0 and result['reference']['returncode']==0 and info['atomic_retired']==80 and 1 in info['tohost_writes'] and not result['observed_deviations']:
        result.update(status='PASS',reason='80 Atomic retirements; direct SRAM signature equals Spike; all ordering/alias cases exercised',coverage_merge='INCLUDED')
    else:result.update(status='SIGNATURE_MISMATCH' if not result['signature_match'] else 'UNKNOWN',reason='See signature, trace and native monitor logs')
else:result.update(status='BUILD_ERROR',reason='See compile.log')
save(d/'result.json',result)
results=json.loads((o/'results.json').read_text());results.append(result);save(o/'results.json',results)
inventory=json.loads((o/'inventory.json').read_text());inventory.append(item);save(o/'inventory.json',inventory)
print(json.dumps({k:result.get(k) for k in ('name','status','atomic_retired','lr_retired','sc_retired','signature_match','cycles','observed_deviations')},indent=2))
