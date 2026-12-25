#!/usr/bin/env python3
"""Build the machine-readable provenance map for the 1623 WT validated bins.

Read-only over every input. Writes only credit_provenance.json next to this file.
Runs no simulator, no Spike and no LLM. Replayability below is a static property
(bytes + sha + tohost + recorded command), never an executed result.
"""
import collections
import csv
import hashlib
import io
import json
import re
import struct
import sys
import tarfile
import zipfile
from pathlib import Path

ROOT = Path('/home/kiman/fusiondv-r7-wip')
EV = ROOT / 'evidence'
HOST = Path('/home/kiman/fusiondv-cva6-integration-v110')
REP = HOST / 'reports'
R4 = Path('/home/kiman/fusiondv-wt-r4-work')
OUT = ROOT / 'r7/provenance/credit_provenance.json'
C70_ZIP = EV / 'C70_traditional_20261105.zip'
csv.field_size_limit(10 ** 7)

STRICT_KINDS = {'strict_trace', 'signature', 'campaign_gate'}
LAYERS = [
    # name, report dir, validated .dat, credit rule, row filter
    ('FP', 'mentor_fp_check_20261104', 'validated_merged.dat'),
    ('closure', 'directed_closure_20261105', 'validated.dat'),
    ('selfcheck', 'directed_selfcheck_final_20261105', 'validated.dat'),
    ('irq', 'directed_standard_irq_final_20261105', 'validated.dat'),
    ('hpm', 'directed_standard_hpm_final_20261105', 'validated.dat'),
    ('traps', 'directed_standard_traps_final_20261105', 'validated.dat'),
    ('remaining', 'directed_standard_remaining_20261105', 'validated.dat'),
    ('irq_followup', 'directed_standard_irq_followup_20261105', 'validated.dat'),
    ('reaudit', 'reaudit_directed_final_20261105T085152Z', 'validated.dat'),
    ('reaudit_adjudicated', None, None),
    ('wt_b', 'wt_followup_20261105_b', 'validated.dat'),
    ('wt_c', 'wt_followup_20261105_c', 'validated.dat'),
    ('wt_d', 'wt_followup_20261105_d', 'validated.dat'),
    ('wt_e', 'wt_followup_20261105_e', 'validated.dat'),
    ('wt_f', 'wt_followup_20261105_f', 'validated.dat'),
]
SUPERSEDED = ['directed_selfcheck_20261105', 'directed_selfcheck_zicntr_20261105',
              'directed_standard_irq_20261105', 'directed_standard_hpm_20261105',
              'directed_standard_traps_20261105', 'reaudit_directed_20261105T084719Z',
              'reaudit_directed_20261105T084937Z', 'reaudit_exact_20261105T084758Z',
              'reaudit_failed_20261105T084239Z']
ARCHIVES = [C70_ZIP, EV / 'reaudit/evidence_wsl.tar.gz', EV / 'reaudit/followup_wt/wt_evidence.tar.gz',
            EV / 'reaudit/followup_wt/hpd_smoke_evidence.tar.gz',
            REP / 'work_handover_20261105/FusionDV_handover_20261105.zip']


def sha(data):
    return hashlib.sha256(data).hexdigest()


def native(data):
    bins = {}
    keys = {}
    for line in data.decode(errors='replace').splitlines():
        if not line.startswith("C '"):
            continue
        key, count = line[3:].rsplit("' ", 1)
        fields = dict(part.split('\x02', 1) for part in key.split('\x01') if part)
        if fields.get('t') != 'covergroup':
            continue
        bins[fields['h']] = int(count)
        keys[fields['h']] = key
    return bins, keys


def tohost_symbol(data):
    """Return the tohost symbol value from an ELF64 image, or None."""
    if data[:5] != b'\x7fELF\x02':
        return None
    shoff = struct.unpack_from('<Q', data, 40)[0]
    shentsize, shnum = struct.unpack_from('<HH', data, 58)
    sections = [struct.unpack_from('<IIQQQQIIQQ', data, shoff + i * shentsize) for i in range(shnum)]
    for sec in sections:
        if sec[1] != 2:
            continue
        strtab = sections[sec[6]]
        names = data[strtab[4]:strtab[4] + strtab[5]]
        for off in range(sec[4], sec[4] + sec[5], 24):
            name, _, _, _, value, _ = struct.unpack_from('<IBBHQQ', data, off)
            end = names.find(b'\0', name)
            if names[name:end] == b'tohost':
                return value
    return None


