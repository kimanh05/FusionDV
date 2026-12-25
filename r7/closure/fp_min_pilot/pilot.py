"""Isolated directed CSR pilot; execution requires explicit --live."""
import argparse
import fcntl
import json
import resource
import sys
import time
from pathlib import Path
from types import SimpleNamespace
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'fusiondv-cva6-integration-v110/tools'))
import cva6_campaign_wt as campaign
import cva6_wt_directed_fp as template
import fusiondv_checkpoints as checkpoints
import struct
sys.path.insert(0,str(ROOT/'r7/target_registry'))
import build as registry
TARGET='cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_min_in_range'
ROUNDING='RTZ'
OPERAND=struct.unpack('>Q',struct.pack('>d',-2147483648.25))[0]


def binding():
    data=registry.load(ROOT/'r7/target_registry/v1/registry.json')
    row=next(r for r in data['targets'] if r['bin_id']==TARGET)
    if row['observed'] or row['scope_status'] not in ('UNRESOLVED','HOLD_KNOWN_ISSUE_REVIEW'):
        raise ValueError('Target baseline/scope changed; review required')
    return dict(row, pilot_review='Conditional KI-FCVT-NV probe: nonintegral source RTZ; no waiver; fail on any mismatch', capability='PREPARED_NOT_LIVE_VERIFIED')


def plan():
    return template.validate_stimulus(TARGET,dict(instruction='fcvt.w.d',cases=[dict(
        operand=hex(OPERAND),boxed=True,rm=ROUNDING,frm='RNE')]))


def assembly():
    binding()
    return f""".option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li a0, 0
 li t3, 0
 la t0, unexpected_trap
 csrw mtvec, t0
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 li a7, {OPERAND:#x}
 fmv.d.x fa5, a7
 fcvt.w.d a0, fa5, {ROUNDING.lower()}
 csrr t3, fflags
 li t2, 0xffffffff80000000
 bne a0, t2, result_mismatch
 li t2, 1
 bne t3, t2, fflags_mismatch
 li s0, 0
 j diagnostic
result_mismatch:
 li s0, 1
 j diagnostic
fflags_mismatch:
 li s0, 2
 j diagnostic
.balign 4
unexpected_trap:
 li s0, 3
diagnostic:
 csrr s1, mcause
 csrr s2, mepc
 csrr s3, mtval
 la t5, diagnostic_signature
 sd a0, 0(t5)
 sd t3, 8(t5)
 sd s1, 16(t5)
 sd s2, 24(t5)
 sd s3, 32(t5)
 sd s0, 40(t5)
 li t4, 1
 beqz s0, finish
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
.balign 8
diagnostic_signature: .zero 48
"""


def collect_diagnostics(out, result):
    # Retain unmodified trace evidence even when common replay withholds counts.
    evidence={}
    for name in ('trace_rvfi_hart_00.dasm','cov_commit_hart_0.log'):
        path=out/name
        if path.exists():
            evidence[name]=dict(sha256=campaign.sha(path), path=str(path),
                records=path.read_text(errors='replace').splitlines())
    status='DUT_FAIL' if result.get('dut_status')=='EXITED' and result.get('dut_returncode') else (
        'DUT_INCOMPLETE' if not result.get('dut_completed') else 'DUT_COMPLETED_GATE_REVIEW')
    return dict(status=status,signature_layout=['actual_result','actual_fflags','mcause','mepc','mtval','failure_branch'],
        branch_codes={'0':'CHECKS_PASS','1':'RESULT_MISMATCH','2':'FFLAGS_MISMATCH','3':'UNEXPECTED_TRAP'},
        evidence=evidence, note='Signature stores are in RVFI/commit traces; trap CSRs on nontrap paths may retain prior values.')


