#!/usr/bin/env python3
"""One isolated CVA6 DUT invocation; never merges coverage."""
import argparse
import fcntl
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import signal
import subprocess
import time
import uuid
import cva6_deviation as deviation

EXPECTED_ELF = '05cbed20b214accc87f940607c3608d64c2f35034b4162c016e2e226ec43916c'
UNIVERSE = 'cva6_cov_8006298144a3ce6c'
TARGET = 'cg_m_ext.cp_operand_corner.max_signed'

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def classify(rc, log):
    if rc in (124, 137):
        return 'TIMEOUT'
    if rc != 0:
        return 'DUT_ERROR'
    if not re.search(r'\*\*\* SUCCESS \*\*\* \(tohost = 0\)', log):
        return 'COMPLETION_UNPROVEN'
    return 'DUT_COMPLETED'

def compare(bridge, baseline, isolated):
    b, a = bridge.read_covergroups(baseline), bridge.read_covergroups(isolated)
    if b.keys() != a.keys() or bridge.fingerprint(a) != UNIVERSE:
        raise ValueError('coverage universe mismatch')
    return dict(bin_universe=UNIVERSE, isolated_hit=sum(v > 0 for v in a.values()),
                total=len(a), baseline_hit=sum(v > 0 for v in b.values()),
                newly_hit=sorted(k for k in b if b[k] == 0 and a[k] > 0),
                baseline_hits_absent_in_isolated=sorted(k for k in b if b[k] > 0 and a[k] == 0),
                target=dict(id=TARGET, baseline=b[TARGET], isolated=a[TARGET]),
                interpretation='Isolated comparison; absent baseline hits are not cumulative regressions. No merge.')

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--fusion', type=Path, default=Path('/home/kiman/fusiondv-cva6-integration-v110'))
    ap.add_argument('--cva6', type=Path, default=Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0'))
    ap.add_argument('--runner', type=Path, required=True)
    ap.add_argument('--round', required=True)
    mode = ap.add_mutually_exclusive_group()
    mode.add_argument('--execute', action='store_true')
    mode.add_argument('--dry-run', action='store_true')
    ap.add_argument('--timeout', type=int, default=120)
    ap.add_argument('--max-cycles', type=int, default=30000)
    args = ap.parse_args()
    if not 1 <= args.timeout <= 180 or not 1 <= args.max_cycles <= 30000:
        ap.error('timeout must be 1..180; max-cycles must be 1..30000')
    if not re.fullmatch(r'round[0-9]+[a-z][a-z0-9_-]*',args.round): ap.error('invalid round')
    fusion, cva6 = args.fusion.resolve(), args.cva6.resolve()
    runner = (args.runner or fusion / 'experiments/cva6_closure/round1h/runner-20261023T102204-e074a1a18d').resolve()
    out = fusion / 'experiments/cva6_closure' / args.round / ('dut-v116-' + time.strftime('%Y%m%dT%H%M%SZ', time.gmtime()) + '-' + uuid.uuid4().hex[:12])
    out.mkdir(parents=True, exist_ok=False)
    result = dict(schema='fusiondv.dut_worker.adapter.v1.16', mode='EXECUTE' if args.execute else 'DRY_RUN', status='INPUT_ERROR',
                  dut_completion='NOT_RUN', architectural_equivalence='NOT_CHECKED', coverage_merge='NOT_RUN',
                  agent_gain='NOT_MEASURED', round=args.round, output=str(out), official_baseline='506/2275')
    try:
        elf = runner / 'generated/program.elf'
        baseline = cva6 / 'logs/round1g/coverage_round1g_merged.dat'
        binary = cva6 / 'work-ver-cov/Variane_testharness'
        shared = cva6 / 'logs/round1b/coverage_smoke.dat'
        bridge_path = cva6 / 'tests/round1e/cva6_verilator_bridge.py'
        provenance = json.loads((runner / 'result.json').read_text())
        plan = Path(provenance['plan_path']).resolve()
        for p in (elf, baseline, binary, bridge_path, plan, runner / 'result.json'):
            if not p.is_file() or p.is_symlink():
                raise ValueError('missing or symlink input: ' + str(p))
        import cva6_execution_runner_v114 as generator
        import cva6_orchestrator_v116 as orchestrator
        selected = json.loads(plan.read_text())
        orchestrator.feasible(selected)
        report=orchestrator.p.old.load_report(Path(selected['source_report']))
        binding=dict(schema='fusiondv.resume.v1.16',round=args.round,baseline_path=str(baseline),baseline_sha256=sha(baseline),model_id=report.model_id,llm_model=orchestrator.compact.MODEL,feedback_sha256=orchestrator.compact.digest(orchestrator.latest_feedback(cva6,report)),requested_goal=selected.get('requested_goal','AUTO'))
        orchestrator.resume(plan,binding,report,True)
        if selected.get('planner') != 'WINDOWS_OLLAMA_QWEN':
            raise ValueError('live planner required')
        import cva6_generators_v116 as generators
        validation=generators.validate_manifest(runner,selected)
        result['generator_action']=selected['decision']['action_id']
        if provenance['round']!=args.round: raise ValueError('requested round mismatch')
        spec = importlib.util.spec_from_file_location('coverage_bridge', bridge_path)
        bridge = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(bridge)
        bins = bridge.read_covergroups(baseline)
        if bridge.fingerprint(bins) != UNIVERSE or len(bins) != 2275 or sum(v > 0 for v in bins.values()) != 506 or len({k.split('.')[0] for k in bins}) != 38:
            raise ValueError('official baseline differs from expected Round1G')
        nm = shutil.which('riscv64-unknown-elf-nm')
        if not nm:
            candidates = list(Path('/home/kiman/riscv-tools').glob('**/bin/riscv64-unknown-elf-nm'))
            nm = str(candidates[0]) if len(candidates) == 1 else None
        if not nm:
            raise ValueError('riscv64-unknown-elf-nm unavailable or ambiguous; add toolchain bin to PATH')
        symbols = subprocess.run([nm, str(elf)], capture_output=True, text=True, timeout=15, check=True).stdout
        addresses = re.findall(r'^([0-9a-fA-F]+)\s+\w\s+tohost$', symbols, re.M)
        if len(addresses) != 1 or int(addresses[0], 16) != validation['tohost']:
            raise ValueError('unexpected tohost symbol')
        command = ['timeout', '-k', '5s', str(args.timeout) + 's', str(binary), '--max-cycles=' + str(args.max_cycles), str(elf), '+tohost_addr=0x' + addresses[0]]
        command = ['script', '-q', '-e', '-c', shlex.join(command), '/dev/null']
        for tool in ('timeout', 'script'):
            if not shutil.which(tool):
                raise ValueError('missing tool: ' + tool)
        result.update(command=command, cwd=str(cva6), timeout=args.timeout, max_cycles=args.max_cycles,
                      inputs={str(p): sha(p) for p in (elf, baseline, binary, bridge_path, plan, runner / 'result.json', Path(deviation.__file__))})
        result['status'] = 'DRY_RUN_VALIDATED'
        if args.execute:
            # All cooperating workers must acquire this exact lock. Never remove it.
            with (cva6 / '.fusiondv-dut-worker.lock').open('a') as lock:
                try:
                    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
                except BlockingIOError:
                    raise ValueError('DUT lock busy')
                running = subprocess.run(['pgrep', '-f', '^' + re.escape(str(binary)) + '( |$)'], capture_output=True, timeout=5)
                if running.returncode != 1:
                    raise ValueError('DUT already running or process check failed')
                if shared.is_symlink():
                    raise ValueError('shared coverage is a symlink')
                traces = [cva6 / name for name in ('trace_hart_0.dasm', 'trace_rvfi_hart_00.dasm')]
                if any(p.is_symlink() for p in traces):
                    raise ValueError('shared trace is a symlink')
                for p, digest in result['inputs'].items():
                    if sha(p) != digest:
                        raise ValueError('input changed before execution: ' + p)
                # Reserve before touching shared state; failed/replayed rounds cannot consume it.
                with (runner/'.dut_consumed').open('x') as consumed: consumed.write(str(out)+'\n')
                saved = out / 'preexisting_shared_coverage.dat'
                for p in traces:
                    if p.exists():
                        shutil.copy2(p, out / ('preexisting_' + p.name))
                if shared.exists():
                    result['preexisting_shared_sha256'] = sha(shared)
                    shared.rename(saved)
                result['status'] = 'RUNNING'
                (out / 'result.json').write_text(json.dumps(result, indent=2) + '\n')
                try:
                    with (out / 'dut.log').open('xb') as log:
                        proc = subprocess.Popen(command, cwd=cva6, stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
                        try:
                            rc = proc.wait(timeout=args.timeout + 15)
                        except subprocess.TimeoutExpired:
                            os.killpg(proc.pid, signal.SIGKILL)
                            proc.wait()
                            rc = 124
                        except BaseException:
                            os.killpg(proc.pid, signal.SIGKILL)
                            proc.wait()
                            raise
                    result['returncode'] = rc
                    text = (out / 'dut.log').read_text(errors='replace')
                    result['status'] = classify(rc, text)
                    result['dut_completion'] = result['status']
                    result.update(deviation.parse(text))
                finally:
                    if shared.exists():
                        shared.rename(out / 'coverage_isolated.dat')
                    if saved.exists():
                        shutil.copy2(saved, shared)
                    for p in traces:
                        if p.exists():
                            shutil.copy2(p, out / p.name)
                        old = out / ('preexisting_' + p.name)
                        if old.exists():
                            shutil.copy2(old, p)
                        elif p.exists():
                            p.unlink()
                isolated = out / 'coverage_isolated.dat'
                if not isolated.is_file():
                    raise ValueError('DUT produced no coverage')
                result['coverage_sha256'] = sha(isolated)
                result['coverage_comparison'] = compare(bridge, baseline, isolated)
                if sha(baseline) != result['inputs'][str(baseline)]:
                    raise ValueError('baseline changed during simulation')
                if result['status']=='DUT_COMPLETED' and result['generator_action']==generators.STATE:
                    import cva6_state_proxy_v120 as state
                    result['state_trace_sha256']=sha(out/'trace_rvfi_hart_00.dasm')
                    (out/'result.json').write_text(json.dumps(result,indent=2)+'\n')
                    result['state_validation']=state.validate_dut(out)
                result['agent_gain'] = 'ISOLATED_CANDIDATE_ONLY_NOT_MERGED' if result['status'] == 'DUT_COMPLETED' else 'NOT_QUALIFIED'
    except Exception as exc:
        result['error'] = str(exc)
        result['status'] = 'VALIDATION_OR_EXECUTION_ERROR'
    (out / 'result.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(dict(status=result['status'], result=str(out / 'result.json'), error=result.get('error'))))
    return 0 if result['status'] in ('DRY_RUN_VALIDATED', 'DUT_COMPLETED') else 2

if __name__ == '__main__':
    raise SystemExit(main())
