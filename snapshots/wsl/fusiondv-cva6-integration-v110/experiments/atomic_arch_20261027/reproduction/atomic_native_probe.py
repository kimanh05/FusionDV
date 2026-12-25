from pathlib import Path
import subprocess, time
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027'
r=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
elf=Path.home()/'fusiondv-cva6-integration-v110/experiments/archtest_atomic_01/run/directed_asm_tests/amoadd.w-01.o'
run=o/'native_probe';(run/'logs/round1b').mkdir(parents=True,exist_ok=True)
t=time.monotonic()
with (run/'dut.log').open('w') as f:
    try:
        p=subprocess.run([str(r/'work-ver-cov/Variane_testharness'),'--max-cycles=20000','+debug_disable=1',str(elf),'+tohost_addr=80002000'],cwd=run,stdout=f,stderr=subprocess.STDOUT,timeout=45)
        print('native rc',p.returncode,flush=True)
    except subprocess.TimeoutExpired:print('native timeout',flush=True)
print('seconds',time.monotonic()-t,flush=True)
print((run/'dut.log').read_text()[-1500:],flush=True)
print([(x.name,x.stat().st_size) for x in run.rglob('*') if x.is_file()],flush=True)