def admission(hits,result):
    required=('COMMIT_FLOW','GPR_RESULT','STORE_MEM','FFLAGS')
    classes=result.get('oracle',{})
    checks=all(classes.get(k,{}).get('status')=='PASS' for k in required)
    fail=any(v.get('status')=='FAIL' for v in classes.values())
    ok=(result.get('gate')=='PASS_SCOPED' and not result.get('gate_blockers') and checks and not fail
        and result.get('dut_completed') is True and result.get('dut_returncode')==0
        and result.get('spike_returncode')==0 and result.get('dut_status')=='EXITED'
        and result.get('spike_status')=='EXITED' and result.get('first_tohost')==[1,1] and TARGET in hits)
    return dict(raw=sorted(hits),run_gate_observed=sorted(hits) if result.get('gate')=='PASS_SCOPED' else [],
        plan_admitted_observed=[],target_checks_pass=ok,status='SAMPLING_REVIEW_REQUIRED' if ok else 'WITHHELD',
        note='Target-specific native HIT and selfcheck; trace sampling review required before plan admission')


def exit_status(sidecar):
    return 2 # No automatic admission before reviewing live sampling evidence.


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--live', action='store_true')
    parser.add_argument('--profile', choices=['original','inward_rdn','inward_rne'], default='original')
    args = parser.parse_args()
    global OPERAND, ROUNDING
    if args.profile != 'original':
        OPERAND=struct.unpack('>Q',struct.pack('>d',-2147483647.75))[0]
        ROUNDING='RDN' if args.profile=='inward_rdn' else 'RNE'
    expected=template.expected(plan(),plan()['cases'][0])
    if expected != (0xffffffff80000000,1):
        raise ValueError('Independent reference rejects expected values')
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    campaign.save(out/'stimulus.json',dict(profile=args.profile,operand=hex(OPERAND),rounding=ROUNDING,expected_result=hex(expected[0]),expected_flags=expected[1]))
    (out / 'program.S').write_text(assembly())
    (out / 'link.ld').write_text(template.LINK)
    if not args.live:
        return
    lock = (ROOT / 'r7/closure/fp_min_pilot/live.lock').open('a')
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    mem = {line.split(':')[0]: int(line.split()[1]) for line in Path('/proc/meminfo').read_text().splitlines()}
    campaign.save(out / 'memory_before.json', mem)
    if mem['MemAvailable'] < 2_500_000 or mem['SwapFree'] < 1_000_000:
        raise RuntimeError('Insufficient RAM/swap headroom')
    resource.setrlimit(resource.RLIMIT_AS, (2 * 1024**3, 2 * 1024**3))
    campaign.save(out/'target_binding.json', binding())
    started = time.monotonic()
    keys, scope, obs, val = checkpoints.r7()
    elf = out / 'program.elf'
    command = [template.preflight(), '-march=rv64imafd_zicsr', '-mabi=lp64', '-nostdlib', '-nostartfiles',
               '-Wl,--no-relax', '-Wl,--build-id=none', '-T', str(out/'link.ld'), str(out/'program.S'), '-o', str(elf)]
    code, state = campaign.runner.run_bounded(command, out, out/'compile.log', 15)
    if code or state != 'EXITED':
        raise RuntimeError('Compile failed; see compile.log')
    manifest = campaign.generators.elf_check(elf, campaign.DATA)
    campaign.save(out/'elf_manifest.json', manifest)
    result, hits, counts = campaign.replay(out, elf, manifest['tohost'],
        SimpleNamespace(timeout=30, max_cycles=200000), keys, 'DIRECTED_FP_MIN_REVIEW')
    campaign.save(out/'diagnostics.json', collect_diagnostics(out,result))
    delta = campaign.credit_bins(scope, obs, val, counts, result.get('gate') == 'PASS_SCOPED', result.get('oracle', {}))
    sidecar = admission(set(counts) & scope, result)
    campaign.save(out/'summary.json', dict(result=result, credit_delta=delta,
        sidecar=sidecar, observed_union=sorted(obs), validated_union=sorted(val),
        seconds=time.monotonic()-started, child_maxrss_kib=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,
        agent_calls=0, attempts=1, baseline_qualified_observed='UNKNOWN',
        policy='raw historical union is not a PASS-qualified baseline'))

    return exit_status(sidecar)

if __name__ == '__main__':
    sys.exit(main())
