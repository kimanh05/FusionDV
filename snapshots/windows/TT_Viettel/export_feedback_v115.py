from pathlib import Path
import json
import shutil
root = Path('/home/kiman/fusiondv-cva6-integration-v110')
out = sorted((root / 'experiments/cva6_closure/round1h').glob('feedback-v115-*'))[-1]
dest = Path(__file__).resolve().parent
for name in ('coverage_feedback.json', 'qwen_response.json', 'qwen_plan.json', 'planning_error.json'):
    if (out / name).exists():
        shutil.copy2(out / name, dest / ('v115_' + name))
plan_path = out / 'qwen_plan.json'
if plan_path.exists():
    p = json.loads(plan_path.read_text())
    assert p['mode'] == 'PLAN_ONLY' and p['execution'] == 'NOT_RUN'
    assert p['coverage'] == dict(covered=506, total=2275)
    import sys
    sys.path.insert(0, str(root / 'tools'))
    import cva6_coverage_plan_v114 as old
    for name, digest in p['provenance'].items():
        assert old.sha(name) == digest, name
    old.validate_choice({k:p['decision'][k] for k in ('action_id','reason','first_check')}, p['candidates'])
    review = dict(schema='fusiondv.plan_review.v1.15', qwen_action=p['decision']['action_id'],
                  status='REVISION_REQUIRED_REPEATS_COMPLETED_DIAGNOSTIC', execution_ready=False,
                  reason='Diagnostic already demonstrated target hit 1 before this run. Inspecting that trace again does not test DRVFuzz exact-operand capability and is not new Agent gain.',
                  reviewer_recommendation='VERIFY_M_EXACT_OPERAND_INTERFACE', recommendation_author='CODEX_REVIEW_NOT_QWEN',
                  next_check='Read pinned DRVFuzz source/config to identify a supported operand initialization/constraint API and a dataflow proof method. If absent, document gap and propose an adapter before any generation/DUT run.',
                  official_coverage='506/2275', architectural_equivalence='NOT_CHECKED', coverage_merge='NOT_RUN')
    with (out / 'plan_review.json').open('x') as f:
        json.dump(review, f, indent=2)
        f.write('\n')
    shutil.copy2(out / 'plan_review.json', dest / 'v115_plan_review.json')
    print(json.dumps(dict(output=str(out), decision=p['decision'], provenance='PASS', execution='NOT_RUN'), ensure_ascii=False))
else:
    print(json.dumps(dict(output=str(out), plan='NOT_CREATED')))
