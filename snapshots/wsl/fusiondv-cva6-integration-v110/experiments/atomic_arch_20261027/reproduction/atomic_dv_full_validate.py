from pathlib import Path
import runpy,struct,subprocess,os,json,re,hashlib,sys
c=runpy.run_path(str(Path(__file__).parent/'atomic_arch_campaign.py'),run_name='lib');o=c['O'];call=c['call'];save=c['save'];sha=c['sha']
single='--single' in sys.argv
d=o/('dv_single_run' if single else 'dv_full_run');(d/'logs/round1b').mkdir(parents=True,exist_ok=True)
original=o/('amo_single/asm_test/riscv_amo_single_program_test_0.o' if single else 'amo_full_constrained/asm_test/riscv_amo_test_0.o');asm=original.with_suffix('.S');data=original.read_bytes()
shoff=struct.unpack_from('<Q',data,40)[0];size,count,strings=struct.unpack_from('<HHH',data,58)
headers=[struct.unpack_from('<IIQQQQIIQQ',data,shoff+i*size) for i in range(count)]
shstr=headers[strings];names=data[shstr[4]:shstr[4]+shstr[5]]
sections=[]
for h in headers:
    name=names[h[0]:].split(b'\0',1)[0].decode()
    if h[2]&3==3 and h[5] and name not in ('.tohost','.fromhost'):sections.append({'section':name,'address':h[3],'size':h[5]})
a=min(x['address'] for x in sections);b=max(x['address']+x['size'] for x in sections)
if b-a>0x1000000:raise RuntimeError('Unexpected data snapshot span')
elf=d/'test_signature_symbols.elf'
subprocess.run(['riscv64-unknown-elf-objcopy','--add-symbol',f'begin_signature=0x{a:x},global','--add-symbol',f'end_signature=0x{b:x},global',str(original),str(elf)],check=True)
def loaded(p):
    x=p.read_bytes();offset=struct.unpack_from('<Q',x,32)[0];step,num=struct.unpack_from('<HH',x,54);parts=[]
    for i in range(num):
        typ,flags,off,vaddr,paddr,filesz,memsz,align=struct.unpack_from('<IIQQQQQQ',x,offset+i*step)
        if typ==1:parts.append((paddr,filesz,memsz,hashlib.sha256(x[off:off+filesz]).hexdigest()))
    return parts
if loaded(original)!=loaded(elf):raise RuntimeError('Adding symbols changed loadable memory')
symbols,_=c['elf_info'](elf);tohost=symbols['tohost']
result={'test':'riscv_amo_test','configuration':'rv64imafdc, pyflow, disable_compressed_instr=1, boot_mode=m, no_csr_instr=1, 5 subprograms','seed':20261026,'asm_sha256':sha(asm),'original_elf_sha256':sha(original),'executed_elf_sha256':sha(elf),'loadable_segments_unchanged':True,'signature_note':'Only absolute symbol-table entries added to ELF. Compared entire writable data/stack sections; no instruction or loaded data changed.','signature_sections':sections,'signature_begin':hex(a),'signature_end':hex(b),'status':'UNKNOWN','coverage_merge':'EXCLUDED'}
if single:result.update(test='riscv_amo_single_program_test',configuration='rv64imafdc, pyflow, disable_compressed_instr=1, boot_mode=m, no_csr_instr=1, no subprograms; instruction-count upper bound 5000')
result['reference']=call([c['SPIKE'],'--isa='+c['ISA'],'-l','--log-commits','+signature='+str(d/'spike.signature'),'+signature-granularity=4',elf],d,d/'spike.log',60)
result['dut']=call([c['HARNESS'],'--seed=20261026','--max-cycles=1000000','+debug_disable=1',elf,'+tohost_addr='+format(tohost,'x'),'+time_out=1000000'],d,d/'dut.log',120,env={**os.environ,'SIG_START':hex(a),'SIG_END':hex(b)})
trace=d/'trace_rvfi_hart_00.dasm'
if trace.exists():
    info,_=c['trace_info'](trace,bytearray(b-a),a,b,tohost);result.update(info);result['trace_sha256']=sha(trace)
if (d/'dut.signature').exists() and (d/'spike.signature').exists():
    dut=(d/'dut.signature').read_text().split();ref=(d/'spike.signature').read_text().split();result['signature_match']=dut==ref
    result['signature_differences']=[{'word':i,'dut':x,'spike':y} for i,(x,y) in enumerate(zip(dut,ref)) if x!=y][:20]
log=(d/'dut.log').read_text();result['observed_deviations']=sorted(set(re.findall(r'\[CVA6_COV\]\[DEVIATION\] (DEV_\w+) #',log)))
if result['observed_deviations']:result.update(status='BUG_OBSERVED',reason='Native monitor reports '+', '.join(result['observed_deviations'])+'; no waiver or coverage merge')
elif result['dut']['returncode'] or result['reference']['returncode']:result.update(status='INCOMPLETE',reason='DUT or reference did not complete')
elif result.get('signature_match') is True and result.get('lr_retired',0)>0 and result.get('sc_retired',0)>0:result.update(status='PASS_DATA_SIGNATURE',reason='Full writable-memory snapshot matches Spike; Atomic/LR/SC retire confirmed')
else:result.update(status='SIGNATURE_MISMATCH',reason='Writable-memory snapshot differs from Spike')
save(d/'result.json',result)
print(json.dumps({k:result.get(k) for k in ('status','atomic_retired','lr_retired','sc_retired','signature_match','observed_deviations','signature_differences')},indent=2),flush=True)
