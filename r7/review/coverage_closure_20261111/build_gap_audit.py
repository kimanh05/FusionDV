#!/usr/bin/env python3
"""Read-only R7 closure audit. Never invokes generators, solvers, DUTs or models.

Writes only a new output directory; does not edit checkpoints or credit evidence.
"""
import argparse
import collections
import csv
import hashlib
import json
from pathlib import Path
import re
import statistics
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'fusiondv-cva6-integration-v110/tools'))
import cva6_hole_analysis as analysis
import cva6_oracle as oracle
import fusiondv_orchestrate as orch


def read(path):
    return json.loads(path.read_text())


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def matches_issue(bin_id, issue):
    rule = issue.get('affected_bins_or_groups', {})
    exact = {x['id'] for x in issue.get('bin_summary', {}).get('bins', [])}
    if bin_id in exact or bin_id in rule.get('ids', []):
        return True
    if rule.get('regex') and re.search(rule['regex'], bin_id):
        return True
    import fnmatch
    return any(fnmatch.fnmatchcase(bin_id, g if '*' in g else g + '.*') for g in rule.get('groups', []))


def classify(required, eligible, known_block, sampler_block, observed, audit):
    # One primary category for arithmetic, with all independent barriers retained as tags.
    if eligible:
        return 'EXISTING_VALIDATION_EVIDENCE_NOT_IN_CHECKPOINT'
    if required & oracle.NO_REFERENCE:
        return 'INDEPENDENT_ORACLE_MISSING'
    if known_block:
        return 'KNOWN_ISSUE_BLOCKING_CURRENT_CREDIT'
    if sampler_block:
        return 'SAMPLER_CONTRADICTION_REVIEW'
    if audit.get('reason'):
        return 'AUDIT_GATE_OR_REFERENCE_BLOCKER'
    if observed:
        return 'HIT_BUT_NO_CURRENT_VALIDATION_PROOF'
    return 'STIMULUS_OR_REACHABILITY_UNRESOLVED'


def proposals(group, point):
    # These are engineering options, NOT executable capabilities or reachability claims.
    if group in ('cg_f_ext_conv', 'cg_d_ext_conv'):
        return ('Constrained directed FP operands/rounding + independent exact FP reference; '
                'DRVFuzz/Cascade only where the current route and opcode pool allow.',
                'SMT bit-vector/FP predicate or pinned fpnew_cast_multi cover; module-to-ISA lift required.',
                '0.5–3 engineer-days per reusable conversion family; solver/replay time unmeasured')
    if group == 'cg_memory_map':
        return ('Directed effective address/size/access type; separate real DUT map from matrix map. '
                'PMP denial may realize access_fault without pretending that an absent device exists.',
                'Address/PMP constraint generation is compact; device/bus/debug behavior needs an actual environment model.',
                '2–10 engineer-days per map/oracle family; unsupported-device fidelity may require separate TB work')
    if group == 'cg_fence_t':
        return ('Directed custom-0/CSR/controller scenarios with an independent PULP-specific oracle; '
                'current Spike gate cannot be silently bypassed.',
                'Reduced controller/CSR cover possible with fairness/flush assumptions; witness is not architectural credit.',
                '3–10 engineer-days for a controller/oracle slice, integration unmeasured')
    if group in ('cg_sv39', 'cg_pmp', 'cg_exception', 'cg_privilege', 'cg_atomic_permission'):
        return ('Directed page tables/PMP/privilege/trap setup with exact preconditions; known issue cases diagnostic only. '
                'PyFlow machine-mode/Cascade/DRVFuzz are not generic setup backends.',
                'PMP/CSR/MMU predicate slices or Z3 address/PTE constraints; model the surrounding exception priority. '
                'Do not register a new BMC target before an end-to-end contract is validated.',
                '1–5 engineer-days per setup family; MMU/priority integration can take longer')
    if group in ('cg_interrupt', 'cg_trap_vector', 'cg_trap_context'):
        return ('Directed CSR-controlled pending sources where writable; MEIP/device injection and synchronized reference '
                'require explicit harness support. Check post-trap sample timing and vector alignment.',
                'Small IRQ-priority/delegation cover possible, but replay requires realizable pending bits and cause/EPC/TVAL.',
                '1–5 engineer-days for software sources; 5–15 for external IRQ synchronization/oracle')
    if group in ('cg_csr', 'cg_perf', 'cg_fp_ctrl'):
        return ('Directed CSR read/write/sequence; distinguish implemented state, implementation-dependent IDs, '
                'custom CSRs and nondeterministic counters. Reuse historical tests before writing new ones.',
                'CSR WARL/counter relational slice or finite bit-vector sequence; custom state needs independent oracle.',
                '0.5–3 engineer-days for simple predicates; 3–7 for a reusable reference/oracle')
    if group == 'cg_compressed':
        return ('Directed exact encoding/trap for C.EBREAK; C.NOP boundary cases require sampler-semantic review, not random reruns.',
                'Finite decode/immediate predicate useful; resolve contradictory classification before a cover run.',
                '0.5–2 engineer-days; replay time unmeasured')
    if group in ('cg_superscalar', 'cg_reset_boot', 'cg_fence'):
        return ('Directed event/sequence plus independent timing/event checker and compare-window contract. '
                'A raw hit or DUT self-check alone does not meet current validation.',
                'Bounded local event/controller checks possible; not full-core proof or unchanged-oracle credit.',
                '2–7 engineer-days for checker/window validation')
    return ('Review exact decoder and known issue before choosing stimulus.',
            'Targeted decode cover only after precise predicate/source binding.',
            '1–5 engineer-days; confidence low until predicate review')


