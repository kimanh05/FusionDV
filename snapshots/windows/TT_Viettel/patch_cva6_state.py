from pathlib import Path
import shutil,json,hashlib,datetime
R=Path('/home/kiman/fusiondv-cva6-integration-v110'); files=['tools/cva6_feedback_plan_v115.py','tools/cva6_qwen_compact_v116.py','tools/cva6_pending_coverage_v116.py','tools/cva6_orchestrator_v116.py']
b=R/'backups'/('candidate_state_'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'));b.mkdir()
for name in files:shutil.copy2(R/name,b/Path(name).name)
(b/'manifest.json').write_text(json.dumps({n:hashlib.sha256((R/n).read_bytes()).hexdigest() for n in files},indent=2))
p=R/files[0];s=p.read_text();pos=s.index('\ndef verified_feedback')
s=s[:pos]+'''
def observation_state(hits):
    """Native hit evidence is not architectural verification; never auto-promote."""
    return 'HIT_CANDIDATE' if hits > 0 else 'MISS'

def measured_lesson(action, target):
    status = observation_state(target['isolated'])
    scope = 'Sequence' if action in ('EXPLORE_SEQUENCE_PYFLOW', 'EXPLORE_SEQUENCE_CASCADE') else 'M'
    return (scope + ' generation: ' + target['id'] + ' = ' + status +
            '. Native counts rechecked; architectural validity NOT_CHECKED. '
            'Candidate evidence is unmerged. Exact targeting capability remains UNPROVEN.')
''' +s[pos:]
s=s.replace("target=comparison['target'], agent_gain=", "target=dict(comparison['target'], observation_state=observation_state(comparison['target']['isolated'])),\n        evidence_validation='NATIVE_COUNTS_AND_INPUT_HASHES_RECHECKED',\n        hit_verification='NOT_VERIFIED',\n        deviation_review='REVIEW_REQUIRED' if 'DEVIATION' in log else r.get('deviation_review','NOT_REVIEWED'),\n        deviation_ids=sorted(set(re.findall(r'\\bDEV_[A-Z0-9_]+', log))),\n        state_policy='MISS = no isolated hit; HIT_CANDIDATE = observed only; HIT_VERIFIED reserved for independent architectural and sampling review; never inferred from completion or ISS exit.',\n        agent_gain=")
start=s.index('        lesson=(');end=s.index('\n        diagnostic_policy=',start)
s=s[:start]+"        lesson=measured_lesson(r.get('generator_action','EXPLORE_M_GENERATOR'), comparison['target']),"+s[end:];p.write_text(s)
p=R/files[2];s=p.read_text();s+='''

def compact_summary(snapshot, bin_ids):
    """Summarize all reverified unmerged runs, retaining prior hits after a miss."""
    values = []
    for bin_id in sorted(set(bin_ids)):
        sources = [e for e in snapshot['entries'] if bin_id in e['candidate_new_bins']]
        values.append(dict(id=bin_id, pending_state='HIT_CANDIDATE' if sources else 'MISS',
            candidate_run_count=len(sources), recent_candidate_rounds=[e['round'] for e in sources][-3:],
            hit_verification='NOT_VERIFIED'))
    return dict(bins=values, coverage_merge='NOT_RUN', architectural_equivalence='NOT_CHECKED',
        state_policy='Pending state spans runs; latest MISS does not erase prior candidate HIT. HIT_VERIFIED requires separate validated review; no automatic promotion.')
''';p.write_text(s)
p=R/files[1];s=p.read_text().replace("'coverage_merge')", "'coverage_merge','evidence_validation','hit_verification','deviation_review','deviation_ids','state_policy')")
s=s.replace("latest_verified_feedback={k:feedback[k] for k in fbkeys if k in feedback},", "latest_verified_feedback={k:feedback[k] for k in fbkeys if k in feedback},\n        feedback_label_meaning='Legacy key latest_verified_feedback verifies counts/provenance only, not architectural HIT validity.',\n        pending_coverage=plan.get('pending_coverage_summary',{}),\n        requested_goal=plan.get('requested_goal','AUTO'),")
p.write_text(s)
p=R/files[3];s=p.read_text().replace('mock_action=generators.DATA):','mock_action=generators.DATA, pending=None, requested_goal=\'AUTO\'):')
s=s.replace("    plan['verified_previous_round_feedback'] = feedback", "    plan['requested_goal'] = requested_goal\n    if pending is not None:\n        pending_path = out/(stem+'_pending_input.json')\n        write(pending_path,pending)\n        plan['provenance'][str(pending_path)] = p.sha(pending_path)\n        plan['pending_coverage_summary'] = ledger.compact_summary(pending,\n            [b for c in plan['candidates'] for b in c.get('example_bin_ids',[])])\n    plan['verified_previous_round_feedback'] = feedback")
s=s.replace("    context_data['requested_round']", "    context_data['goal_policy'] = 'Requested goal is a user exploration preference, not measured success. Consider both allowed actions; do not invent targeting support or claim an automatic policy choice in a goal-directed test.'\n    context_data['requested_round']",1)
s=s.replace("    ap.add_argument('--round',default='round1j')", "    ap.add_argument('--round',default='round1j')\n    ap.add_argument('--goal',choices=['AUTO','DATA','SEQUENCE'],default='AUTO')")
s=s.replace("feedback_sha256=compact.digest(prior))", "feedback_sha256=compact.digest(prior),requested_goal=a.goal)")
s=s.replace("generators.DATA if a.mock_backend=='DATA' else generators.SEQUENCE)", "generators.DATA if a.mock_backend=='DATA' else generators.SEQUENCE,pending=pending,requested_goal=a.goal)")
s=s.replace("None,a.num_ctx,a.num_predict)", "None,a.num_ctx,a.num_predict,pending=load(out/'pending_coverage_after.json'),requested_goal=a.goal)")
p.write_text(s)
print('BACKUP',b)
