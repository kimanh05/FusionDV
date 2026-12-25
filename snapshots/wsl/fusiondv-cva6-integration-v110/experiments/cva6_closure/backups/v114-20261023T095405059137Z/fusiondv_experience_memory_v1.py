#!/usr/bin/env python3
"""Audit-first FusionDV experience memory (no invented outcomes).

Collects artifacts from existing CVA6 / DRVFuzz / FusionDV rounds on the USER'S
WSL filesystem.  Indexes files by path/hash; embeds full cumulative Verilator
covergroup bin counts, plans and feedback, and bounded log evidence.  No DUT or
backend execution, no model weights updated, no claims of ISA equivalence.

Usage:
 python3 tools/fusiondv_experience_memory_v1.py collect --cva6-root ... \
   --fusion-root ... --drv-root ... --out ... --context-out ...
 python3 tools/fusiondv_experience_memory_v1.py summary --memory ...
"""
from __future__ import annotations

import argparse
import csv
from collections import Counter, defaultdict
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import subprocess

SCHEMA = "fusiondv.experience.v1"
ROUND_RE = re.compile(r"(?<![A-Za-z0-9])round[_-]?(\d+)([a-z])(?![A-Za-z0-9])", re.I)
C_RE = re.compile(r"^C '(.+)' ([0-9]+)$")
H_FIELD = "\x01h\x02"
T_FIELD = "\x01t\x02covergroup"
SUCCESS_RE = re.compile(r"\*\*\* SUCCESS \*\*\* \(tohost = 0\) after (\d+) cycles")
DEV_RE = re.compile(r"\[CVA6_COV\]\[DEVIATION\] summary .*?: (\d+) event\(s\)")
RUST_ISA_RE = re.compile(r'-march=(rv(?:32|64)[^"\s]+)')
ARTIFACT_SUFFIXES = {
    '.dat','.json','.csv','.log','.txt','.yaml','.yml','.toml','.elf',
    '.S','.s','.asm','.ld','.sv','.py','.sh','.md','.tsv','.o',
}


def sha256(path: Path, max_size: int) -> dict:
    size = path.stat().st_size
    if size > max_size:
        return {'sha256': None, 'hash_status': 'TOO_LARGE_TO_HASH'}
    h = hashlib.sha256()
    with path.open('rb') as f:
        for block in iter(lambda: f.read(1024 * 1024), b''):
            h.update(block)
    return {'sha256': h.hexdigest(), 'hash_status': 'SHA256_OK'}


def read_coverage(path: Path):
    with path.open('r', encoding='utf-8') as f:
        if f.readline().rstrip('\r\n') != '# SystemC::Coverage-3':
            return None
        bins = {}
        for line_no, line in enumerate(f, 2):
            line = line.rstrip('\r\n')
            if not line:
                continue
            match = C_RE.fullmatch(line)
            if match is None:
                raise ValueError(f'Noncoverage record at {path}:{line_no}')
            meta, count = match.groups()
            if T_FIELD not in meta or meta.count(H_FIELD) != 1:
                raise ValueError(f'Non-covergroup or malformed record at {path}:{line_no}')
            bid = meta.split(H_FIELD, 1)[1]
            if not bid.startswith('cg_') or '.' not in bid or bid in bins:
                raise ValueError(f'Invalid or duplicate bin at {path}:{line_no}: {bid}')
            bins[bid] = int(count)
    return bins if bins else None


def fingerprint(bins):
    return 'cva6_cov_' + hashlib.sha256('\n'.join(sorted(bins)).encode()).hexdigest()[:16]


def round_label(path: Path):
    for part in reversed(path.parts):
        m = ROUND_RE.search(part)
        if m:
            return f'round{m.group(1)}{m.group(2).lower()}'
    return None