LOC = collections.defaultdict(list)   # sha -> [(rank, container, path)]
ELF_BYTES_TOHOST = {}
ARCHIVE_MEMBERS = {}                   # archive path -> set(member names)
ARCHIVE_SUFFIX = {}                    # 'stage/runs/...' -> (archive, member)


def note_elf(digest, data, rank, container, path):
    entry = (rank, container, path)
    if entry not in LOC[digest]:
        LOC[digest].append(entry)
    if digest not in ELF_BYTES_TOHOST:
        ELF_BYTES_TOHOST[digest] = tohost_symbol(data)


def index_loose(root, rank):
    for path in root.rglob('*.elf'):
        if path.is_file() and not path.is_symlink():
            data = path.read_bytes()
            note_elf(sha(data), data, rank, None, str(path))


def index_archives():
    for archive in ARCHIVES:
        rank = 1 if str(archive).startswith(str(ROOT)) else 3
        if archive.suffix == '.zip':
            with zipfile.ZipFile(archive) as z:
                names = z.namelist()
                ARCHIVE_MEMBERS[str(archive)] = set(names)
                for name in names:
                    if name.endswith('.elf'):
                        data = z.read(name)
                        note_elf(sha(data), data, rank, str(archive), name)
        else:
            with tarfile.open(archive) as t:
                members = [m for m in t.getmembers() if m.isfile()]
                ARCHIVE_MEMBERS[str(archive)] = {m.name for m in members}
                for m in members:
                    ARCHIVE_SUFFIX.setdefault(m.name, (str(archive), m.name))
                    if m.name.endswith('.elf'):
                        data = t.extractfile(m).read()
                        note_elf(sha(data), data, rank, str(archive), m.name)


def best_location(digest):
    # Same bytes can sit under several names; prefer the path the replay command used.
    rows = sorted(LOC.get(digest, []), key=lambda r: (r[0], not r[2].endswith('generated/program.elf'),
                                                      '/cascade/' in r[2], r[1] or '', r[2]))
    return rows


def release_or_host(path, stage_relative):
    """Prefer the copy in the R7 work copy, then a release archive, then the host path."""
    if stage_relative is not None:
        copy = EV / 'r3_audit_reports' / stage_relative
        if copy.is_file():
            return str(copy)
        if str(stage_relative) in ARCHIVE_SUFFIX:
            archive, member = ARCHIVE_SUFFIX[str(stage_relative)]
            if archive.startswith(str(ROOT)):
                return f'{archive}!{member}'
    return str(path) if Path(path).is_file() else None


def relative_to_reports(path):
    try:
        return Path(path).relative_to(REP)
    except ValueError:
        return None


RECORDS = []
HITS = {}
FROZEN_KEYS = None
FROZEN_POLICY = None
COVERAGE_ISSUES = collections.Counter()


def add_record(**row):
    RECORDS.append(row)
    return row


def recorded_tohost(command):
    for arg in command or []:
        if arg.startswith('+tohost_addr='):
            return int(arg.split('=', 1)[1], 16)
    return None


def load_cov(record_id, data, recorded_sha=None):
    """Record per-run hits. Coverage from a different native universe is never used."""
    bins, keys = native(data)
    same = keys == FROZEN_KEYS
    digest = sha(data)
    if recorded_sha and recorded_sha != digest:
        COVERAGE_ISSUES['coverage_sha_differs_from_record'] += 1
    if not same:
        COVERAGE_ISSUES['coverage_universe_differs'] += 1
        return None, digest
    HITS[record_id] = {b for b, n in bins.items() if n}
    return same, digest


