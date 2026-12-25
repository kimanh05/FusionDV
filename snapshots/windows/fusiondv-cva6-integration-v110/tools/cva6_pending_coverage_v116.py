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

def compact_summary(snapshot, bin_ids):
    """Summarize cumulative candidate coverage across reverified runs."""

    entries = snapshot['entries']
    candidate_bins = set(union(entries))

    # Frozen official baseline.
    official_hit = 506
    total_bins = 2275

    if snapshot.get('official_cumulative', '506/2275') != '506/2275':
        raise ValueError('Unexpected official coverage baseline')

    if len(candidate_bins) > total_bins - official_hit:
        raise ValueError('Candidate count exceeds missing bins')

    candidate_hit = official_hit + len(candidate_bins)

    values = []
    for bin_id in sorted(set(bin_ids)):
        sources = [
            e for e in entries
            if bin_id in e['candidate_new_bins']
        ]

        values.append(dict(
            id=bin_id,
            pending_state='HIT_CANDIDATE' if sources else 'MISS',
            candidate_run_count=len(sources),
            recent_candidate_rounds=[
                e['round'] for e in sources
            ][-3:],
            hit_verification='NOT_VERIFIED'
        ))

    strategies = {}

    for entry in entries:
        action = entry.get('feedback', {}).get('selected', 'UNKNOWN')

        if action not in strategies:
            strategies[action] = dict(
                runs=0,
                bins=set()
            )

        strategies[action]['runs'] += 1
        strategies[action]['bins'].update(
            entry['candidate_new_bins']
        )

    strategy_summary = {
        action: dict(
            runs=data['runs'],
            distinct_candidate_bins=len(data['bins'])
        )
        for action, data in strategies.items()
    }

    return dict(
        official_hit=official_hit,
        official_total=total_bins,
        official_coverage_pct=round(
            100 * official_hit / total_bins, 2
        ),
        distinct_candidate_count=len(candidate_bins),
        cumulative_candidate_hit=candidate_hit,
        cumulative_candidate_pct=round(
            100 * candidate_hit / total_bins, 2
        ),
        not_yet_observed_count=total_bins - candidate_hit,
        strategies=strategy_summary,
        bins=values,
        coverage_scope='ALL_REVERIFIED_UNMERGED_RUNS',
        coverage_merge='NOT_RUN',
        architectural_equivalence='NOT_CHECKED',
        state_policy=(
            'HIT_CANDIDATE is observed native coverage only. '
            'Prioritize never-observed bins for exploration. '
            'Never automatically promote to HIT_VERIFIED.'
        )
    )