def walk_files(root: Path, max_files: int, warnings: list):
    """Controlled inventory: don't scan entire repositories/build trees."""
    subroots = []
    if root.name.startswith('cva6-'):
        subroots = sorted((root / 'logs').glob('round1*')) + sorted((root / 'tests').glob('round1*'))
        subroots += [root / 'src/cov']
    elif 'fusiondv' in root.name.lower():
        subroots = [root / 'experiments/cva6_closure', root / 'tools']
    else:
        subroots = [root / 'DRVFuzz/configs', root / 'DRVFuzz/src/impls/cva6',
                    root / 'DRVFuzz/target/release/DRVFuzz']
    seen = set()
    for base in subroots:
        if not base.exists():
            warnings.append(f'MISSING_ARTIFACT_DIRECTORY: {base}')
            continue
        if base.is_file():
            entries = [base]
        else:
            entries = []
            for d, dirs, names in os.walk(base, followlinks=False):
                dirs[:] = sorted(x for x in dirs if x not in {'__pycache__','.git','target','node_modules'})
                entries.extend(Path(d) / name for name in sorted(names))
        for f in entries:
            if f in seen or f.is_symlink() or not f.is_file():
                continue
            seen.add(f)
            # Every file in run directories matters, including ELF and terminal output.
            # Exclude editor caches / compiled python bytecode.
            if f.suffix.lower() in {'.pyc','.swp','.tmp'}:
                continue
            yield f
            if len(seen) >= max_files:
                raise ValueError(f'File cap ({max_files}) exceeded for {root}; '
                                 'increase --max-files to avoid partial inventory')


