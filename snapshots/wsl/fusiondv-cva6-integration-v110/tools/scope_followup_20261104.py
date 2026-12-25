#!/usr/bin/env python3
"""Wait for current two-worker queue, then retry excluded arch and new tests."""
import importlib.util,json,os,shlex,subprocess,time
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';O=R/'reports/scope_continue_20261104';E=R/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
def module(p,name):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
if __name__=='__main__':
    while not (O/'summary.json').exists():
        time.sleep(5)
    m=module(R/'tools/scope_continue_20261104.py','runner')
    assert json.loads((O/'summary.json').read_text())['full_inventory_attempted']
    subprocess.run(['python3',str(R/'tools/scope_new_tests_20261104.py'),'--run'],check=True)
    start=len(json.loads((O/'inventory.json').read_text()))+len(json.loads((O/'new_test_inventory.json').read_text()));results=[]
    for j,t in enumerate(x for x in json.loads((E/'results.json').read_text()) if x['coverage_merge']!='INCLUDED'):
        d=O/'excluded_arch_retry'/t['name'];d.mkdir(parents=True,exist_ok=True);elf=d/'test.elf'
        assert m.sha(t['source'])==t['source_sha256']
        cmd=['riscv64-unknown-elf-gcc','-march=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei','-mabi=lp64d',*shlex.split(t['gcc_opts']),'-T',str(C/'verif/tests/riscv-arch-test/riscv-target/spike/link.ld'),t['source'],'-o',str(elf)]
        cp=d/'compile_result.json'
        if cp.exists():compile=json.loads(cp.read_text())
        else:compile=m.call(cmd,d,'compile.log');m.save(cp,compile)
        if compile['returncode']:
            x=dict(name=t['name'],index=start+j,origin='POST_E0_ARCH_RETRY',historical_status=t['status'],compile=compile,validation='BUILD_ERROR',dut_completion=False,coverage_eligible=False,validated_eligible=False)
        else:
            row=dict(name=t['name'],origin='POST_E0_ARCH_RETRY',signature_validation=True,elf=str(elf),elf_sha256=m.sha(elf),historical_status=t['status'],compile=compile)
            x=m.run((start+j,row))
        results.append(x);m.save(O/'excluded_arch_retry_results.json',results)
    subprocess.run(['python3',str(R/'tools/scope_finalize_20261104.py')],check=True)
