"""Evidence and FL traceability for E1 fl_trap runs; never merges coverage."""
import csv, hashlib, json, re, shutil
from pathlib import Path

GROUPS=['cg_trap_context','cg_memory_map','cg_sv39','cg_pmp','cg_csr','cg_exception','cg_trap_vector','cg_perf','cg_wfi']

def digest(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def values(row): return {re.sub(r'\d+$','',k):v for k,v in row.items()}
def save_tsv(p, rows):
    if not rows:return
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter='\t');w.writeheader();w.writerows(rows)

def create_report(summary_path, baseline):
    p=Path(summary_path);out=p.parent;d=json.loads(p.read_text())
    if not (out/'fl_mapping.json').is_file():return
    mapping=json.loads((out/'fl_mapping.json').read_text())
    prior=set();prior_reports=d['manifest']['prior_e1_reports']
    for old in prior_reports:
        assert digest(old['path'])==old['sha256']
        prior.update(json.loads(Path(old['path']).read_text()).get('candidate_new_bin_names',[]))
    e0={k for k,v in baseline.items() if v>0};clean=set(d['candidate_new_bin_names'])
    before=e0|prior;after=before|clean
    assert len(after)==d['cumulative_potential_total']
    sources=[values(r) for r in mapping['all_fl_requirements']]
    fl={r['A']:r for r in sources if r.get('A','').startswith('FL-')}
    matrix=[values(r) for r in mapping['review_matrix_rows']]
    stats=[]
    for g in GROUPS:
        bins={k for k in baseline if k.startswith(g+'.')}
        stats.append({'group':g,'e0':len(bins&e0),'before_e1':len(bins&before),'after_e1':len(bins&after),'total':len(bins),'incremental':len((after-before)&bins)})
    save_tsv(out/'group_delta.tsv',stats)
    # Only map native points that actually appear in the user's matrix row.
    holes=[]
    for k in sorted(set(baseline)-after):
        g,cp,*_=k.split('.')
        if g not in GROUPS:continue
        candidates=[r for r in matrix if r.get('J')==g and cp in re.findall(r'(?:cp_|cross_)[A-Za-z0-9_]+',r.get('K',''))]
        state='FL_REQUIREMENT_STIMULUS_PENDING' if candidates else 'MAPPING_GAP_REQUIRES_REVIEW'
        reason='No new stimulus yet; feasibility is not a waiver. Exact matrix-point match only.'
        if 'cause0_instruction_address_misaligned' in k:
            state='UNREACHABLE_NORMAL_FLOW';reason='FL-063/TP-035: C extension IALIGN=16; NA bin retained in raw universe. No exclusion applied.'
        elif k.endswith('target_mismatch'):
            state='CHECKER_FAILURE_NOT_COVERAGE_GOAL';reason='trap_cov.sv ignore_bins target_mismatch; retained by native reader; never induce failure for coverage.'
        elif 'Direct_x_PC_equals_BASE_plus_4xcause' in k:
            state='IMPOSSIBLE_CROSS';reason='trap_cov: Direct target is BASE, BASE+4*cause classification only for vectored IRQ.'
        elif re.search(r'stvec_x_(MSIP_3|MTIP_7|MEIP_11)$',k):
            state='UNREACHABLE_CONFIG';reason='trap_cov NA m_irq_to_stvec; machine-level interrupt delegation mask excludes these sources.'
        elif g=='cg_pmp' and ('pmpcfg2' in k or re.search(r'(?:entry|pmpaddr)\[(?:8|9|1[0-5])\]',k)):
            state='CONFIG_MISMATCH_REQUIRES_REVIEW';reason='FL-050 requires16 entries; deployed NrPMPEntries=8. CSR-address sampling may still hit despite absent storage/enforcement; a hit does not validate bank.'
        elif k in {'cg_trap_context.cp_tval_payload_class.PC','cg_trap_context.cp_tval_payload_class.zero'}:
            state='KNOWN_TVAL_DEVIATION_REVIEW'
            reason='FL-067 requires EBREAK PC and ECALL/IRQ zero. exception_cov documents DEV_074_EBREAK/ECALL/IRQ_TVAL for ZERO_TVAL=0. Do not count scenario-mode substituted bins as conformance.'
        elif g=='cg_memory_map':
            state='ENVIRONMENT_MAP_REVIEW_REQUIRED';reason='FL-043..049 map targets VtCPU; native PULP collector has selectable map. Check exact build map, physical devices, boundary and bus-error behavior before access.'
        elif g=='cg_sv39':
            reason='FL-056..062 remain in scope. Need satp readback or page-table/PMP/privilege setup; no Sv39 translation test executed in this batch.'
        elif g=='cg_wfi':
            state='STIMULUS_PENDING_WITH_WAKEUP_PLAN';reason='Collector sampled SRET in this run. WFI cases untested; decoder U WFI illegal, S TW gate; CLINT connected. Plan pending/wakeup and bounded timeout before WFI.'
        elif g=='cg_perf':
            reason='Collector works: four machine counter bins hit in this run. Other read/write/inhibit/gate/HPM scenarios still need explicit stimulus.'
        elif 'priority_scenario' in k or 'fault_combination' in k:
            state='INSTRUMENTATION_SETUP_REQUIRED';reason='Sampling uses tb_fault_setup_pc/mask for controlled competing faults. Assembly alone does not drive that hook; no setup asserted here.'
        holes.append({'bin':k,'fl_id':';'.join(sorted({r.get('B','') for r in candidates})) or 'UNVERIFIED',
          'cov_id':';'.join(r.get('A','') for r in candidates),'testplan_id':';'.join(sorted({r.get('C','') for r in candidates})),
          'classification':state,'reason':reason,'waiver_applied':False})
    save_tsv(out/'coverage_hole_review.tsv',holes)
    trace=[]
    for row in d['results']:
        scratch='scratch_misaligned' in row['test']
        specs=(
          [('FL-037','COV-045','TP-023',r'^cg_trap_context\.(cp_scratch|cross_scratch)', 'M mode; both scratch CSRs writable','0/all ones/64 walking ones to mscratch and sscratch; compare every readback'),
           ('FL-064','COV-071','TP-035',r'^cg_exception\.cp_load_exception_scenario.normal_load_cause4', 'Bare; aligned RAM with +1 offset','LD at payload+1; handler checks mcause4/mepc/mtval/MPP'),
           ('FL-065','COV-072','TP-035',r'^cg_exception\.(cp_store_exception_scenario.store_cause6|cp_mem_side_effect)', 'Bare; sentinel and adjacent dword initialized','SD at payload+1; handler checks cause6/PC/VA; both dwords unchanged'),
           ('FL-067','COV-074','TP-036',r'^cg_exception\.cp_tval_contract_scenario.misaligned_faulting_VA','Misaligned LD/SD','xtval must equal payload+1 exactly'),
           ('FL-036','COV-044','TP-022',r'^cg_trap_vector\.', 'mtvec MODE1; 256-byte aligned BASE','Synchronous exception reaches first instruction at BASE; handler checks trap context'),
           ('FL-081','COV-088','TP-045',r'^cg_perf\.cp_counter_scenario\.', 'M mode; counting enabled at reset','Read mcycle/minstret twice separated by16 NOPs; later value must increase')]
          if scratch else
          [('FL-037','COV-045','TP-023',r'^cg_trap_context\.(cp_target_priv|cp_context_field|cross_target_priv|cp_tval_payload)', 'Bare; PMP0 TOR RWX; U origin','Exact M then S xepc/xcause2/xtval0xffffffff; xPP=U'),
           ('FL-038','COV-046','TP-023',r'^cg_trap_context\.cp_delegation_scenario.U_exception_', 'medeleg2=0 then1; PMP allows handler/program','U illegal to M; M sets delegation; next U illegal to S'),
           ('FL-063','COV-070','TP-035',r'^cg_exception\.cp_instruction_exception_cause.cause2','U; 32bit illegal encoding0xffffffff','Cause2; exact fault PC and instruction tval'),
           ('FL-067','COV-074','TP-036',r'^cg_exception\.cp_tval_contract_scenario.illegal_','Illegal encoding0xffffffff','Read mtval/stval and compare encoding exactly'),
           ('FL-036','COV-044','TP-022',r'^cg_trap_vector\.', 'mtvec/stvec MODE1 and aligned BASE','Synchronous M/S exceptions enter BASE; no interrupt-vector offset tested'),
           ('FL-005','COV-041','TP-021',r'^cg_privilege\.', 'MPP=U; SPP=U','MRET into U, trap M, MRET U, trap S, SRET resumes user_done'),
           ('FL-034','COV-042','TP-021',r'^cg_privilege\.', 'xepc set to controlled return PCs','Partial xRET sequence; interrupt stack/MPRV set-and-clear scenarios not fully tested')])
        for fid,cov,tp,pattern,pre,stim in specs:
            # Correct cross references from actual matrix; never trust constants blindly.
            matches=[r for r in matrix if r.get('A')==cov and fid in r.get('B','')]
            if not matches:
                matches=[r for r in matrix if fid in r.get('B','')]
                cov=';'.join(r.get('A','') for r in matches) or 'UNVERIFIED'
            tp=';'.join(sorted({r.get('C','') for r in matches})) or 'UNVERIFIED'
            native=sorted(k for k in baseline if re.search(pattern,k))
            hit=set(row.get('new_bin_names',[]))
            trace.append({'fl_id':fid,'expected_behavior':fl.get(fid,{}).get('E','MISSING'),
              'cov_id':cov,'testplan_id':tp,'mapping_scope':'partial behavior; group extras not requirement closure',
              'coverage_group_bins':';'.join(native),'holes_before':';'.join(k for k in native if k not in before),
              'preconditions':pre,'stimulus':stim,'directed_test':row['test'],
              'checker':'embedded exact self-check; RTL tohost success; Spike exit0; RVFI-Spike trace diff NOT_RUN',
              'result':row['status'],'incremental_clean_bins':';'.join(k for k in native if k in hit and k not in before),
              'deviations':';'.join(row.get('deviations',[])),'closure':'PARTIAL_NOT_CLOSED'})
    save_tsv(out/'fl_traceability.tsv',trace)
    evidence=[]
    for f in out.rglob('*'):
        if f.is_file() and f.suffix in {'.S','.elf','.log','.dat','.ld','.json','.tsv'} and f.name!='evidence_manifest.json':
            evidence.append({'path':str(f.relative_to(out)),'sha256':digest(f),'bytes':f.stat().st_size})
    source_pins=[]
    cva=Path(d['results'][0]['rtl_command'][0]).parent.parent
    for f in sorted((cva/'src/cov').glob('*')):
        if f.is_file():source_pins.append({'path':str(f),'sha256':digest(f)})
    (out/'evidence_manifest.json').write_text(json.dumps({'seed':d['manifest']['seed'],'artifacts':evidence,'sampling_source_hashes':source_pins,'fl_sources':mapping['sources']},indent=2))
    lines=['# E1 theo Feature List v2.1','',
      f"Seed: {d['manifest']['seed']}. Test: {len(d['results'])}. E0: 856/2275, hash không đổi.",
      f"Trước batch: {len(prior)} bin E1 unique. Batch: {len(clean)} candidate so với E0, incremental {len(clean-before)}. Tổng tiềm năng: {len(after)}/2275. Không merge.",'',
      '| Nhóm | E0 | Trước batch | Sau batch | Tăng thêm | Tổng bins |','|---|---:|---:|---:|---:|---:|']
    lines += [f"| {r['group']} | {r['e0']} | {r['before_e1']} | {r['after_e1']} | {r['incremental']} | {r['total']} |" for r in stats]
    lines += ['', '## Nguồn FL và giới hạn', '',mapping['source_selection'],
      *[f"- {r['path']} — SHA256 `{r['sha256']}`" for r in mapping['sources']], '',
      mapping['feasibility'],mapping['config_deviation'],
      'Không coi số coverage của workbook 28/10 là E0 hiện tại; số thật lấy từ native E0 + toàn bộ E1. Mapping hierarchy VtCPU chỉ là nguồn requirement; sampling dùng PULP src/cov/cva6_cov_bind.sv.',
      '', '## Kết quả và verification', '',
      *[f"- {r['test']}: {r['status']}; Spike rc={r.get('spike_rc')}, RTL rc={r.get('rtl_rc')}; tohost={r.get('tohost_addr')}; deviation={r.get('deviations')}; incremental vs prior={len(r.get('incremental_bin_names_vs_prior_e1',[]))}." for r in d['results']],
      'Đây là dual self-check; chưa đối chiếu RVFI-Spike trace hay signature giữa hai model. Candidate không phải FL closure. Không chỉnh E0/FL/ba run cũ.',
      'Misaligned LD/SD đã có bin hit từ E0: lần này xác nhận hành vi, không nhận gain exception mới.',
      'cg_perf:4/259 nhờ stimulus đọc machine counter; chưa có bằng chứng collector hỏng. cg_wfi:1/11 do SRET TSR0; chưa chạy WFI. CLINT có nối timer_irq/ipi; cần chuẩn bị pending/wakeup trước thử WFI.',
      '', '## Traceability và hole review', '',
      'fl_traceability.tsv: FL-ID → expected behavior → COV/TP → exact bins/hole → precondition/stimulus → test → checker → result. coverage_hole_review.tsv giữ UNVERIFIED khi matrix không có exact point mapping.',
      'Hole review là đánh giá để chuẩn bị stimulus, không phải waiver. Không đổi mẫu số2275. target_mismatch là checker failure; Direct×BASE+4cause là impossible cross; cause0 không reachable normal flow với C.',
      'PMP entries8..15: CSR access collector có thể hit dù storage/enforcement không tồn tại; không coi hit là chứng minh16 entries. Sv39 translation, permission/fault và page-table scenarios còn chưa test.',
      'Memory map: cần đối chiếu VtCPU region với PULP memory model trước test boundary/MMIO; không suy luận access-fault bằng bin name. Competing-fault bins cần hook tb_fault_setup, không chỉ ASM.',
      '', '## File thay đổi', '',
      '- tools/e1_directed_starter/run_e1.py: provenance FL, hash và incremental union all prior E1, tự sinh báo cáo.',
      '- tools/e1_directed_starter/e1_directed/generator.py: đăng ký fl_trap.',
      '- tools/e1_directed_starter/e1_directed/fl_directed.py: hai scenario dựa FL.',
      '- tools/e1_directed_starter/fl_mapping.json và fl_report.py: nguồn traceability và report.',
      '- Backup trước chỉnh nằm trong backups/e1_fl_*.']
    (out/'REPORT_FL_VI.md').write_text('\n'.join(lines)+'\n')
    return stats
