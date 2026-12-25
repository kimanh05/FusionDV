"""Reverified per-run unmerged coverage ledger, exact bin IDs, immutable history."""
import json
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_feedback_plan_v115 as feedback

def union(entries):
    return sorted({bin_id for entry in entries for bin_id in entry['candidate_new_bins']})

def snapshot(cva6,report):
    root=p.ROOT/'experiments/cva6_closure'
    # The Round 1I file is misfiled under round1h. Bind its logical round from
    # the original orchestrator plan, without editing or moving that artifact.
    logical={}
    for path in (root/'orchestrator_v116').glob('*/result.json'):
        record=json.loads(path.read_text())
        if record.get('dut_result') and record.get('plan'):
            plan=json.loads(Path(record['plan']).read_text())
            logical[str(Path(record['dut_result']).resolve())]=plan.get('resume_binding',{}).get('round')
    entries=[]
    for path in sorted(root.glob('round*/dut-*/result.json')):
        r=json.loads(path.read_text())
        if r.get('status')!='DUT_COMPLETED' or r.get('coverage_merge')!='NOT_RUN': continue
        # Exclude diagnostics and any source lacking a generator-backed manifest.
        inputs=r.get('inputs',{})
        manifests=[Path(x) for x in inputs if x.endswith('/result.json') and ('/generator/' in x or '/runner-' in x)]
        if not manifests: continue
        source=json.loads(manifests[0].read_text())
        if source.get('status')!='GENERATOR_COMPLETED': continue
        fb=feedback.verified_feedback(path.parent,cva6,report)
        fb['round']=logical.get(str(path.resolve())) or r.get('round') or path.parent.parent.name
        entries.append(dict(run=str(path.parent),round=fb['round'],artifact_round=path.parent.parent.name,
            feedback=fb,candidate_new_bins=fb['candidate_new_bins'],candidate_new_count=fb['candidate_new_count'],
            provenance=fb['provenance'],deviation_review=r.get('deviation_review','REVIEW_REQUIRED'),
            architectural_equivalence='NOT_CHECKED',agent_gain='NOT_OFFICIALLY_MERGED'))
    bins=union(entries)
    return dict(schema='fusiondv.pending_coverage.v116',official_cumulative='506/2275',entries=entries,
        distinct_candidate_bins=bins,distinct_candidate_count=len(bins),coverage_merge='NOT_RUN',
        architectural_equivalence='NOT_CHECKED',waiver='NONE',denominator_adjustment='NONE',
        interpretation='Pending hit evidence only; overlap deduplicated by exact bin ID. Deviations require separate architectural review.')
