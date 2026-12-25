from pathlib import Path
import subprocess, json, re
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027'
r=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
elf=Path.home()/'fusiondv-cva6-integration-v110/experiments/archtest_atomic_01/run/directed_asm_tests/amoadd.w-01.o'
spike=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
with (o/'spike.log').open('w') as f:
    p=subprocess.run([str(spike),'--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei','+signature='+str(o/'spike.signature'),'+signature-granularity=4',str(elf)],stdout=f,stderr=subprocess.STDOUT,timeout=30)
print('spike rc',p.returncode)
sig=o/'spike.signature'; dut=o/'diagnostic_run/dut.signature'
print('signature exact match',sig.exists() and sig.read_text().split()==dut.read_text().split())
run=o/'original_run';run.mkdir(exist_ok=True)
with (o/'original_repro.log').open('w') as f:
    try:
        p=subprocess.run([str(r/'work-ver/Variane_testharness'),'+debug_disable=1',str(elf),'+tohost_addr=80002000'],cwd=run,stdout=f,stderr=subprocess.STDOUT,timeout=15)
        print('original rc',p.returncode)
    except subprocess.TimeoutExpired:
        print('original timeout')
print((o/'original_repro.log').read_text()[-1500:])
trace=(o/'diagnostic_run/trace_rvfi_hart_00.dasm').read_text()
ops=[int(x,16) for x in re.findall(r'^core\s+0:.*?\(0x([a-fA-F0-9]+)\)',trace,re.M)]
print('retired',len(ops),'atomic',sum(x&127==47 for x in ops))
