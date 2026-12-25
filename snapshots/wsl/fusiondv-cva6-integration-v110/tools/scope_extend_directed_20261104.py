#!/usr/bin/env python3
"""Replay archived E1 directed inventory plus an independent pmpcfg2 reset-read test."""
import concurrent.futures,importlib.util,json,subprocess
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';O=R/'reports/scope_continue_20261104';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
s=importlib.util.spec_from_file_location('runner',R/'tools/scope_continue_20261104.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
def main():
    assert (O/'excluded_arch_retry_results.json').exists(),'Finish previous pool first'
    seen={t['elf_sha256'] for t in m.load(O/'inventory.json')};inventory=[];audit=[]
    for p in sorted((R/'experiments/e1_python_directed').glob('E1_*/summary.json')):
        for t in m.load(p).get('results',[]):
            cmd=t.get('gcc_command',[]);elf=Path(cmd[cmd.index('-o')+1]) if '-o' in cmd else p.parent/t['test']/(t['test']+'.elf')
            record=dict(summary=str(p),test=t['test'],historical_status=t['status'],elf=str(elf))
            if not elf.is_file():record['disposition']='NO_BUILT_ELF_REVIEW_BUILD_LOG'
            else:
                h=m.sha(elf);record['elf_sha256']=h
                if h in seen:record['disposition']='DUPLICATE_ELF_NOT_COUNTED'
                else:
                    sy=m.symbols(elf)
                    if 'tohost' not in sy:record['disposition']='NO_TOHOST_REQUIRES_HARNESS'
                    else:
                        seen.add(h);record['disposition']='INCLUDED_FRESH_REPLAY'
                        original=t.get('spike_command',[str(m.SPIKE),'--isa=rv64gc',str(elf)])
                        assert original[0]==str(m.SPIKE) and original[-1]==str(elf)
                        inventory.append(dict(origin='POST_E0_DIRECTED',directed_family='ARCHIVED_E1',name=t['test'],elf=str(elf),elf_sha256=h,spike_command=[original[0],'-l','--log-commits']+original[1:],simulator=str(O/'harness/Variane_native_signature'),historical_status=t['status'],source_summary=str(p)))
            audit.append(record)
    for elf in sorted((C/'tests/round1').glob('*.elf')):
        h=m.sha(elf)
        if h in seen:continue
        if 'tohost' not in m.symbols(elf):continue
        seen.add(h);inventory.append(dict(origin='POST_E0_DIRECTED',directed_family='CVA6_ROUND1_SMOKE',name=elf.stem,elf=str(elf),elf_sha256=h,spike_command=[str(m.SPIKE),'-l','--log-commits','--isa=rv64gc',str(elf)],simulator=str(O/'harness/Variane_native_signature')))
    m.save(O/'E1_directed_inventory_audit.json',audit);m.save(O/'E1_directed_inventory.json',inventory)
    print('Additional archived directed distinct ELFs:',len(inventory),flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:results=list(pool.map(m.run,enumerate(inventory,1000)))
    m.save(O/'E1_directed_results.json',results)
    # Preserve failing full write/readback test; independently validate reset read only.
    d=R/'tests/manual_directed/post_e0_scope_20261104';src=d/'pmpcfg2_reset_read.S'
    text='''.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  la t0,fail
  csrw mtvec,t0
  csrr t0,pmpcfg2
  bnez t0,fail
  li a0,1
  j finish
fail: li a0,3
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
'''
    src.write_text(text);elf=d/'pmpcfg2_reset_read.elf';cmd=['riscv64-unknown-elf-gcc','-march=rv64imafdc_zicsr_zifencei','-mabi=lp64d','-mcmodel=medany','-fno-pic','-no-pie','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--build-id=none','-T',str(d/'test.ld'),str(src),'-o',str(elf)]
    subprocess.run(cmd,check=True);m.save(d/'pmpcfg2_reset_read_compile.json',cmd)
    t=dict(origin='POST_E0_DIRECTED',name='NEW_pmpcfg2_reset_read',new_post_E0=True,elf=str(elf),elf_sha256=m.sha(elf),spike_command=[str(m.SPIKE),'-l','--log-commits','--isa=rv64gc',str(elf)],simulator=str(O/'harness/Variane_native_signature'),scope='Reset read=0 only; full write/read mismatch retained in independent test332')
    m.save(O/'additional_new_test_result.json',m.run((800,t)))
    subprocess.run(['python3',str(R/'tools/scope_finalize_20261104.py')],check=True)
if __name__=='__main__':main()
