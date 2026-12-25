"""Sequential, evidence-gated architectural campaign. Does not modify shared outputs."""
from pathlib import Path
import subprocess, os, json, re, hashlib, time, csv, importlib.util, collections, shlex
import struct
import yaml
R=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
O=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027'
S=R/'verif/tests/riscv-arch-test'
SPIKE=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
NATIVE=R/'work-ver-cov/Variane_testharness'
HARNESS=O/'Variane_native_signature'
ISA='rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,indent=2,ensure_ascii=False)+'\n')
def call(args,cwd,log,timeout=60,env=None):
    t=time.monotonic()
    with log.open('w') as f:
        try:r=subprocess.run(list(map(str,args)),cwd=cwd,stdout=f,stderr=subprocess.STDOUT,timeout=timeout,env=env);rc=r.returncode
        except subprocess.TimeoutExpired:rc=124
    return {'command':list(map(str,args)),'returncode':rc,'seconds':round(time.monotonic()-t,3)}
def elf_info(p):
    data=p.read_bytes()
    if data[:6]!=b'\x7fELF\x02\x01':raise ValueError('Expected ELF64 little endian')
    nm=subprocess.check_output(['riscv64-unknown-elf-nm',str(p)],text=True)
    symbols={m[2]:int(m[0],16) for line in nm.splitlines() if len(m:=line.split())==3}
    a,b=symbols['begin_signature'],symbols['end_signature'];mem=bytearray(b-a)
    phoff=struct.unpack_from('<Q',data,32)[0];entsize,count=struct.unpack_from('<HH',data,54)
    for i in range(count):
        typ,flags,offset,vaddr,x,size,msize,align=struct.unpack_from('<IIQQQQQQ',data,phoff+i*entsize)
        if typ!=1:continue
        lo=max(a,x);hi=min(b,x+size)
        if hi>lo:mem[lo-a:hi-a]=data[offset+lo-x:offset+hi-x]
    return symbols,mem
def trace_info(path,initial,a,b,tohost_addr=0x80002000):
    mem=bytearray(initial); retired=atomic=lr=sc=0; stores=0; unsafe=[]; tohost=[]
    for line in path.read_text(errors='replace').splitlines():
        if line.startswith('core '):
            retired+=1; continue
        m=re.match(r'^[0-3] 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)',line)
        if not m:continue
        pc,ins,tail=m.groups();ins=int(ins,16)
        if ins&127==47:
            atomic+=1;lr+=((ins>>27)==2);sc+=((ins>>27)==3)
            am=re.search(r' mem 0x([0-9a-f]+)',tail)
            if am and a<=int(am.group(1),16)<b:unsafe.append(line)
        store=re.search(r' mem 0x([0-9a-f]+) 0x([0-9a-f]+)',tail)
        if not store:continue
        addr,val=map(lambda x:int(x,16),store.groups()); width=None
        if ins&127 in (0x23,0x27):width=1<<((ins>>12)&7)
        elif ins&3 in (0,2) and (ins>>13)&7 in (5,6,7):width={5:8,6:4,7:8}[(ins>>13)&7]
        if addr==tohost_addr:tohost.append(val)
        if a<=addr<b:
            if width is None or width>8 or addr+width>b:unsafe.append(line);continue
            mem[addr-a:addr-a+width]=(val&((1<<(8*width))-1)).to_bytes(width,'little');stores+=1
    sig=[mem[i:i+4][::-1].hex() for i in range(0,len(mem),4)]
    return {'retired':retired,'atomic_retired':atomic,'lr_retired':lr,'sc_retired':sc,'signature_stores':stores,'unsafe_signature_stores':unsafe,'tohost_writes':tohost},sig
def inventory():
    entries=yaml.safe_load((R/'verif/tests/testlist_riscv-arch-test-cv64a6_imafdc_sv39.yaml').read_text())
    items=[];seen=set()
    for e in entries:
        if 'asm_tests' not in e:continue
        src=Path(e['asm_tests'].replace('<path_var>',str(R/'verif/tests')))
        seen.add(src)
        items.append({'name':e['test'],'source':str(src),'group':src.parent.parent.name,'gcc_opts':e.get('gcc_opts','').replace('<path_var>',str(R/'verif/tests')),'source_sha256':sha(src) if src.exists() else None})
    for src in sorted((S/'riscv-test-suite/rv64i_m/A/src').glob('*.S')):
        if src not in seen:
            items.append({'name':'rv64i_m-'+src.stem,'source':str(src),'group':'A','gcc_opts':f'-DXLEN=64 -DTEST_CASE_1=True -static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles -I{S}/riscv-test-suite/env -I{S}/riscv-target/spike','source_sha256':sha(src)})
    custom=Path(__file__).resolve().parent/'atomic_lrsc_directed.S'
    items.append({'name':'directed-lrsc-w-d-aqrl','source':str(custom),'group':'A','gcc_opts':'-static -mcmodel=medany -nostdlib -nostartfiles','source_sha256':sha(custom),'origin':'Supplemental directed test; upstream suite contains no LR/SC sources'})
    items=sorted(items,key=lambda x:(x['group']!='A',x['group'],x['name']))
    seen_inputs=set()
    for item in items:
        key=(item['source_sha256'],item['gcc_opts'])
        if key in seen_inputs:item['skip_reason']='Duplicate ASM hash and compiler configuration in testlist'
        seen_inputs.add(key)
    return items
