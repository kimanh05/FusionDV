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
# Deliberately narrow executable allowlist, not a full architectural CSR map.
CSR_ALLOWLIST = {0x305: 'mtvec: trap-to-fail setup', 0x340: 'mscratch: M-mode storage self-check'}
PATTERNS = (0, 1, 0xffffffffffffffff, 0x8000000000000000)


def require_csr(address):
    if type(address) is not int or address not in CSR_ALLOWLIST:
        raise ValueError(f'CSR outside executable verification scope: {address!r}')


def assembly(csr=0x340):
    require_csr(csr)
    if csr != 0x340:
        raise ValueError('Only mscratch has an implemented storage contract')
    lines = ['.option norvc', '.section .text.init,"ax",@progbits', '.globl _start', '_start:',
             ' la t0, fail', ' csrw mtvec, t0']
    for value in PATTERNS:
        lines += [f' li t0, {value}', ' csrw 0x340, t0', ' csrr t1, 0x340', ' bne t0, t1, fail']
    return '\n'.join(lines) + '\n' + template.FOOTER


def admission(hits, result):
    """No manual boolean waiver. Sampling admission needs a future evidence checker."""
    raw = sorted(set(hits))
    scoped = result.get('gate') == 'PASS_SCOPED'
    classes = result.get('oracle', {})
    failures = {k: v for k, v in classes.items()
                if (v.get('status') if isinstance(v, dict) else v) == 'FAIL'}
    checks = ('COMMIT_FLOW', 'GPR_RESULT', 'STORE_MEM', 'CSR_STATE')
    required_pass = all(isinstance(classes.get(k), dict) and classes[k].get('status') == 'PASS' for k in checks)
    completed = (result.get('dut_completed') is True and result.get('dut_returncode') == 0
                 and result.get('dut_status') == 'EXITED' and result.get('spike_returncode') == 0
                 and result.get('spike_status') == 'EXITED' and result.get('first_tohost') == [1, 1])
    architectural_pass = completed and scoped and required_pass and not failures and not result.get('gate_blockers')
    return dict(raw=raw, run_gate_observed=raw if scoped else [], plan_admitted_observed=[],
                testcase_status='CHECKS_PASS_ADMISSION_PENDING' if architectural_pass else 'FAIL_OR_INCOMPLETE',
                status='WITHHELD', checker_failures=failures,
                note='No per-target sampling evidence checker yet; never promote incidental raw hits.')


def exit_status(sidecar):
    return 0 if sidecar.get('status') == 'PASS' and sidecar.get('testcase_status') == 'PASS' else 2


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--live', action='store_true')
    args = parser.parse_args()
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    (out / 'program.S').write_text(assembly())
    (out / 'link.ld').write_text(template.LINK)
    if not args.live:
        return
    lock = (ROOT / 'r7/closure/csr_pilot/live.lock').open('a')
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    mem = {line.split(':')[0]: int(line.split()[1]) for line in Path('/proc/meminfo').read_text().splitlines()}
    campaign.save(out / 'memory_before.json', mem)
    if mem['MemAvailable'] < 2_500_000 or mem['SwapFree'] < 1_000_000:
        raise RuntimeError('Insufficient RAM/swap headroom')
    resource.setrlimit(resource.RLIMIT_AS, (2 * 1024**3, 2 * 1024**3))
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
        SimpleNamespace(timeout=30, max_cycles=200000), keys, 'DIRECTED_CSR_REVIEW')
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