def applicability(group, bin_id, known, sampler_block):
    if sampler_block:
        return 'IN_SCOPE_BUT_SAMPLER_SEMANTICS_CONFLICT; not automatically N/A'
    if group in ('cg_memory_map', 'cg_atomic'):
        return 'IN_SCOPE; matrix-region meaning may differ from DUT map; per-bin device applicability unresolved'
    if group == 'cg_superscalar':
        return 'IN_SCOPE; single-issue and 2 commit ports do not make retire_2 automatically N/A'
    if group in ('cg_fence_t', 'cg_fp_ctrl'):
        return 'IN_SCOPE; PULP custom feature exists; architectural reference support is separate'
    if known:
        return 'IN_SCOPE; feature applicability does not imply a bug-dependent expected outcome is reachable'
    return 'IN_SCOPE_BY_FROZEN_R7_POLICY; architectural/sampler preconditions still require the cited evidence'


def campaign_summary_paths(root):
    return (list((root/'r7/bench/runs').glob('*/*/*/seed*/summary.json'))
            + list((root/'r7/runs').glob('*/*/summary.json')))


def build(out):
    out.mkdir(parents=True, exist_ok=False)
    keys, scope, obs, val, meta = orch.load_checkpoint('R7')
    holes = scope - val
    assert len(holes) == 396 and len(val) == 1539 and len(scope) == 1935
    old = read(ROOT/'r7/index/index_2.json')
    ledger = read(ROOT/'r7/audit_result/ledger.json')
    provenance = read(ROOT/'r7/provenance/credit_provenance.json')
    elf = {e['id']: e for e in provenance['elfs']}
    issues = read(ROOT/'r7/knowledge/known_issues.json')['entries']
    table, boot = orch.wt.oracle_tables()
    registry, _ = orch.fb.load_registry()
    blocked, _ = orch.known_issue_bins(scope, orch.KNOWLEDGE['R7']['blocking'])
    # Only existing registered target names are used here. No generator/solver preflight invocation.
    registered = set(orch.wt.state.PROPERTIES)
    bmc_open = {b for b in holes & registered if getattr(orch.wt.state.PROPERTIES[b], 'auto_eligible', True)}
    routes = orch.route(holes, registry, table, blocked, bmc_open, old['holes'])
    audits = collections.defaultdict(list)
    inputs = set()
    sources = {p.name:p for p in (ROOT/'r7/build/src-r7/src/cov').glob('*.sv')}
    for p in sorted((ROOT/'r7/audit').glob('*/summary.json')):
        inputs.add(p)
        run = read(p)
        intersect = holes & set(run.get('hits') or {})
        if not intersect:
            continue
        blockers = oracle.run_blockers(run.get('dut_success'), run.get('spike_rc') == 0,
                                      run.get('classes'), run['deviation'])
        for b in intersect:
            missing = oracle.unmet(b, table, run['classes'], run['hits'][b], boot)
            audits[b].append(dict(source=str(p.relative_to(ROOT)), ids=run['ids'], count=run['hits'][b],
                run_blockers=blockers, unmet=missing, credit_eligible=not blockers and not missing,
                test_names=[elf.get(i,{}).get('name',i) for i in run['ids']]))
    directed = collections.defaultdict(list)
    for p in sorted((ROOT/'evidence/r3_audit_reports').glob('*/results.json')):
        inputs.add(p)
        data = read(p)
        rows = data if isinstance(data,list) else data.get('results',[])
        for index,row in enumerate(rows):
            if not isinstance(row,dict):
                continue
            named=[]
            for k in ('requested_bins','target','targets','target_ids'):
                v=row.get(k,[])
                named += [v] if isinstance(v,str) else [x for x in v if isinstance(x,str)] if isinstance(v,list) else []
            for b in holes:
                exact=b in named
                family=any(b.startswith(t+'_x_') for t in named)
                if not exact and not family:
                    continue
                times={k:v.get('seconds') for k,v in row.items() if isinstance(v,dict) and isinstance(v.get('seconds'),(float,int))}
                directed[b].append(dict(source=str(p.relative_to(ROOT)), row=index, name=row.get('name'),
                    targeting='EXACT_REQUESTED' if exact else 'FAMILY_REQUESTED',
                    validation=row.get('validation'), elf_sha256=row.get('elf_sha256'),
                    dut_completed=row.get('dut_completion'), historical_seconds=times,
                    caveat='Old simulator/reference may differ; requested target is not proof of a hit or validated gain.'))
    campaign = collections.defaultdict(list)
    paths=campaign_summary_paths(ROOT)
    for p in sorted(paths):
        summary=read(p)
        cp=summary.get('checkpoint')
        if cp != 'R7':
            continue
        event=p.with_name('events.jsonl')
        if not event.exists():
            continue
        inputs.update((p,event))
        with event.open() as f:
            for line in f:
                row=json.loads(line)
                if row.get('type')!='attempt':
                    continue
                hit=holes & set(row.get('new_validated',[]))
                for b in hit:
                    campaign[b].append(dict(source=str(event.relative_to(ROOT)), index=row.get('index'),
                        backend=row.get('backend'), knobs=row.get('knobs'), gate=row.get('gate'),
                        seconds=row.get('seconds'), t=row.get('t'),
                        within_budget=row.get('t',1e99)<=summary.get('budget_seconds',summary.get('seconds',0)),
                        caveat='Recorded campaign validation, never merged into frozen R7 credit.'))
    history=collections.defaultdict(list)
    for h in old['history']:
        for b in holes & (set(h.get('target_ids') or [])|set(h.get('validated_delta') or [])):
            history[b].append(h)
    rows=[]
    for b in sorted(holes):
        group,point,label=b.split('.',2)
        native=dict(field.split('\x02',1) for field in keys[b].split('\x01') if field)
        p=sources[Path(native['f']).name];inputs.add(p)
        sampler=analysis.sampler(p.read_text(),native,b)
        sampler['fp_mask']=analysis.fp_mask(sampler)
        hpm=re.search(r'hpm\[(\d+)\]',label)
        if group=='cg_perf' and point=='cp_hpm_scenario' and hpm:
            if not re.search(r'bins\s+hpm\[\]\s*=\s*\{\[3:31\]\}',p.read_text()):
                raise ValueError('HPM native index definition changed')
            n=int(hpm[1])
            if not 0<=n<=28:raise ValueError('HPM array index out of range')
            sampler['array_index_resolution']=dict(native_index=n,hpm_counter=3+n,
                evidence='perf_cov.sv:cp_hpm_index bins hpm[]={[3:31]}; ascending singleton array indexing; r7/scope/ignore_set.json:meta.method')
        legacy=old['holes'].get(b)
        sampler_block=(sampler['fp_mask'] is not None and not sampler['fp_mask']['can_emit']) or (
            legacy is not None and legacy['status'] in ('UNREACHABLE_PROVEN','SAMPLER_NATIVE_MISMATCH'))
        issue_rows=[dict(id=i['id'],kind=i.get('kind'),status=i.get('status'),title=i['title'],
                         evidence=i.get('evidence'),planning=i.get('consequence_for_planning')) for i in issues if matches_issue(b,i)]
        required=oracle.required_classes(b,table)
        primary=classify(required,bool(ledger['new_eligible'].get(b)),blocked.get(b),sampler_block,b in obs,ledger['results'].get(b,{}))
        potential,formal,cost=proposals(group,point)
        tags=[]
        if required & oracle.NO_REFERENCE:tags.append('NO_REFERENCE_ORACLE')
        if blocked.get(b):tags.append('KNOWN_ISSUE_ROUTING_BLOCK')
        if sampler_block:tags.append('SOURCE_PREDICATE_CONTRADICTION_REVIEW')
        if legacy:tags.append('LEGACY_'+legacy['status'])
        if campaign[b]:tags.append('EXISTING_CAMPAIGN_GAIN_NOT_PROMOTED')
        doc_links=[]
        for cov_id in old['crosswalk']['by_native'].get(b, []):
            doc=old['documents']['COV'][cov_id]
            fields=doc['fields']
            doc_links.append(dict(cov_id=cov_id,feature_ids=fields.get('Feature ID'),
                testplan_ids=fields.get('Testplan ID'),test_sequence=fields.get('Test / Sequence'),
                source=doc['source'],confidence='PARTIAL_NAME_LINK_ONLY; cross-DUT semantic equivalence unverified'))
        row=dict(bin_id=b,feature_group=group,point=point,label=label,document_links=doc_links,
            frozen_status='OPEN_VALIDATED_HOLE', observed_baseline=b in obs,
            pending_audit=b in ledger['results'] and ledger['results'][b]['verdict']=='PENDING',
            applicability=applicability(group,b,issue_rows,sampler_block),
            source=str(p.relative_to(ROOT)),source_sha256=digest(p),native_key_sha256=hashlib.sha256(keys[b].encode()).hexdigest(),
            trigger=sampler,old_inventory_evidence=legacy,
            required_oracle_classes=sorted(required),no_reference_classes=sorted(required&oracle.NO_REFERENCE),
            primary_gap=primary,tags=tags,known_issues=issue_rows,
            old_credit_audit=ledger['results'].get(b),existing_new_eligible=ledger['new_eligible'].get(b),
            audit_runs=audits[b],historical_requested_tests=directed[b],
            legacy_campaign_history=history[b],r7_campaign_validated_gains=campaign[b],
            testcase_status='EXPLICIT_REQUEST_FOUND' if directed[b] or history[b] else 'AUDIT_HIT_ONLY' if audits[b] else 'NO_LINK_FOUND_NOT_PROOF_NO_TEST',
            current_executable_routes=routes[b]['options'],current_no_route_reason=routes[b]['reason'],
            current_bmc_target_registered=b in registered,current_bmc_available=b in bmc_open,
            proposed_stimulus=potential,formal_assessment=formal,
            method_assessments={
                'DRVFuzz': [x for x in routes[b]['options'] if x.startswith('DRVFUZZ')] or ['NO_CURRENT_ROUTE; not an unreachability proof'],
                'Cascade': [x for x in routes[b]['options'] if x.startswith('CASCADE')] or ['NO_CURRENT_ROUTE; privilege/custom setup needs a new verified contract'],
                'RISCV_DV_PyFlow': 'REFERENCE_ONLY; machine-mode ISA/testlist audit required; no exact-hole contract integrated',
                'DIRECTED': potential + ' Not an admitted main backend in current Agent-only schema.',
                'CONSTRAINT_BASED': 'Potential offline predicate/operand synthesis; no new executable backend authorized',
                'FORMAL_BMC': formal},
            proposals_are_integrated=False,engineering_cost_estimate=cost,
            historical_runtime_samples=[v for d in directed[b] for v in d['historical_seconds'].values()]+[x['seconds'] for x in campaign[b] if isinstance(x.get('seconds'),(int,float))],
            confidence='HIGH_EXISTING_AUDIT_WITNESS' if ledger['new_eligible'].get(b) else 'MEDIUM_SOURCE_PREDICATE' if sampler['all_terms_resolved'] else 'LOW_PARTIAL_TERM_RESOLUTION',
            caveat='Confidence describes evidence/classification, never a probability that closure will succeed. No route does not mean unreachable.')
        rows.append(row)
    priority_ids=sorted(b for b in holes if b in ledger['new_eligible'])
    extra=['cg_compressed.cp_c_ctrl_opcode.c_ebreak',
           'cg_perf.cp_counter_scenario.mcountinhibit_IR1_stops_instret',
           'cg_perf.cp_hpm_access.machine_write',
           'cg_interrupt.cp_msip_eligibility_scenario.source_cleared_no_retrigger',
           'cg_pmp.cp_na4_attempt_outcome.write_attempted',
           'cg_pmp.cp_na4_attempt_outcome.A_field_unchanged',
           'cg_pmp.cp_na4_attempt_outcome.no_trap',
           'cg_csr.cp_id_csr.mvendorid','cg_csr.cp_id_csr.marchid']
    priority_ids+=extra
    assert len(priority_ids)==20 and set(priority_ids)<=holes
    lookup={x['bin_id']:x for x in rows}
    for rank,b in enumerate(priority_ids,1):
        lookup[b]['priority_rank']=rank
        lookup[b]['priority_tier']='A_EXISTING_EVIDENCE_REVIEW' if b in ledger['new_eligible'] else 'B_CONDITIONAL_SCENARIO_OR_REFERENCE_REPAIR'
    groups={g:dict(total=sum(x['feature_group']==g for x in rows),
                   no_reference=sum(x['feature_group']==g and bool(x['no_reference_classes']) for x in rows),
                   observed=sum(x['feature_group']==g and x['observed_baseline'] for x in rows),
                   pending=sum(x['feature_group']==g and x['pending_audit'] for x in rows)) for g in sorted(set(x['feature_group'] for x in rows))}
    summary=dict(checkpoint='R7',denominator=len(scope),validated=len(val),open=len(rows),target=1742,needed=1742-len(val),
        no_reference=sum(bool(x['no_reference_classes']) for x in rows),
        current_contract_upper_bound=len(val)+sum(not x['no_reference_classes'] for x in rows),
        audit_new_eligible_not_promoted=sum(bool(x['existing_new_eligible']) for x in rows),
        groups=groups,primary_gaps=dict(collections.Counter(x['primary_gap'] for x in rows)),
        pending=sum(x['pending_audit'] for x in rows),legacy_index_missing=sum(x['old_inventory_evidence'] is None for x in rows),
        current_routable=sum(bool(x['current_executable_routes']) for x in rows),
        campaign_gain_bins=sum(bool(x['r7_campaign_validated_gains']) for x in rows),
        document_counts={k:len(v) for k,v in old['documents'].items()},
        verified_document_crosswalks=len(old['crosswalk']['verified']),
        sampler_parse_complete=len(rows),all_terms_resolved=sum(x['trigger']['all_terms_resolved'] for x in rows),
        audit_summaries_scanned=len(list((ROOT/'r7/audit').glob('*/summary.json'))))
    static=['r7/index/index_2.json','r7/audit_result/ledger.json','r7/provenance/credit_provenance.json',
            'r7/scope/scope_effect.json','r7/scope/ignore_set.json','r7/knowledge/known_issues.json','r7/knowledge/dut_profile.json','fusiondv-cva6-integration-v110/configs/backend_capabilities.json',
            'fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json','fusiondv-cva6-integration-v110/configs/wt_scope_r7.json',
            'fusiondv-cva6-integration-v110/configs/wt_oracle_classes.json','fusiondv-cva6-integration-v110/configs/wt_boot_baseline.json']
    inputs.update(ROOT/n for n in static)
    for name,data in [('holes_396.json',rows),('priority_20.json',[lookup[b] for b in priority_ids]),('summary.json',summary),
                      ('input_sha256.json',{str(p.relative_to(ROOT)):digest(p) for p in sorted(inputs)})]:
        (out/name).write_text(json.dumps(data,indent=2,ensure_ascii=False)+'\n')
    fields=['bin_id','feature_group','point','label','primary_gap','pending_audit','observed_baseline','applicability',
            'current_executable_routes','current_no_route_reason','required_oracle_classes','no_reference_classes','testcase_status',
            'source','source_sha256','trigger','document_links','method_assessments','known_issues','historical_requested_tests','audit_runs','r7_campaign_validated_gains',
            'proposed_stimulus','formal_assessment','engineering_cost_estimate','historical_runtime_samples','confidence']
    for name,data in [('holes_396.tsv',rows),('priority_20.tsv',[lookup[b] for b in priority_ids])]:
        with (out/name).open('w',newline='') as f:
            w=csv.DictWriter(f,fieldnames=fields,delimiter='\t',extrasaction='ignore');w.writeheader()
            for row in data:w.writerow({k:json.dumps(v,ensure_ascii=False) if isinstance(v,(dict,list)) else v for k,v in row.items() if k in fields})
    compact=['bin_id','feature_group','primary_gap','observed_baseline','pending_audit','condition',
             'source','required_oracle_classes','current_executable_routes','audit_hit_runs','requested_tests',
             'new_eligible','confidence','engineering_cost_estimate']
    with (out/'holes_396_compact.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=compact,delimiter='\t');w.writeheader()
        for row in rows:
            x={k:row.get(k) for k in compact}
            x.update(condition=row['trigger']['point']+'; '+row['trigger']['declaration'],
                     source=row['source']+':'+str(row['trigger']['line']),audit_hit_runs=len(row['audit_runs']),
                     requested_tests=len(row['historical_requested_tests']),new_eligible=bool(row['existing_new_eligible']))
            w.writerow({k:json.dumps(v,ensure_ascii=False) if isinstance(v,(dict,list)) else v for k,v in x.items()})
    print(json.dumps(summary,ensure_ascii=False,indent=2))


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    build(ap.parse_args().out.resolve())
