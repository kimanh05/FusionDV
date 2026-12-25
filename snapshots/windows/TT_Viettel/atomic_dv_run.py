from pathlib import Path
import subprocess,runpy,json,re,hashlib,time,os
c=runpy.run_path(str(Path(__file__).parent/'atomic_arch_campaign.py'),run_name='library');o=c['O'];r=c['R'];call=c['call']
d=o/'dv_focused_run';(d/'logs/round1b').mkdir(parents=True,exist_ok=True)
elf=o/'amo_focused_retry2/asm_test/riscv_amo_focused_test_0.o';asm=elf.with_suffix('.S')
nm=subprocess.check_output(['riscv64-unknown-elf-nm',str(elf)],text=True)
tohost=re.search(r'^([a-f0-9]+) . tohost$',nm,re.M).group(1)
result={'seed':20261026,'asm_sha256':c['sha'](asm),'elf_sha256':c['sha'](elf),'test':'riscv_amo_focused_test','official_test_status':'GENERATOR_ERROR in auxiliary load/store stream, see amo_gen_retry8.log','status':'UNKNOWN'}
result['spike']=call([c['SPIKE'],'--isa='+c['ISA'],'-l','--log-commits',elf],d,d/'spike.log',30)
result['dut']=call([c['HARNESS'],'--seed=20261026','--max-cycles=100000','+debug_disable=1',elf,'+tohost_addr='+tohost,'+time_out=100000'],d,d/'dut.log',60)
trace=d/'trace_rvfi_hart_00.dasm'
if trace.exists():
    info,sig=c['trace_info'](trace,bytearray(),0,0,int(tohost,16));result.update(info)
    # Exact PC/instruction sequence from the ELF entry through tohost completion.
    native=[(int(a,16),int(b,16)) for a,b in re.findall(r'^core\s+0: 0x([a-f0-9]+) \(0x([a-f0-9]+)\)',trace.read_text(),re.M)]
    spike=[(int(a,16),int(b,16)) for a,b in re.findall(r'^core\s+0: 0x([a-f0-9]+) \(0x([a-f0-9]+)\)',(d/'spike.log').read_text(),re.M)]
    def program(seq):
        start=next((i for i,x in enumerate(seq) if x[0]==0x80000000),None)
        return seq[start:] if start is not None else []
    native=program(native);spike=program(spike)
    common=min(len(native),len(spike));diff=next((i for i in range(common) if native[i]!=spike[i]),None)
    result.update(dut_program_retirements=len(native),spike_program_retirements=len(spike),pc_instruction_prefix_match=diff is None and common>0,first_difference=diff)
    result['reason']='PC/instruction comparison alone is insufficient; full architectural state comparison required'
    result['native_trace_sha256']=c['sha'](trace)
c['save'](d/'result.json',result)
print(json.dumps(result,indent=2),flush=True)