def host_row(record_id, row, layer, in_chain, pass_flag, pass_kind, gate_text, targets, credited, cov_bytes=None,
             cov_path=None, directory=None):
    command = (row.get('dut') or {}).get('command') or row.get('command')
    spike = (row.get('spike') or {}).get('command') or row.get('spike_command')
    d = Path(directory or row.get('directory') or Path(row['coverage_output']).parents[2])
    rel = relative_to_reports(d)
    cov = row.get('coverage_output')
    universe, cov_sha = (None, None)
    if cov_bytes is None and cov and Path(cov).is_file():
        cov_bytes = Path(cov).read_bytes()
        rel_cov = relative_to_reports(cov)
        cov_path = release_or_host(cov, rel_cov)
    if cov_bytes is not None and row.get('coverage_eligible', False):
        universe, cov_sha = load_cov(record_id, cov_bytes, row.get('coverage_sha256'))
    rvfi = release_or_host(d / 'trace_rvfi_hart_00.dasm', rel / 'trace_rvfi_hart_00.dasm' if rel else None)
    log = release_or_host(d / 'spike.log', rel / 'spike.log' if rel else None)
    return add_record(id=record_id, name=row.get('name') or Path(row.get('elf', '')).stem,
                      sha256=row.get('elf_sha256'), recorded_path=row.get('elf'), layer=layer, in_chain=in_chain,
                      passed=bool(pass_flag), pass_kind=pass_kind if pass_flag else None, gate_recorded=gate_text,
                      targets=sorted(targets) if targets is not None else None,
                      credit_rule='all_hits' if targets is None else 'target_hits', credited=bool(credited),
                      coverage_dat=cov_path if cov_sha else None, coverage_sha256=cov_sha, native_universe=universe,
                      rvfi=rvfi, spike=log, recorded_tohost=recorded_tohost(command), simulator=(command or [None])[0],
                      spike_args=[a for a in (spike or [])[1:-1] if not a.startswith('+signature=')],
                      cycles_cap=next((a for a in command or [] if a.startswith('--max-cycles')), None),
                      deviations=row.get('deviations') or [])


def load_c70():
    with zipfile.ZipFile(C70_ZIP) as z:
        rows = json.loads(z.read('scope/final_results.json'))
        inventory = json.loads(z.read('run_inventory.json'))
        coverage = {r['row']: z.read(r['coverage']) for r in inventory if r.get('coverage')}
        members = {r['row']: r['coverage'] for r in inventory if r.get('coverage')}
    for i, row in enumerate(rows):
        ok = bool(row.get('validated_eligible'))
        kind = {'SIGNATURE_MATCH': 'signature', 'MATCH_SCOPED': 'strict_trace'}.get(row['validation'])
        host_row(f'c70:{i:03d}', row, 'C70/' + row['origin'], True, ok, kind,
                 f"validation={row['validation']};validated_eligible={ok}", None, ok, coverage.get(i),
                 f'{C70_ZIP}!{members[i]}' if i in members else None,
                 directory=row.get('directory') or (row.get('coverage_output') and Path(row['coverage_output']).parents[2])
                 or (Path(row['elf']).parent))


def classify(stage, row):
    """Return (passed, pass_kind, gate text, target set or None) for a host stage row."""
    name = row.get('name', '')
    negative = bool(row.get('negative')) or row.get('gate') == 'NEGATIVE_CONTROL' or name.endswith('_negative')
    strict = bool(row.get('strict_pass'))
    if stage.startswith(('mentor_fp', 'directed_closure')):
        return strict, 'strict_trace', f"strict_pass={strict}", None
    if stage.startswith('reaudit_exact') or stage.startswith('reaudit_failed'):
        return False, None, f"validation={row.get('validation')};replay_of_failed_test", set()
    if stage.startswith(('reaudit_directed', 'wt_followup')):
        oracle = row.get('oracle') or {}
        allowed = {'DEV_074_ECALL_TVAL'} if name == 'm_ecall_cause_epc' else set()
        passed = bool(oracle.get('passed') and row.get('dut_completion') and set(row.get('deviations') or []) <= allowed
                      and not negative)
        mode = oracle.get('mode')
        kind = 'strict_trace' if mode in ('strict_trace', 'strict_spike') else 'independent_rvfi'
        targets = set(row.get('target_hits') or {})
        if name == 'compressed_addi16sp_zero':
            targets = set()
        return passed, kind, f"oracle={mode};oracle_passed={oracle.get('passed')};strict_pass={strict}", targets
    target = row.get('target') or []
    target = {target} if isinstance(target, str) else set(target)
    if 'dual_selfcheck_pass' in row:
        passed = bool(row['dual_selfcheck_pass'])
        text = f"gate={row.get('gate')};dual_selfcheck_pass={passed};strict_pass={strict}"
        kind = 'strict_trace' if strict else 'dual_selfcheck'
    else:
        passed = bool(row.get('contract_pass'))
        gate = row.get('gate')
        text = f"gate={gate};contract_pass={passed};strict_pass={strict}"
        kind = 'strict_trace' if strict else ('dut_selfcheck' if gate in ('CVA6_SELF_CHECK', 'CVA6_CONTRACT')
                                              else 'dual_selfcheck')
    return (passed and not negative), kind, text, target


