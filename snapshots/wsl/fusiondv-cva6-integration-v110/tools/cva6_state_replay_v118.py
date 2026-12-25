"""Standalone witness-derived ELF/RTL audit; never an agent-qualified STATE run."""
import argparse, importlib.util, json, re, shlex, subprocess, fcntl
from pathlib import Path
import cva6_state_bmc_v118 as bmc

def operands(vcd):
    ids={}; values={}
    for line in vcd.splitlines():
        fields=line.split()
        if len(fields)>4 and fields[0]=='$var' and fields[4] in ('operand_a','operand_b'):
            ids[fields[3]]=fields[4]
        if line.startswith('b') and len(fields)==2 and fields[1] in ids:
            value=int(fields[0][1:],2); name=ids[fields[1]]
            if name in values and values[name]!=value: raise ValueError('unstable witness operand')
            values[name]=value
    if set(values)!={'operand_a','operand_b'}: raise ValueError('missing operands')
    a,b=values['operand_a'],values['operand_b']
    if not (16<=a<=255 and 2<=b<=15 and a//b): raise ValueError('operand outside formal domain')
    return a,b

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--formal-result',type=Path,required=True)
    ap.add_argument('--execute',action='store_true')
    args=ap.parse_args(); bmc.preflight()
    evidence=json.loads(args.formal_result.read_text()); base=args.formal_result.resolve().parent
    if evidence.get('formal_status')!='UNIT_COVER_REACHED' or evidence.get('profile_sha256')!=bmc.sha(bmc.PROFILE):
        raise ValueError('unverified or stale formal result')
    for path,digest in evidence['artifacts'].items():
        if Path(path).resolve().parent!=base or bmc.sha(path)!=digest: raise ValueError('formal artifact mismatch')
    a,b=operands((base/'witness.vcd').read_text())
    out=base/'replay'; out.mkdir(exist_ok=False)
    source=f""".section .text.init
.globl _start
_start:
  li t0, {a}
  li t1, {b}
  divu t2, t0, t1
  li t3, {a//b}
  bne t2, t3, fail
  li t4, 1
  j finish
fail:
  li t4, 3
finish:
  la t5, tohost
  sd t4, 0(t5)
  fence
1: j 1b
.section .tohost,\"aw\",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""
    (out/'program.S').write_text(source)
    (out/'link.ld').write_text('OUTPUT_ARCH(riscv)\nENTRY(_start)\nSECTIONS { . = 0x80000000; .text : { *(.text.init) *(.text*) } . = 0x80001000; .tohost : { *(.tohost) } }\n')
    bmc.run(['/usr/bin/riscv64-unknown-elf-gcc','-march=rv64im','-mabi=lp64','-nostdlib','-nostartfiles','-Wl,--no-relax','-T',str(out/'link.ld'),str(out/'program.S'),'-o',str(out/'program.elf')],out,'compile.log',30)
    bmc.run(['/usr/bin/riscv64-unknown-elf-objdump','-d',str(out/'program.elf')],out,'disassembly.log',15)
    cva6=Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
    binary=cva6/'work-ver-cov/Variane_testharness'
    baseline=cva6/'logs/round1g/coverage_round1g_merged.dat'
    official='7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba'
    if bmc.sha(baseline)!=official: raise ValueError('official baseline drift')
    result=dict(status='ELF_READY',operand_a=a,operand_b=b,expected_quotient=a//b,
        witness_to_dut='NOT_PROVEN',execution_ready=False,agent_gain='NOT_MEASURED',
        coverage_merge='NOT_RUN',architectural_equivalence='NOT_CHECKED',candidate_bins=[],
        formal_result_sha256=bmc.sha(args.formal_result),inputs={str(p):bmc.sha(p) for p in (binary,baseline,out/'program.elf',Path(__file__))})
    if args.execute:
        # Relative simulator outputs go only into this fresh sandbox directory.
        (out/'logs/round1b').mkdir(parents=True)
        command=[str(binary),'--max-cycles=30000',str(out/'program.elf'),'+tohost_addr=0x80001000']
        with (cva6/'.fusiondv-dut-worker.lock').open('a') as lock:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            bmc.run(['timeout','-k','5s','120s','script','-q','-e','-c',shlex.join(command),'/dev/null'],out,'dut.log',140)
        log=(out/'dut.log').read_text(errors='replace')
        if not re.search(r'\*\*\* SUCCESS \*\*\* \(tohost = 0\)',log): raise ValueError('DUT completion unproven')
        isolated=out/'logs/round1b/coverage_smoke.dat'
        if not isolated.is_file(): raise ValueError('isolated coverage missing')
        spec=importlib.util.spec_from_file_location('bridge',cva6/'tests/round1e/cva6_verilator_bridge.py')
        bridge=importlib.util.module_from_spec(spec);spec.loader.exec_module(bridge)
        old,new=bridge.read_covergroups(baseline),bridge.read_covergroups(isolated)
        if old.keys()!=new.keys() or bridge.fingerprint(new)!='cva6_cov_8006298144a3ce6c': raise ValueError('coverage universe mismatch')
        result.update(status='DUT_COMPLETED_CANDIDATE_AUDIT',coverage_sha256=bmc.sha(isolated),isolated_hit=sum(v>0 for v in new.values()),
            candidate_bins=sorted(k for k in old if old[k]==0 and new[k]>0),
            limitation='ELF quotient self-check completed. No internal full-core serdiv state trace; not agent/ledger qualified.')
    if bmc.sha(baseline)!=official: raise ValueError('baseline changed')
    result['artifacts']={str(p):bmc.sha(p) for p in out.rglob('*') if p.is_file()}
    (out/'result.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(dict(output=str(out),**result),indent=2))
    return 0
if __name__=='__main__': raise SystemExit(main())
