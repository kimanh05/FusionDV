#!/usr/bin/env python3
"""Compile post-E0 tests; run only after main pool finishes (two-process cap)."""
import hashlib, importlib.util, json, shutil, subprocess
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';O=R/'reports/scope_continue_20261104';D=R/'tests/manual_directed/post_e0_scope_20261104'
D.mkdir(parents=True,exist_ok=True)
tests={
'pmpcfg2_zero_readback':r'''/* Post-E0: NR_PMP=8 still exposes pmpcfg2; absent entries read zero. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  la t0,fail
  csrw mtvec,t0
  csrr t0,pmpcfg2
  bnez t0,fail
  li t1,-1
  csrw pmpcfg2,t1
  csrr t0,pmpcfg2
  bnez t0,fail
  csrs pmpcfg2,t1
  csrr t0,pmpcfg2
  bnez t0,fail
  csrc pmpcfg2,t1
  csrr t0,pmpcfg2
  bnez t0,fail
  li a0,1
  j finish
fail:
  li a0,3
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
''',
'compressed_legal_corners':r'''/* Post-E0 legal C immediate/register crosses, independent of E0 frozen inputs. */
.section .text.init,"ax",@progbits
.option norelax
.option norvc
.globl _start
_start:
  la t0,fail
  csrw mtvec,t0
  la sp,scratch
  mv s1,sp
.option rvc
  c.addi16sp sp,-512
  c.addi16sp sp,496
  c.addi16sp sp,16
.option norvc
  bne sp,s1,fail
.option rvc
  c.addi4spn s0,sp,4
  c.addi4spn s0,sp,1020
  c.li s0,-32
  c.li s0,31
  c.addi s0,-32
  c.addiw s0,-32
  c.andi s0,-32
  c.lui s0,0xfffe0
  c.slli s0,63
  c.srli s0,63
  c.srai s0,63
.option norvc
  la t0,scratch
  mv sp,t0
  mv s0,t0
  li s1,0x1234
.option rvc
  c.sd s1,0(s0)
  c.ld a0,0(s0)
  c.sw s1,8(s0)
  c.lw a1,8(s0)
  c.sdsp s1,16(sp)
  c.ldsp a2,16(sp)
  c.swsp s1,24(sp)
  c.lwsp a3,24(sp)
.option norvc
  bne a0,s1,fail
  bne a1,s1,fail
  bne a2,s1,fail
  bne a3,s1,fail
  li a0,1
  j finish
fail: li a0,3
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .data,"aw",@progbits
.balign 1024
.zero 512
scratch: .zero 2048
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
'''}
ld=R/'tests/manual_directed/pmp_directed/test.ld';shutil.copy2(ld,D/'test.ld');inventory=[]
spike=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
for name,src in tests.items():
    p=D/(name+'.S')
    p.write_text(src)
    elf=D/(name+'.elf');cmd=['riscv64-unknown-elf-gcc','-march=rv64imafdc_zicsr_zifencei','-mabi=lp64d','-mcmodel=medany','-fno-pic','-no-pie','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--build-id=none','-T',str(D/'test.ld'),str(p),'-o',str(elf)]
    subprocess.run(cmd,check=True);(D/(name+'_compile.json')).write_text(json.dumps(cmd,indent=2))
    opts=['--isa=rv64gc']
    if name.startswith('pmp'):opts+=['--param','/top/core/0/pmpregions_max:uint64_t=8','--param','/top/core/0/pmpregions_writable:uint64_t=8','--param','/top/core/0/pmp_granularity:uint64_t=8']
    inventory.append(dict(origin='POST_E0_DIRECTED',name='NEW_'+name,elf=str(elf),elf_sha256=hashlib.sha256(elf.read_bytes()).hexdigest(),spike_command=[str(spike),'-l','--log-commits']+opts+[str(elf)],new_post_E0=True))
(O/'new_test_inventory.json').write_text(json.dumps(inventory,indent=2))
print('Compiled',len(inventory),'new post-E0 tests')
if __name__=='__main__':
    import sys
    if '--run' in sys.argv:
        s=importlib.util.spec_from_file_location('runner',R/'tools/scope_continue_20261104.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
        base=len(json.loads((O/'inventory.json').read_text()))
        results=[m.run((base+i,t)) for i,t in enumerate(inventory)];m.save(O/'new_test_results.json',results)