def main():
    import fcntl
    lock=(R/'.fusiondv-dut-worker.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    items=inventory();save(O/'inventory.json',items)
    save(O/'configuration.json',{'isa':ISA,'native_binary':str(NATIVE),'native_sha256':sha(NATIVE),'signature_harness':str(HARNESS),'signature_harness_sha256':sha(HARNESS),'timeout_seconds':60,'seed':20261026,'note':'Architectural directed tests have no randomized source generation. Separate signature harness linked to unchanged work-ver-cov RTL objects; original binary preserved. Signature read directly from simulated SRAM.'})
    spec=importlib.util.spec_from_file_location('bridge',R/'tests/round1e/cva6_verilator_bridge.py');bridge=importlib.util.module_from_spec(spec);spec.loader.exec_module(bridge)
    baseline=R/'logs/round1g/coverage_round1g_merged.dat';before=bridge.read_covergroups(baseline);cumulative={k:0 for k in before};valid=[];results=[];hashes=set()
    # Prove reconstruction against a direct SRAM dump before using it as the signature oracle.
    pilot=Path.home()/'fusiondv-cva6-integration-v110/experiments/archtest_atomic_01/run/directed_asm_tests/amoadd.w-01.o'
    sy,initial=elf_info(pilot);ti,signature=trace_info(O/'native_probe/trace_rvfi_hart_00.dasm',initial,sy['begin_signature'],sy['end_signature'])
    expected=(O/'spike.signature').read_text().split();dump=(O/'diagnostic_run/dut.signature').read_text().split()
    save(O/'signature_reconstruction_pilot.json',{'trace':ti,'matches_spike':signature==expected,'matches_sram_dump':signature==dump})
    # AMO stores into the signature region are not fully observable in RVFI text.
    # The companion harness therefore dumps actual SRAM, rather than inferring AMO results.
    if expected!=dump:raise RuntimeError('Direct SRAM pilot failed')
    for i,item in enumerate(items):
        if item.get('skip_reason'):
            results.append({**item,'status':'DUPLICATE_TESTLIST_ENTRY','reason':item['skip_reason'],'seed':20261026,'coverage_merge':'DEDUPLICATED_ASM'})
            save(O/'results.json',results)
            print(json.dumps({'index':i+1,'test':item['name'],'status':'DUPLICATE_TESTLIST_ENTRY'}),flush=True)
            continue
        d=O/'tests'/item['name'];d.mkdir(parents=True,exist_ok=True);(d/'logs/round1b').mkdir(parents=True,exist_ok=True)
        result={**item,'status':'UNKNOWN','seed':20261026,'coverage_merge':'EXCLUDED'};elf=d/'test.elf'
        compile_cmd=['riscv64-unknown-elf-gcc','-march='+ISA,'-mabi=lp64d',*shlex.split(item['gcc_opts']),'-T',str(S/'riscv-target/spike/link.ld'),item['source'],'-o',str(elf)]
        result['compile']=call(compile_cmd,d,d/'compile.log')
        if result['compile']['returncode']:
            result.update(status='BUILD_ERROR',reason='See compile.log')
        else:
            result['elf_sha256']=sha(elf)
            try:
                sy,initial=elf_info(elf);a,b=sy['begin_signature'],sy['end_signature'];tohost=sy['tohost'];result['symbols']={k:hex(sy[k]) for k in ('begin_signature','end_signature','tohost')}
                reference=['timeout','-k','2s','30s',str(SPIKE),'--isa='+ISA,'+signature='+str(d/'spike.signature'),'+signature-granularity=4',str(elf)]
                result['reference']=call(reference,d,d/'spike.log',35)
                args=[HARNESS,'--seed=20261026','--max-cycles=200000','+debug_disable=1',elf,'+tohost_addr='+format(tohost,'x'),'+time_out=200000']
                result['dut']=call(args,d,d/'dut.log',60,env={**os.environ,'SIG_START':hex(a),'SIG_END':hex(b)})
                trace=d/'trace_rvfi_hart_00.dasm'
                if trace.exists():
                    info,reconstructed=trace_info(trace,initial,a,b,tohost);result.update(info);result['trace_sha256']=sha(trace)
                    sig=(d/'dut.signature').read_text().split() if (d/'dut.signature').exists() else []
                    result['signature_source']='Direct simulated SRAM dump'
                    log=(d/'dut.log').read_text();cycles=re.findall(r'after (\d+) cycles',log);result['cycles']=int(cycles[-1]) if cycles else None
                    if (d/'spike.signature').exists():
                        ref=(d/'spike.signature').read_text().split();result['signature_match']=sig==ref
                    if result['dut']['returncode']==124:result.update(status='TIMEOUT',reason='DUT wall-clock timeout; no PASS')
                    elif not info['retired'] or not result['cycles'] or result['cycles']<=10:result.update(status='INVALID_COMPLETION',reason='No post-reset retirement')
                    elif result['reference']['returncode']!=0:result.update(status='REFERENCE_ERROR',reason='Spike did not complete')
                    elif not info['signature_stores'] or 1 not in info['tohost_writes']:result.update(status='UNKNOWN',reason='Missing signature stores or successful retired tohost write')
                    elif result.get('signature_match') is not True:result.update(status='SIGNATURE_MISMATCH',reason='DUT signature differs from Spike')
                    elif item['group']=='A' and not info['atomic_retired']:result.update(status='UNKNOWN',reason='No atomic instruction retired')
                    elif result['dut']['returncode']!=0 or '*** SUCCESS ***' not in log:result.update(status='DUT_FAILURE',reason='Harness did not complete normally')
                    else:result.update(status='PASS',reason='Post-reset retirement and complete signature equal Spike')
                else:result.update(status='UNKNOWN',reason='Missing retirement trace')
                cov=d/'logs/round1b/coverage_smoke.dat'
                if result['status']=='PASS' and cov.exists():
                    bins=bridge.read_covergroups(cov)
                    if set(bins)!=set(before):raise ValueError('Coverage universe mismatch')
                    if result['elf_sha256'] in hashes:result['coverage_merge']='DEDUPLICATED_ELF'
                    else:
                        result['new_bins_campaign']=[k for k in bins if bins[k]>0 and cumulative[k]==0]
                        for k in bins:cumulative[k]+=bins[k]
                        valid.append(cov);hashes.add(result['elf_sha256']);result['coverage_merge']='INCLUDED'
                        with (d/'bins.csv').open('w') as f:
                            w=csv.writer(f);w.writerow(['bin','count','status']);w.writerows((k,v,'HIT' if v else 'MISS') for k,v in sorted(bins.items()))
            except Exception as e:result.update(status='INFRA_ERROR',reason=repr(e))
        save(d/'result.json',result);results.append(result);save(O/'results.json',results)
        summary={'completed':len(results),'total':len(items),'statuses':dict(collections.Counter(x['status'] for x in results)),'raw_hit_validated_campaign':sum(v>0 for v in cumulative.values()),'total_bins':len(cumulative),'new_over_historical_round1g':sum(cumulative[k]>0 and before[k]==0 for k in before),'baseline_semantics':'Historical baseline not revalidated in this campaign'}
        save(O/'summary.json',summary)
        with (O/'cumulative_bins.csv').open('w') as f:
            w=csv.writer(f);w.writerow(['covergroup','bin','validated_campaign_hits','status','historical_round1g_hits']);w.writerows((k.split('.')[0],k,v,'HIT' if v else 'MISS',before[k]) for k,v in sorted(cumulative.items()))
        print(json.dumps({'index':i+1,'test':item['name'],'status':result['status'],'atomic':result.get('atomic_retired'),'raw_hit':summary['raw_hit_validated_campaign']},ensure_ascii=False),flush=True)
    merger=Path.home()/'riscv-tools/tools/verilator-v5.052/bin/verilator_coverage'
    if valid:
        call([merger,'--write',O/'validated_merged.dat',*valid],O,O/'native_merge.log',120)
        merged=bridge.read_covergroups(O/'validated_merged.dat')
        if merged!=cumulative:raise RuntimeError('Native merge does not match per-test sums')
    if sha(NATIVE)!=(O/'protected_binary.sha256').read_text().split()[0]:raise RuntimeError('Protected binary changed')
    (O/'COMPLETE').write_text('Sequential campaign complete; see summary.json and results.json\n')
if __name__=='__main__':main()