def log_facts(path: Path, max_bytes: int):
    size = path.stat().st_size
    with path.open('rb') as f:
        if size <= max_bytes:
            data = f.read()
            complete = True
        else:
            head = f.read(max_bytes // 2)
            f.seek(-max_bytes // 2, 2)
            data = head + b'\n[... TRUNCATED ...]\n' + f.read()
            complete = False
    text = data.decode('utf-8', errors='replace')
    successes = [{'cycles': int(m.group(1))} for m in SUCCESS_RE.finditer(text)]
    deviations = [int(m.group(1)) for m in DEV_RE.finditer(text)]
    status = ('DUT_COMPLETION_OBSERVED' if successes else
              'UNKNOWN_OR_NO_SUCCESS_MARKER')
    return {
        'source_path': str(path), 'log_parse_complete': complete,
        'dut_success_markers': len(successes), 'success_cycles': [s['cycles'] for s in successes[:30]],
        'deviation_summary_events': deviations[-15:],
        'contains_timeout_text': bool(re.search(r'\b(?:timed out|timeout|TIMEOUT)\b', text)),
        'contains_error_text': bool(re.search(r'\b(?:ERROR|Error:)\b', text)),
        'completion_evidence': status,
        'compiler_isa_samples': list(dict.fromkeys(RUST_ISA_RE.findall(text)))[:6],
    }


def summarize_bins(bins):
    g = defaultdict(lambda: {'hit': 0, 'total': 0})
    for name, hits in bins.items():
        group = name.split('.',1)[0]
        g[group]['total'] += 1
        g[group]['hit'] += int(hits > 0)
    return {k: v for k,v in sorted(g.items())}


def load_json(path: Path, warnings):
    try:
        return json.loads(path.read_text(encoding='utf-8'))
    except (OSError, ValueError) as e:
        warnings.append(f'INVALID_JSON: {path}: {str(e)[:160]}')
        return None


def current_repository_state(root: Path):
    """Current source state, NOT a claim about historical build revisions."""
    def run(*args):
        try:
            p = subprocess.run(['git', '-C', str(root), *args], capture_output=True,
                               text=True, timeout=10)
            return p.stdout.strip() if p.returncode == 0 else None
        except (OSError, subprocess.TimeoutExpired):
            return None
    commit = run('rev-parse', '--verify', 'HEAD')
    if not commit:
        return {'status': 'GIT_REVISION_UNAVAILABLE'}
    status = run('status', '--short', '--untracked-files=no')
    return {'status': 'CURRENT_STATE_NOT_HISTORICAL', 'git_commit': commit,
            'tracked_changes': status.splitlines()[:60] if status else [],
            'tracked_change_list_truncated': bool(status and len(status.splitlines()) > 60)}


def link_plans(plans, feedbacks):
    """Infer association from round/action, retaining ambiguity and raw records."""
    for plan in plans:
        plan['feedback_paths'] = []
    for fb in feedbacks:
        record = fb['record']
        action = record.get('agent_selected')
        candidates = [p for p in plans if action and p['round'] == fb['round']
                      and (p['record'].get('decision') or {}).get('action_id') == action]
        consistent_round = record.get('round', fb['round']) == fb['round']
        status = ('ROUND_CONFLICT' if not consistent_round else
                  'UNIQUE_ROUND_ACTION_MATCH' if len(candidates) == 1 else
                  'AMBIGUOUS' if candidates else 'NO_MATCH')
        fb['plan_link'] = {
            'status': status, 'basis': 'path round + decision.action_id == agent_selected',
            'candidate_paths': [p['path'] for p in candidates],
            'selected_plan_path': candidates[0]['path'] if status == 'UNIQUE_ROUND_ACTION_MATCH' else None,
            'execution': record.get('execution'),
            'identity_proven': False,
        }
        if status == 'UNIQUE_ROUND_ACTION_MATCH':
            candidates[0]['feedback_paths'].append(fb['path'])


def read_matrix(path):
    if path.suffix.lower() not in {'.tsv', '.csv', '.txt'}:
        return None
    with path.open(encoding='utf-8-sig', newline='') as stream:
        header = stream.readline()
        delimiter = '\t' if '\t' in header else ','
        if 'Cov ID' not in next(csv.reader([header], delimiter=delimiter)):
            return None
        stream.seek(0)
        rows = list(csv.DictReader(stream, delimiter=delimiter))
    ids = [row.get('Cov ID', '').strip() for row in rows]
    return {'rows': rows, 'row_count': len(rows), 'cov_ids': ids,
            'validation': '89_UNIQUE_COV_IDS' if len(ids) == 89 and
            set(ids) == {f'COV-{i:03}' for i in range(1, 90)} else 'UNEXPECTED_COV_IDS',
            'coverage_bin_mapping': 'NOT_VERIFIED', 'waivers_applied': False}


def collect(cva6: Path, fusion: Path, drv: Path | None, max_files: int,
            max_hash_size: int, max_log_bytes: int):
    warnings = []
    roots = {'cva6': cva6.resolve(), 'fusiondv': fusion.resolve()}
    if drv:
        roots['drvfuzz_worktree'] = drv.resolve()
    for name, root in roots.items():
        if not root.is_dir():
            raise ValueError(f'Missing {name} directory: {root}')
    inventory, coverage_files, log_evidence, plans, feedbacks = [], [], [], [], []
    known_issues, matrices = [], []
    for role, root in roots.items():
        for f in walk_files(root, max_files, warnings):
            rel = str(f.relative_to(root))
            try:
                props = sha256(f, max_hash_size)
                ent = {'root': role, 'relative_path': rel, 'path': str(f.resolve()),
                       'round': round_label(f), 'size_bytes': f.stat().st_size, **props}
                inventory.append(ent)
                if role == 'fusiondv':
                    matrix = read_matrix(f)
                    if matrix is not None:
                        matrices.append({'path': ent['path'], 'provenance': dict(ent), **matrix})
                if f.suffix == '.dat':
                    try:
                        bins = read_coverage(f)
                    except ValueError as e:
                        warnings.append(f'UNREADABLE_COVERAGE: {str(e)[:180]}')
                        continue
                    if bins is None:
                        continue
                    is_merged = ('merged' in f.stem.lower())
                    coverage_files.append({
                        'path': str(f.resolve()), 'round': round_label(f),
                        'kind': 'CUMULATIVE' if is_merged else 'SINGLE_RUN_OR_UNCLASSIFIED',
                        'model_id': fingerprint(bins), 'covered': sum(v>0 for v in bins.values()),
                        'total': len(bins), 'groups': summarize_bins(bins),
                        'bin_hits': bins if is_merged else None,
                    })
                if f.suffix.lower() in {'.log','.txt'} and (role=='cva6' or 'round1' in rel.lower()):
                    facts = log_facts(f, max_log_bytes)
                    if facts['dut_success_markers'] or facts['deviation_summary_events'] or facts['compiler_isa_samples'] or facts['contains_error_text']:
                        facts['round'] = round_label(f)
                        log_evidence.append(facts)
                if f.suffix == '.json' and role == 'fusiondv':
                    value = load_json(f, warnings)
                    if not isinstance(value, dict):
                        continue
                    if re.fullmatch(r'qwen_plan_round\d+[a-z](?:_[A-Za-z0-9_-]+)?\.json', f.name, re.I) and isinstance(value.get('decision'), dict):
                        plans.append({'path': str(f.resolve()), 'round': round_label(f),
                                      'provenance': dict(ent), 'record': value})
                    elif f.name == 'known_issues_v1.json':
                        known_issues.append({'path': ent['path'], 'provenance': dict(ent),
                                             'record': value, 'waivers_applied': False})
                    elif f.name == 'coverage_feedback.json' and 'agent_selected' in value:
                        feedbacks.append({'path': str(f.resolve()), 'round': round_label(f),
                                          'provenance': dict(ent), 'record': value})
            except (OSError, UnicodeError) as e:
                warnings.append(f'UNREADABLE_FILE: {f}: {str(e)[:200]}')
    inventory.sort(key=lambda z: (z['root'],z['relative_path']))
    coverage_files.sort(key=lambda z: z['path'])
    plans.sort(key=lambda z: z['path'])
    feedbacks.sort(key=lambda z: z['path'])
    link_plans(plans, feedbacks)

    # Snapshot selection: one cumulative *round-name-matching* file per round;
    # bridge/report copies never win over original logs/roundX/*.dat.
    by_round = defaultdict(list)
    for snap in coverage_files:
        if snap['kind'] != 'CUMULATIVE' or not snap['round']:
            continue
        if snap['round'] not in Path(snap['path']).stem.lower():
            continue
        by_round[snap['round']].append(snap)
    timeline = []
    for rnd in sorted(by_round, key=lambda x: (int(ROUND_RE.search(x).group(1)), ROUND_RE.search(x).group(2))):
        candidates = sorted(by_round[rnd], key=lambda z: (len(Path(z['path']).parts), z['path']))
        if len(candidates) > 1:
            warnings.append(f'MULTIPLE_CUMULATIVE_SNAPSHOTS: {rnd}: '+', '.join(x['path'] for x in candidates))
        timeline.append(candidates[0])
    deltas=[]
    for before, after in zip(timeline,timeline[1:]):
        b=before['bin_hits']; a=after['bin_hits']
        if b.keys()!=a.keys() or before['model_id']!=after['model_id']:
            warnings.append(f'MODEL_MISMATCH: {before["round"]}->{after["round"]}; no delta')
            continue
        new=sorted(k for k in a if b[k]==0 and a[k]>0)
        lost=sorted(k for k in a if b[k]>0 and a[k]==0)
        deltas.append({'from_round':before['round'], 'to_round':after['round'],
                       'before_covered':before['covered'], 'after_covered':after['covered'],
                       'newly_hit_count':len(new),'newly_hit_bin_ids':new,
                       'lost_count':len(lost),'lost_bin_ids':lost,
                       'new_bins_by_group':dict(sorted(Counter(x.split('.',1)[0] for x in new).items()))})
        if lost:
            warnings.append(f'NON_MONOTONIC_CUMULATIVE: {before["round"]}->{after["round"]}: {len(lost)} lost')

    for fb in feedbacks:
        f=fb['record']; rnd=fb['round']
        snap=next((v for v in timeline if v['round']==rnd),None)
        fb['evidence_validation']={'status':'NOT_VERIFIED'}
        if snap and all(k in f for k in ('result_bins','target_bins','new_target_hits','remaining_target_bins')):
            b=snap['bin_hits']; tgt=f['target_bins']; hit=f['new_target_hits']; remaining=f['remaining_target_bins']
            valid=(f['result_bins']==snap['covered'] and isinstance(tgt,list) and isinstance(hit,list)
                   and isinstance(remaining,list) and len(tgt)==len(set(tgt))
                   and len(hit)==len(set(hit)) and len(remaining)==len(set(remaining))
                   and set(tgt)==set(hit)|set(remaining)
                   and not set(hit)&set(remaining) and set(tgt)<=set(b)
                   and all(b[t]>0 for t in hit) and all(b[t]==0 for t in remaining))
            # Also validate the transition against the previous measured cumulative snapshot.
            i=timeline.index(snap)
            before=timeline[i-1] if i else None
            same_model=bool(before and before['model_id']==snap['model_id'])
            if same_model:
                old_hits=before['bin_hits']
                valid=valid and (f.get('baseline_bins')==before['covered'] and
                                 f.get('new_bins')==snap['covered']-before['covered'] and
                                 all(old_hits[t]==0 for t in hit))
            fb['evidence_validation']={
                'status':('TRANSITION_AND_TARGET_MATCH' if valid and same_model else
                          'TARGET_STATE_MATCH_ONLY' if valid else 'INCONSISTENT_WITH_SNAPSHOT'),
                'matching_snapshot':snap['path'],
                'before_snapshot':before['path'] if same_model else None}
            if not valid: warnings.append(f'FEEDBACK_INCONSISTENT: {fb["path"]}')
        elif not snap:
            warnings.append(f'FEEDBACK_WITHOUT_MATCHING_CUMULATIVE_SNAPSHOT: {fb["path"]}')

    # Capability is about observed program/execution, not exact targeting or architectural match.
    drv_elf = [i for i in inventory if i['root']=='fusiondv' and i['relative_path'].endswith('generated_cva6_isa_limited/program.elf')]
    drv_logs = [x for x in log_evidence if x['round']=='round1f' and x['dut_success_markers']]
    capabilities = {
        'cva6_dut_completion_from_drvfuzz': {
            'status':'OBSERVED' if drv_elf and drv_logs else 'NOT_ESTABLISHED',
            'evidence_elf':[x['path'] for x in drv_elf],
            'evidence_sim_logs':[x['source_path'] for x in drv_logs],
            'meaning':'ELF exists and CVA6 simulation reported successful tohost; not ISA equivalence',
        },
        'exact_4_m_corner_generation_guaranteed': 'NOT_ESTABLISHED',
        'spike_dut_architectural_equivalence': 'NOT_ESTABLISHED',
        'bmc_backend_executed': 'NOT_ESTABLISHED',
    }
    latest=timeline[-1] if timeline else None
    model_ids=sorted(set(t['model_id'] for t in timeline))
    return {
        'schema':SCHEMA, 'generated_at_utc':datetime.now(timezone.utc).isoformat(),
        'source_roots':{k:str(v) for k,v in roots.items()},
        'current_repository_states': {k: current_repository_state(v) for k,v in roots.items()},
        'semantics':{
            'purpose':'Development-time experience/audit memory (not training samples or unbiased evaluation)',
            'coverage':'Actual Verilator native RTL covergroup bin hit counters; merged snapshots are cumulative',
            'simulation_pass':'DUT tohost completion; not golden architectural equivalence',
            'causality':'Coverage delta after a selected generator does not establish Agent superiority',
            'artifact_capture':'Indexed all discovered artifacts with path, size, hash status and SHA256 where size permits; raw ELF/log bytes stay on disk',
        },
        'coverage_model_ids':model_ids,
        'latest_cumulative':{'round':latest['round'],'path':latest['path'],
                             'model_id':latest['model_id'],
                             'covered':latest['covered'],'total':latest['total']} if latest else None,
        'coverage_timeline':timeline,'coverage_deltas':deltas,
        'all_coverage_files':[{k:v for k,v in x.items() if k not in {'bin_hits','groups'}} for x in coverage_files],
        'planner_decisions':plans,'measured_feedback':feedbacks,
        'known_issue_sources':known_issues, 'coverage_matrices':matrices,
        'coverage_policy':{'waivers_applied':False, 'denominator_adjusted':False,
                           'known_issues':'REPORT_ONLY', 'matrix_bin_mapping':'NOT_VERIFIED'},
        'log_evidence':log_evidence,'capabilities':capabilities,
        'artifact_manifest':inventory,'warnings':warnings,
        'scan_stats':{'indexed_artifacts':len(inventory),'coverage_files':len(coverage_files),
                      'cumulative_snapshots':len(timeline),'planner_files':len(plans),
                      'feedback_files':len(feedbacks),'logs_with_evidence':len(log_evidence),
                      'warnings':len(warnings)},
    }


def context(memory):
    """Compact, evidence-based memory suitable for bounded Qwen prompt."""
    latest=memory.get('latest_cumulative')
    rows=[]
    for t in memory['coverage_timeline']:
        rows.append({'round':t['round'], 'covered':t['covered'],'total':t['total'],
                     'model_id':t['model_id']})
    outcomes=[]
    for fb in memory['measured_feedback']:
        r=fb['record']
        outcomes.append({'round':fb['round'],'selected':r.get('agent_selected'),
                         'execution':r.get('execution'),'coverage_gain':r.get('new_bins'),
                         'target_hits':len(r.get('new_target_hits',[])),
                         'target_count':len(r.get('target_bins',[])),
                         'remaining_exact_bins':r.get('remaining_target_bins',[]),
                         'architectural_equivalence':r.get('architectural_equivalence'),
                         'plan_link':fb.get('plan_link'),
                         'evidence_validation':fb['evidence_validation']['status']})
    decisions=[]
    for p in memory['planner_decisions']:
        rec=p['record']; d=rec.get('decision') or {}
        decisions.append({'round':p['round'],'action_id':d.get('action_id'),
                          'path':p['path'], 'provenance':p.get('provenance'),
                          'feedback_paths':p.get('feedback_paths', []),
                          'reason':d.get('reason'),
                          'execution_state':rec.get('execution','UNKNOWN'),
                          'plan_only':rec.get('execution')=='NOT_RUN'})
    ranked=[]
    if memory['coverage_timeline']:
        t=memory['coverage_timeline'][-1]
        ranked=sorted([{'group':k,'hit':v['hit'],'total':v['total'],
                        'remaining':v['total']-v['hit']} for k,v in t['groups'].items()],
                      key=lambda x: (-x['remaining'],x['group']))[:15]
    return {'schema':'fusiondv.agent_context.v1',
            'latest_cumulative':latest,'coverage_timeline':rows,
            'measured_backend_outcomes':outcomes,'planner_decision_history':decisions,
            'backend_capabilities':memory['capabilities'],
            'known_issue_sources':memory.get('known_issue_sources', []),
            'coverage_matrices':[ {k:v for k,v in m.items() if k != 'rows'}
                                 for m in memory.get('coverage_matrices', [])],
            'coverage_policy':memory.get('coverage_policy'),
            'largest_remaining_groups':ranked,
            'known_limits':[
                'Successful ELF/tohost for CVA6 already observed; do not propose redoing basic ELF preflight as a new discovery.',
                'No proof of exact opcode/operand targeting for remaining RV64M bins.',
                'A future plan is NOT execution evidence. No architectural equivalence has been proved.',
                'History gathered while developing is not an unbiased test set for Agent-vs-no-Agent comparison.',
                'Do not claim model weights learn; Qwen only receives external experience context.',
            ],
            'evidence_warning_count':len(memory['warnings']),
            'interpretation':'Measured snapshots and observed test results only. Backend selection is not proven causal.'}


def output_summary(mem):
    s=mem['scan_stats']
    print('EXPERIENCE MEMORY: audit complete')
    print(f"Indexed artifacts={s['indexed_artifacts']}  coverage files={s['coverage_files']} "
          f"cumulative snapshots={s['cumulative_snapshots']}  plans={s['planner_files']} "
          f"feedback={s['feedback_files']}  warnings={s['warnings']}")
    for t in mem['coverage_timeline']:
        print(f"  {t['round']:9} {t['covered']}/{t['total']} ({t['covered']/t['total']:.2%}) "
              f"id={t['model_id']}")
    for d in mem['coverage_deltas']:
        print(f"  DELTA {d['from_round']} -> {d['to_round']}: +{d['newly_hit_count']} new; {d['lost_count']} lost")
    for f in mem['measured_feedback']:
        r=f['record']; print(f"  FEEDBACK {f['round']}: {r.get('agent_selected')} +{r.get('new_bins')} "
                              f"target={len(r.get('new_target_hits',[]))}/{len(r.get('target_bins',[]))} "
                              f"{f['evidence_validation']['status']}")
    for p in mem['planner_decisions']:
        r=p['record']; print(f"  PLAN {p['round']}: {(r.get('decision') or {}).get('action_id')} "
                            f"execution={r.get('execution')}")
    print('Capabilities:',mem['capabilities']['cva6_dut_completion_from_drvfuzz']['status'])
    if mem['warnings']:
        print('WARNINGS (first 8):')
        for w in mem['warnings'][:8]:print(' -',w)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    sub=p.add_subparsers(dest='cmd',required=True)
    c=sub.add_parser('collect')
    c.add_argument('--cva6-root',type=Path,required=True)
    c.add_argument('--fusion-root',type=Path,required=True)
    c.add_argument('--drv-root',type=Path,help='Optional DRVFuzz patched source worktree root')
    c.add_argument('--out',type=Path,required=True)
    c.add_argument('--context-out',type=Path,required=True)
    c.add_argument('--max-files',type=int,default=10000)
    c.add_argument('--max-hash-mib',type=int,default=64)
    c.add_argument('--max-log-kib',type=int,default=4096)
    s=sub.add_parser('summary');s.add_argument('--memory',type=Path,required=True)
    a=p.parse_args()
    if a.cmd=='collect':
        if a.max_files<=0 or a.max_hash_mib<=0 or a.max_log_kib<=0:
            p.error('size limits must be positive')
        result=collect(a.cva6_root,a.fusion_root,a.drv_root,a.max_files,
                       a.max_hash_mib*1024*1024,a.max_log_kib*1024)
        if not result['coverage_timeline']:
            raise ValueError('No cumulative coverage snapshots discovered; check --cva6-root')
        # Atomic JSON writes reduce risk of partially consumed planner context.
        for path, data in ((a.out,result),(a.context_out,context(result))):
            path.parent.mkdir(parents=True,exist_ok=True)
            temp=path.with_suffix(path.suffix+'.tmp')
            temp.write_text(json.dumps(data,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
            temp.replace(path)
            print('OUTPUT:',path.resolve())
        output_summary(result)
    else:
        value=json.loads(a.memory.read_text(encoding='utf-8'))
        if value.get('schema')!=SCHEMA:
            raise ValueError('Incompatible memory schema')
        output_summary(value)

if __name__=='__main__':
    try:
        main()
    except (OSError,ValueError) as e:
        print('MEMORY_ERROR:',e,file=sys.stderr)
        sys.exit(2)
