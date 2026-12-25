#!/usr/bin/env python3
"""Verified isolated DUT feedback -> Qwen preflight plan. Never executes tests."""
import argparse
from collections import Counter
import importlib.util
import json
from pathlib import Path
import re
import time
import uuid
import cva6_coverage_plan_v114 as planner
import cva6_dut_worker_v115 as worker
import cva6_deviation as deviation

def observation_state(hits):
    """Native hit evidence is not architectural verification; never auto-promote."""
    return 'HIT_CANDIDATE' if hits > 0 else 'MISS'

def measured_lesson(action, target):
    status = observation_state(target['isolated'])
    scope = 'Sequence' if action in ('EXPLORE_SEQUENCE_PYFLOW', 'EXPLORE_SEQUENCE_CASCADE') else 'M'
    return (scope + ' generation: ' + target['id'] + ' = ' + status +
            '. Native counts rechecked; architectural validity NOT_CHECKED. '
            'Candidate evidence is unmerged. Exact targeting capability remains UNPROVEN.')

def verified_feedback(run, cva6, report):
    r = json.loads((run / 'result.json').read_text())
    if r['status'] != 'DUT_COMPLETED' or r['returncode'] != 0 or r['coverage_merge'] != 'NOT_RUN':
        raise ValueError('not an isolated completed DUT run')
    log = (run / 'dut.log').read_text()
    if worker.classify(r['returncode'], log) != 'DUT_COMPLETED':
        raise ValueError('missing completion marker')
    parsed = deviation.parse(log, differential_mismatch=deviation.has_differential_failure(r))
    if r.get('deviation_log_sha256') and r['deviation_log_sha256'] != parsed['deviation_log_sha256']:
        raise ValueError('DUT log provenance changed')
    if any(line not in log.splitlines() for line in r.get('deviation_lines', [])):
        raise ValueError('recorded diagnostic evidence changed')
    baseline = cva6 / 'logs/round1g/coverage_round1g_merged.dat'
    bridge_path = cva6 / 'tests/round1e/cva6_verilator_bridge.py'
    isolated = run / 'coverage_isolated.dat'
    for name, digest in r['inputs'].items():
        if planner.sha(name) != digest:
            raise ValueError('input provenance changed: ' + name)
    if planner.sha(isolated) != r['coverage_sha256']:
        raise ValueError('isolated coverage hash mismatch')
    spec = importlib.util.spec_from_file_location('bridge', bridge_path)
    bridge = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(bridge)
    comparison = worker.compare(bridge, baseline, isolated)
    if comparison != r['coverage_comparison']:
        raise ValueError('recorded comparison does not match native coverage')
    bins = bridge.read_covergroups(baseline)
    if {b.id: b.hits for b in report.bins if b.enabled} != bins:
        raise ValueError('planner source report differs from native baseline')
    if report.covered != 506 or report.total != 2275 or report.model_id != worker.UNIVERSE:
        raise ValueError('unexpected official baseline')
    # A completed result cannot disguise STATE as DATA/SEQUENCE to bypass its guards.
    manifests=[Path(x) for x in r['inputs'] if x.endswith('/result.json') and ('/generator/' in x or '/runner-' in x)]
    for manifest in manifests:
        source=json.loads(manifest.read_text())
        if source.get('action')=='EXPLORE_STATE_BMC' or r.get('generator_action')=='EXPLORE_STATE_BMC':
            if source.get('action')!=r.get('generator_action'): raise ValueError('STATE generator/DUT action mismatch')
    state_evidence=None
    if r.get('generator_action')=='EXPLORE_STATE_BMC':
        import cva6_state_proxy_v120 as state
        state_evidence=state.validate_dut(run)
        if r.get('state_validation')!=state_evidence: raise ValueError('STATE saved validation mismatch')
    fb=dict(schema='fusiondv.isolated_feedback.v1.15', round=r.get('round','round1h'),
        selected=r.get('generator_action','EXPLORE_M_GENERATOR'), execution='DUT_COMPLETED',
        architectural_equivalence='NOT_CHECKED', coverage_merge='NOT_RUN',
        official_cumulative=dict(hit=506, total=2275, model_id=worker.UNIVERSE),
        isolated_hit=comparison['isolated_hit'], candidate_new_bins=comparison['newly_hit'],
        candidate_new_count=len(comparison['newly_hit']),
        absent_baseline_bins=comparison['baseline_hits_absent_in_isolated'],
        absent_semantics='Single testcase absence, not lost cumulative coverage.',
        candidate_new_by_group=dict(Counter(k.split('.')[0] for k in comparison['newly_hit'])),
        target=dict(comparison['target'], observation_state=observation_state(comparison['target']['isolated'])),
        evidence_validation='NATIVE_COUNTS_AND_INPUT_HASHES_RECHECKED',
        hit_verification='NOT_VERIFIED',
        deviation_review=parsed['deviation_review'],
        deviation_parse=parsed,
        deviation_ids=parsed['deviation_ids'],
        state_policy='MISS = no isolated hit; HIT_CANDIDATE = observed only; HIT_VERIFIED reserved for independent architectural and sampling review; never inferred from completion or ISS exit.',
        agent_gain='NOT_OFFICIALLY_MERGED',
        deviations=parsed['deviation_lines'],
        lesson=measured_lesson(r.get('generator_action','EXPLORE_M_GENERATOR'), comparison['target']),
        diagnostic_policy='ISOLATED_NOT_AGENT_GAIN_NEVER_MERGE',
        provenance={str(p): planner.sha(p) for p in (run / 'result.json', run / 'dut.log', isolated, baseline, bridge_path, Path(deviation.__file__))})

    if state_evidence is not None:
        fb['state_evidence']=state_evidence
        fb['target']=dict(id=state_evidence['target'],baseline=0,isolated=state_evidence['target_hits'],observation_state='HIT_CANDIDATE')
        fb['lesson']='Bounded RTL branch-unit proxy witness correlated to full DUT RVFI and native target HIT; full-core BMC/equivalence NOT_CHECKED. Candidate only.'
        fb['provenance'][str(run/'trace_rvfi_hart_00.dasm')]=planner.sha(run/'trace_rvfi_hart_00.dasm')
    return fb

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--llm', action='store_true')
    ap.add_argument('--llm-timeout', type=int, default=180)
    a = ap.parse_args()
    if not 1 <= a.llm_timeout <= 300:
        ap.error('timeout 1..300')
    root, cva6 = planner.ROOT, planner.DEFAULT_CVA6
    run = root / 'experiments/cva6_closure/round1h/dut-v115-20261024T092059Z-cf5cb6a95257'
    out = root / 'experiments/cva6_closure/round1h' / ('feedback-v115-' + time.strftime('%Y%m%dT%H%M%SZ', time.gmtime()) + '-' + uuid.uuid4().hex[:8])
    out.mkdir(exist_ok=False)
    report_path = cva6 / 'logs/round1g/bridge/round1g_coverage.json'
    report, plan = planner.build(report_path, cva6=cva6)
    feedback = verified_feedback(run, cva6, report)
    planner.write_new(out / 'coverage_feedback.json', feedback)
    plan['schema'] = 'fusiondv.coverage_plan.v1.15'
    plan['verified_previous_round_feedback'] = feedback
    plan['provenance'].update(feedback['provenance'])
    plan['provenance'][str(Path(__file__).resolve())] = planner.sha(__file__)
    plan['provenance'][str(out / 'coverage_feedback.json')] = planner.sha(out / 'coverage_feedback.json')
    plan['candidates'].insert(0, dict(id='VERIFY_M_EXACT_OPERAND_INTERFACE',
        target='COV-013 max_signed multiply operand', backend='STATIC_CAPABILITY_AUDIT_ONLY',
        capability='PREFLIGHT_ONLY', execution_ready=False, profile=None,
        example_bin_ids=[worker.TARGET],
        preflight='Inspect pinned DRVFuzz source/config for a supported operand initialization or constraint interface; specify how to prove a MUL-family instruction actually receives 0x7fffffffffffffff from register dataflow. If unsupported, report the gap and propose a reviewable adapter design. No generation, DUT, diagnostic reuse, or merge.',
        sampling_predicate=plan['candidates'][0]['sampling_predicate']))
    planner.write_new(out / 'candidates.json', plan)
    context = dict(relevant_matrix_rows=plan['relevant_matrix_rows'], strict_rules='PLAN_ONLY. Prefer a new discriminating preflight after target miss. Exact operand support is UNPROVEN. Do not repeat only checking M/MUL opcode presence. Official baseline stays 506/2275. No generation/DUT/merge. No diagnostic Agent gain.')
    if a.llm:
        compact = {k: v for k, v in feedback.items() if k not in ('candidate_new_bins', 'absent_baseline_bins', 'provenance')}
        compact['absent_baseline_count'] = len(feedback['absent_baseline_bins'])
        try:
            raw = planner.windows_ollama_choose(report, plan['candidates'], 'qwen3:4b-instruct', a.llm_timeout, compact, context)
        except Exception as exc:
            planner.write_new(out / 'planning_error.json', dict(status='PLANNING_FAILED', error=str(exc), execution='NOT_RUN'))
            raise
        planner.write_new(out / 'qwen_response.json', dict(model='qwen3:4b-instruct', response=raw, mode='UNVALIDATED_NOT_EXECUTABLE'))
        plan['decision'] = planner.validate_choice(raw, plan['candidates'])
        plan['planner'] = 'WINDOWS_OLLAMA_QWEN'
        if re.search(r'\b(550/2275|target (?:was )?hit|equivalence passed)\b', raw['reason'] + ' ' + raw['first_check'], re.I):
            raise ValueError('unsupported measured claim')
        planner.write_new(out / 'qwen_plan.json', plan)
    print(json.dumps(dict(output=str(out), feedback='VERIFIED', decision=plan['decision'], execution='NOT_RUN', merge='NOT_RUN')))

if __name__ == '__main__':
    main()
