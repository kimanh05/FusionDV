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
PATTERNS = (0, 1, 2, 0x80000000, 0xffffffff)


def assembly():
    lines = ['.option norvc', '.section .text.init,"ax",@progbits', '.globl _start', '_start:',
             ' la t0, fail', ' csrw mtvec, t0']
    for value in PATTERNS:
        lines += [f' li t0, {value}', ' csrw 0x7c3, t0', ' csrr t1, 0x7c3', ' bne t0, t1, fail']
    lines += [' csrr t1, 0x7c4', ' srli t1, t1, 33', ' bnez t1, fail']
    return '\n'.join(lines) + '\n' + template.FOOTER


def admission(hits, result, *, sampling_review=False, selfcheck_review=False, mismatch_review=False):
    """Fail closed; review flags are offline evidence adjudication, never inferred from completion."""
    raw = sorted(set(hits))
    scoped = result.get('gate') == 'PASS_SCOPED'
    failures = {k: v for k, v in result.get('oracle', {}).items()
                if (v.get('status') if isinstance(v, dict) else v) == 'FAIL'}
    accepted = (result.get('dut_completed') is True and sampling_review is True
                and selfcheck_review is True and mismatch_review is True)
    return dict(raw=raw, run_gate_observed=raw if scoped else [],
                plan_admitted_observed=raw if accepted else [],
                status='REVIEWED' if accepted else 'PENDING_REVIEW', checker_failures=failures,
                note='Run gate and self-check admission are independent; no baseline promotion.')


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
    campaign.save(out/'summary.json', dict(result=result, credit_delta=delta,
        sidecar=admission(set(counts) & scope, result), observed_union=sorted(obs), validated_union=sorted(val),
        seconds=time.monotonic()-started, child_maxrss_kib=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,
        agent_calls=0, attempts=1, baseline_qualified_observed='UNKNOWN',
        policy='raw historical union is not a PASS-qualified baseline'))

if __name__ == '__main__':
    main()