def load_stage(layer, stage, in_chain):
    files = ['results.json']
    if stage.startswith('mentor_fp'):
        files.append('isolated_results.json')
    tag = layer if in_chain else stage
    for filename in files:
        rows = json.loads((REP / stage / filename).read_text())
        for i, row in enumerate(rows):
            if 'elf' not in row or not row.get('elf_sha256'):
                add_record(id=f"{tag}:{'iso' if filename != 'results.json' else ''}{i:03d}", name=row.get('name'), sha256=None,
                           recorded_path=None, layer=layer, in_chain=in_chain, passed=False, pass_kind=None,
                           gate_recorded='NO_ELF_compile_failed', targets=[], credit_rule='target_hits', credited=False,
                           coverage_dat=None, coverage_sha256=None, native_universe=None, rvfi=None, spike=None,
                           recorded_tohost=None, simulator=None, spike_args=[], cycles_cap=None, deviations=[])
                continue
            passed, kind, text, targets = classify(stage, row)
            directory = row.get('directory') or str(REP / stage / 'tests' / row.get('name', ''))
            host_row(f"{tag}:{'iso' if filename != 'results.json' else ''}{i:03d}", row, layer, in_chain, passed, kind, text,
                     targets, passed and in_chain, directory=directory)


def adjudication():
    """finalize.py line credit: c_ebreak target only, despite DEV_074_EBREAK_TVAL."""
    decision = json.loads((REP / 'reaudit_directed_final_20261105T085152Z/adjudicated/decision.json').read_text())
    for rec in RECORDS:
        if rec['layer'] == 'reaudit' and rec['in_chain'] and rec['name'] == 'c_ebreak':
            rec['manual_adjudication'] = decision['additional_credit']
            rec['gate_recorded'] += ';finalize_adjudicated=True;retained=' + ','.join(decision['retained_deviations'])
            rec['passed'] = True
            rec['pass_kind'] = 'manual_adjudication'
            rec['targets'] = sorted(set(rec['targets']) | set(decision['additional_credit']))
            rec['credited'] = True
    return set(decision['additional_credit'])


def round_records():
    roots = [EV, R4 / 'runs']
    chain = {'auto-r2': 'R2', 'auto-final': 'R3', 'r6-deterministic': 'R6', 'r6-windows-ollama': 'R6'}
    deltas = collections.defaultdict(lambda: collections.defaultdict(set))
    for root in roots:
        for fb in sorted(root.rglob('feedback.json')):
            directory = fb.parent
            if not directory.name.startswith('round'):
                continue
            row = json.loads(fb.read_text())
            campaign = directory.parent.name
            rel = directory.relative_to(root)
            prefix = 'host_r4' if root != EV else 'ev'
            record_id = f"{prefix}:{rel}".replace('/', ':')
            stage = chain.get(campaign) if root == EV and str(rel).startswith(('r2/', 'r3/', 'r6/')) else None
            inputs_path = directory / 'replay_inputs.json'
            inputs = json.loads(inputs_path.read_text()) if inputs_path.is_file() else {}
            command = inputs.get('dut')
            digest = row.get('elf_sha256')
            cov = directory / 'logs/round1b/coverage_smoke.dat'
            universe = cov_sha = None
            cov_path = None
            if cov.is_file():
                data = cov.read_bytes()
                universe, cov_sha = load_cov(record_id, data, row.get('native_sha256'))
                cov_path = str(cov)
            native_json = directory / 'native_bins.json'
            if record_id not in HITS and native_json.is_file() and universe is None and not cov.is_file():
                saved = json.loads(native_json.read_text())
                HITS[record_id] = set(saved.get('observed', [])) | set(saved.get('excluded_observed', []))
                cov_path, universe = str(native_json), 'native_bins.json_hits_only'
            gate = row.get('gate')
            passed = gate == 'PASS_SCOPED'
            delta = set(row.get('validated_delta') or [])
            if stage:
                deltas[stage][record_id] = delta
            add_record(id=record_id, name=f"{campaign}/{directory.name}", sha256=digest, recorded_path=None,
                       layer=stage or 'campaign_other', in_chain=bool(stage), passed=passed,
                       pass_kind='campaign_gate' if passed else None, gate_recorded=f"gate={gate};action={row.get('action')}",
                       targets=sorted(delta), credit_rule='validated_delta', credited=bool(delta) and bool(stage),
                       coverage_dat=cov_path, coverage_sha256=cov_sha, native_universe=universe,
                       rvfi=str(directory / 'trace_rvfi_hart_00.dasm') if (directory / 'trace_rvfi_hart_00.dasm').is_file() else None,
                       spike=str(directory / 'spike.log') if (directory / 'spike.log').is_file() else None,
                       recorded_tohost=recorded_tohost(command), simulator=(command or [None])[0],
                       spike_args=(inputs.get('spike') or [None, None])[1:-1],
                       cycles_cap=next((a for a in command or [] if a.startswith('--max-cycles')), None),
                       deviations=(row.get('deviation') or {}).get('deviation_ids') or [],
                       round_dir=str(directory), action=row.get('action'), selected_by=row.get('selected_by'))
    return deltas


def dat_set(data, scope=None):
    bins, _ = native(data)
    hit = {b for b, n in bins.items() if n}
    return hit & scope if scope is not None else hit


def main():
    global FROZEN_KEYS, FROZEN_POLICY
    stage_f = EV / 'wt_stage_f'
    frozen, FROZEN_KEYS = native((stage_f / 'validated.dat').read_bytes())
    observed_f, obs_keys = native((stage_f / 'observed.dat').read_bytes())
    assert obs_keys == FROZEN_KEYS and len(frozen) == 2219
    policy = list(csv.DictReader(io.StringIO((stage_f / 'frozen_policy.tsv').read_text()), delimiter='\t'))
    scope = {r['bin'] for r in policy if r['decision'] == 'include'}
    assert len(scope) == 2020
    validated_f = {b for b in scope if frozen[b]}
    assert len(validated_f) == 1612

    for root, rank in ((EV, 0), (R4 / 'evidence', 4), (R4 / 'runs', 4), (REP, 2)):
        index_loose(root, rank)
    index_archives()

    load_c70()
    for layer, stage, _ in LAYERS:
        if stage:
            load_stage(layer, stage, True)
    for stage in SUPERSEDED:
        load_stage('superseded', stage, False)
    adjudicated = adjudication()
    deltas = round_records()

    # Row ELF paths outside the indexed roots (experiments/, tests/manual_directed/, etc.).
    for rec in RECORDS:
        path = rec.get('recorded_path')
        digest = rec.get('sha256')
        if path and digest and digest not in LOC and Path(path).is_file():
            data = Path(path).read_bytes()
            note_elf(sha(data), data, 2, None, path)
        elif path and digest and Path(path).is_file() and not any(p == path for _, _, p in LOC[digest]):
            data = Path(path).read_bytes()
            if sha(data) == digest:
                note_elf(digest, data, 2, None, path)

    # Chain replay: every recorded validated.dat must equal previous plus the stage rule.
    by_layer = collections.defaultdict(list)
    for rec in RECORDS:
        if rec['in_chain']:
            by_layer[rec['layer']].append(rec)
    with zipfile.ZipFile(C70_ZIP) as z:
        c70_set = dat_set(z.read('scope/cumulative_scoped_validated.dat'))
    c70_rule = set()
    for rec in RECORDS:
        if rec['layer'].startswith('C70/') and rec['credited']:
            c70_rule |= HITS.get(rec['id'], set())
    chain = [dict(layer='C70', raw_validated=len(c70_set), scoped_validated=len(c70_set & scope),
                  added_raw=len(c70_set), rule_equals_recorded=c70_rule == c70_set,
                  unexplained_recorded=sorted(c70_set - c70_rule)[:20], rule_only=sorted(c70_rule - c70_set)[:20])]
    previous = c70_set
    first_layer = {b: 'C70' for b in c70_set}
    credit_of = collections.defaultdict(set)
    for rec in RECORDS:
        if rec['layer'].startswith('C70/') and rec['credited']:
            for b in HITS.get(rec['id'], set()):
                credit_of[b].add(rec['id'])
    for layer, stage, name in LAYERS:
        if stage is None:
            path = REP / 'reaudit_directed_final_20261105T085152Z/adjudicated/validated.dat'
            recorded = dat_set(path.read_bytes())
            rule = set(adjudicated)
            contributors = {b: {r['id'] for r in by_layer['reaudit'] if r['name'] == 'c_ebreak'} for b in adjudicated}
        else:
            recorded = dat_set((REP / stage / name).read_bytes())
            rule = set()
            contributors = collections.defaultdict(set)
            for rec in by_layer[layer]:
                if not rec['credited'] or rec.get('manual_adjudication'):
                    continue
                hits = HITS.get(rec['id'], set())
                bins = hits if rec['credit_rule'] == 'all_hits' else hits & set(rec['targets'])
                rule |= bins
                for b in bins:
                    contributors[b].add(rec['id'])
        predicted = previous | rule
        chain.append(dict(layer=layer, report=stage, raw_validated=len(recorded), scoped_validated=len(recorded & scope),
                          added_raw=len(recorded - previous), rule_equals_recorded=predicted == recorded,
                          unexplained_recorded=sorted(recorded - predicted)[:20], rule_only=sorted(predicted - recorded)[:20]))
        for b in recorded - previous:
            first_layer[b] = layer
        for b, ids in contributors.items():
            credit_of[b] |= ids
        previous = recorded
    final_f_scoped = previous & scope
    chain_ok_f = final_f_scoped == validated_f

    r2_seed = set(json.loads((EV / 'r3_seed/r2_validated_delta.json').read_text()))
    stage_of = {b: 'F' for b in validated_f}
    r_chain = []
    current = set(validated_f)
    for stage, expected_size in (('R2', 7), ('R3', 2), ('R6', 2)):
        union = set()
        for rec_id, delta in deltas[stage].items():
            union |= delta
            for b in delta:
                credit_of[b].add(rec_id)
        new = union - current
        for b in new:
            stage_of[b] = stage
            first_layer[b] = stage
        current |= new
        r_chain.append(dict(stage=stage, delta=sorted(new), count=len(new), expected=expected_size,
                            seed_match=(new == r2_seed) if stage == 'R2' else None))
    assert len(current) == 1623, len(current)

    # Lookup of pass kinds for manual classification.
    records_by_id = {r['id']: r for r in RECORDS}

    def replay_state(rec):
        digest = rec['sha256']
        locations = best_location(digest) if digest else []
        symbol = ELF_BYTES_TOHOST.get(digest)
        tohost = symbol if symbol is not None else rec['recorded_tohost']
        agree = None if symbol is None or rec['recorded_tohost'] is None else symbol == rec['recorded_tohost']
        in_r7 = any(l[0] <= 1 for l in locations)
        ok = bool(locations) and tohost is not None and agree is not False
        return locations, symbol, tohost, agree, in_r7, ok

    elf_entries = []
    replayable_ids, replayable_r7_ids = set(), set()
    for rec in RECORDS:
        locations, symbol, tohost, agree, in_r7, ok = replay_state(rec)
        primary = locations[0] if locations else None
        if ok:
            replayable_ids.add(rec['id'])
            if in_r7:
                replayable_r7_ids.add(rec['id'])
        entry = dict(id=rec['id'], name=rec['name'], path=primary[2] if primary else None,
                     container=primary[1] if primary else None, sha256=rec['sha256'],
                     tohost=f'0x{tohost:x}' if tohost is not None else None, tohost_symbol=symbol is not None,
                     tohost_recorded=f"0x{rec['recorded_tohost']:x}" if rec['recorded_tohost'] is not None else None,
                     tohost_agrees=agree, coverage_dat=rec['coverage_dat'], rvfi=rec['rvfi'], spike=rec['spike'],
                     source_stage=rec['layer'], in_chain=rec['in_chain'], gate_recorded=rec['gate_recorded'],
                     passed=rec['passed'], pass_kind=rec['pass_kind'], credit_rule=rec['credit_rule'],
                     credited_targets=rec['targets'] if rec['credit_rule'] != 'all_hits' else None,
                     native_universe_match=rec['native_universe'], coverage_sha256=rec['coverage_sha256'],
                     simulator=rec['simulator'], spike_args=rec['spike_args'], cycles_cap=rec['cycles_cap'],
                     spike_trace_kind='commit_log' if '-l' in (rec['spike_args'] or []) else 'signature_or_none',
                     deviations=rec['deviations'], replayable=ok, in_r7_workcopy=in_r7,
                     alt_locations=[f'{l[1]}!{l[2]}' if l[1] else l[2] for l in locations[1:6]])
        elf_entries.append(entry)

    # ELF images present on disk with no run record (Cascade intermediates, pre-WT smoke, handover).
    attributed = {r['sha256'] for r in RECORDS if r['sha256']}
    for digest, locations in sorted(LOC.items()):
        if digest in attributed:
            continue
        rows = best_location(digest)
        symbol = ELF_BYTES_TOHOST.get(digest)
        elf_entries.append(dict(id=f'unattributed:{digest[:12]}', name=Path(rows[0][2]).name, path=rows[0][2],
                                container=rows[0][1], sha256=digest, tohost=f'0x{symbol:x}' if symbol is not None else None,
                                tohost_symbol=symbol is not None, tohost_recorded=None, tohost_agrees=None, coverage_dat=None,
                                rvfi=None, spike=None, source_stage='unattributed', in_chain=False, gate_recorded=None,
                                passed=False, pass_kind=None, credit_rule=None, credited_targets=None,
                                native_universe_match=None, coverage_sha256=None, simulator=None, spike_args=[],
                                cycles_cap=None, spike_trace_kind=None, deviations=[], replayable=False,
                                in_r7_workcopy=rows[0][0] <= 1,
                                note='ELF image with no run record: Cascade intermediate, pre-WT smoke or unmerged probe',
                                alt_locations=[f'{l[1]}!{l[2]}' if l[1] else l[2] for l in rows[1:6]]))

    # Bin map.
    supporters = collections.defaultdict(set)
    for rec in RECORDS:
        if rec['passed']:
            for b in HITS.get(rec['id'], ()):
                supporters[b].add(rec['id'])
    bins_out = {}
    unmapped = []
    tallies = collections.Counter()
    by_first_layer = collections.Counter()
    by_stage_noreplay = collections.Counter()
    for b in sorted(current):
        support = sorted(supporters.get(b, ()))
        credit = sorted(credit_of.get(b, ()))
        first_ids = [i for i in credit if first_layer.get(b) == 'C70' and i.startswith('c70:')
                     or records_by_id[i]['layer'] == first_layer.get(b)]
        first_kinds = {records_by_id[i]['pass_kind'] for i in first_ids}
        if b in adjudicated:
            first_kinds = {'manual_adjudication'}
        all_kinds = {records_by_id[i]['pass_kind'] for i in support}
        manual = not (first_kinds & STRICT_KINDS)
        replay = [i for i in support if i in replayable_ids]
        replay_credit = [i for i in credit if i in replayable_ids]
        replay_r7 = [i for i in support if i in replayable_r7_ids]
        strict_support = [i for i in replay if records_by_id[i]['pass_kind'] in STRICT_KINDS]
        strict_chain_credit = [i for i in replay_credit if records_by_id[i]['pass_kind'] in STRICT_KINDS]
        commit_support = [i for i in strict_support if records_by_id[i]['pass_kind'] != 'signature']
        pinned = [i for i in replay if (records_by_id[i]['simulator'] or '').endswith('Variane_native_signature')]
        deviated = sorted({d for i in credit for d in records_by_id[i]['deviations']}) \
            if credit and all(records_by_id[i]['deviations'] for i in credit) else []
        note = []
        if manual:
            note.append('first credit not from a strict differential gate: ' + ','.join(sorted(k or 'none' for k in first_kinds)))
        if not strict_support:
            note.append('no replayable supporter with a strict differential or signature pass')
        if not support:
            note.append('no passing ELF with recorded count>0 for this bin')
        bins_out[b] = dict(stage=stage_of[b], origin_layer=first_layer.get(b), supporting_elfs=support, credit_elfs=credit,
                           manual=manual, first_credit_kinds=sorted(k or 'none' for k in first_kinds),
                           replayable_supporting_elfs=len(replay), replayable_credit_elfs=len(replay_credit),
                           replayable_in_r7=len(replay_r7), strict_replayable_supporters=len(strict_support),
                           commit_trace_replayable_supporters=len(commit_support),
                           pinned_harness_replayable_supporters=len(pinned),
                           supporter_kinds=sorted(k or 'none' for k in all_kinds), credit_deviations=deviated,
                           note='; '.join(note) if note else None)
        by_first_layer[first_layer.get(b)] += 1
        tallies['total'] += 1
        tallies['any_supporter'] += bool(support)
        tallies['replayable_supporter'] += bool(replay)
        tallies['replayable_credit_elf'] += bool(replay_credit)
        tallies['replayable_supporter_in_r7'] += bool(replay_r7)
        tallies['strict_replayable_supporter'] += bool(strict_support)
        tallies['strict_replayable_credit_elf'] += bool(strict_chain_credit)
        tallies['manual'] += manual
        tallies['commit_trace_replayable_supporter'] += bool(commit_support)
        tallies['strict_replayable_supporter_in_r7'] += bool(set(strict_support) & replayable_r7_ids)
        tallies['commit_trace_replayable_in_r7'] += bool(set(commit_support) & replayable_r7_ids)
        tallies['pinned_harness_replayable_supporter'] += bool(pinned)
        tallies['single_replayable_supporter'] += len(replay) == 1
        tallies['credit_only_with_retained_deviation'] += bool(deviated)
        if not support:
            unmapped.append(b)
        if not replay:
            by_stage_noreplay[first_layer.get(b)] += 1

    meta = dict(
        generated_by=str(Path(__file__).resolve()),
        scope='1623 = Stage F 1612 (2020 scope) + R2 7 + R3 2 + R6 2. Static map: no simulator, Spike or LLM was run.',
        definitions=dict(
            supporting_elfs='Any enumerated run with recorded pass (passed=true) and recorded native count>0 for the bin, literal task definition. A contract-only pass here does not imply that run credited the bin.',
            credit_elfs='Chain runs whose own stage rule actually credited the bin (all_hits, target_hits or validated_delta). Superset of first-credit: repeated credits included.',
            manual='True when the first-credit layer has no strict_trace/signature/campaign_gate pass_kind for the bin.',
            replayable='ELF bytes located with sha256 match (file or archive member), tohost known, symbol does not contradict the recorded +tohost_addr. Static only. Replay was not executed.',
            container='null means path is a loose file; otherwise path is a member of the archive. For coverage_dat/rvfi/spike the form archive!member is used.',
            pass_kind='strict_trace: ordered PC/opcode/priv/GPR/FPR to first tohost. signature: arch signature match. campaign_gate: tools/cva6_campaign_wt.py gate(). dual_selfcheck: both sides reach PASS, no trace equality. dut_selfcheck: DUT tohost=1 only. independent_rvfi: per-test oracle on RVFI. manual_adjudication: finalize.py exception.'),
        chain=chain, chain_replay_equals_stage_f=chain_ok_f, r_chain=r_chain, tallies=dict(tallies),
        first_layer_counts=dict(by_first_layer), no_replayable_supporter_by_layer=dict(by_stage_noreplay),
        coverage_issues=dict(COVERAGE_ISSUES),
        stage_f_validated_sha256=sha((stage_f / 'validated.dat').read_bytes()),
        elf_records=len(RECORDS), elf_entries=len(elf_entries), distinct_elf_sha=len(LOC))
    OUT.write_text(json.dumps(dict(_meta=meta, elfs=elf_entries, bins=bins_out, unmapped_bins=unmapped),
                              separators=(',', ':')) + '\n')
    print(json.dumps({k: meta[k] for k in ('chain', 'chain_replay_equals_stage_f', 'r_chain', 'tallies', 'first_layer_counts',
                                           'no_replayable_supporter_by_layer', 'coverage_issues', 'elf_records',
                                           'elf_entries', 'distinct_elf_sha')}, indent=1))


if __name__ == '__main__':
    sys.dont_write_bytecode = True
    main()
