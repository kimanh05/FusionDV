#!/usr/bin/env python3
"""Read-only source/evidence review; writes only new scope continuation reports."""
import collections, csv, hashlib, importlib.util, json, re, subprocess
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';O=R/'reports/scope_continue_20261104'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p,v):Path(p).write_text(json.dumps(v,indent=2,ensure_ascii=False)+'\n')
def tsv(p,rows,keys):
    with Path(p).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=keys,delimiter='\t',extrasaction='ignore');w.writeheader();w.writerows(rows)
def load(p):return json.loads(Path(p).read_text())
s=importlib.util.spec_from_file_location('bridge',C/'tests/round1e/cva6_verilator_bridge.py');br=importlib.util.module_from_spec(s);s.loader.exec_module(br)
def excerpt(file,start,end):
    p=C/file;lines=p.read_text().splitlines()
    return {'file':str(p),'sha256':sha(p),'lines':[[i,lines[i-1]] for i in range(start,min(end,len(lines))+1)]}
def review():
    notes={
      'KNOWN_COV-042':('RTL_SUPPORTS_REPORTED_BUG','MRET clears MPRV inside RVH guard; RVH=0 retains MPRV. Preserve diagnostic ignore and bug evidence, no waiver.', [('core/csr_regfile.sv',2020,2044)]),
      'KNOWN_COV-017_071':('RTL_SUPPORTS_REPORTED_BUG','OpcodeAmo sets fu=STORE including LR; MMU selects write permission and store fault causes by lsu_is_store. Keep correct-load-cause targets open.', [('core/decoder.sv',1260,1300),('core/mmu_sv39/mmu.sv',350,410)]),
      'KNOWN_COV-060':('RTL_SUPPORTS_REPORTED_BUG','LR routed STORE; MMU pmp_access_type uses lsu_is_store_q. Not unreachable by architecture; implementation deviation.', [('core/decoder.sv',1260,1282),('core/mmu_sv39/mmu.sv',350,369)]),
      'KNOWN_COV-074':('REPRODUCED_ECALL_MONITOR_DEVIATION','ECALL tval=0x73 appears in fresh native replay logs. CSR tval zeroing is conditional on ZERO_TVAL. Illegal-instruction bits alone are not sufficient bug evidence.', [('core/csr_regfile.sv',1833,1845),('core/include/ariane_pkg.sv',30,60)]),
      'KNOWN_COV-082':('RTL_SUPPORTS_REPORTED_ENTRY_PRIORITY_GAP_NO_NEW_REPRODUCER','Exception CSR update when !debug_mode_q precedes EBREAK debug-entry decision; entry from normal mode can take both paths. Current debug0 coverage and debug-disabled replay do not reproduce debug entry; keep reported bug OPEN.', [('core/csr_regfile.sv',1709,1720),('core/csr_regfile.sv',1818,1847),('core/csr_regfile.sv',1880,1920)]),
      'KNOWN_COV-083':('RTL_SUPPORTS_REPORTED_WARL_GAP','CSR_DCSR copies csr_wdata and forces a few fields, with no prv=2 legalization in this write branch; debug access is outside active test scope.', [('core/csr_regfile.sv',1020,1037)]),
      'KNOWN_COV-084':('PLATFORM_CONTRACT_REQUIRED','Debug address protection is a platform/Debug/PMP contract. No blanket ISA bug/unreachable conclusion from absent memory-map enforcement.', [('core/mmu_sv39/mmu.sv',350,369),('core/mmu_sv39/mmu.sv',478,492)]),
      'KNOWN_COV-044':('CONTRACT_REVIEW_NOT_GENERIC_ISA_BUG','STVEC preserves BASE bits above bit1 and mode bit0; 256-byte alignment is not enforced by this write path. Project requirement must be located.', [('core/csr_regfile.sv',1155,1170)]),
      'KNOWN_COV-065':('RTL_SUPPORTS_REPORTED_GAP_REPRODUCER_PENDING','Fetch explicit canonical-address check exists; corresponding data path displayed here checks translation/PTE/PMP without the same explicit check. Absence in excerpt is not exhaustive proof.', [('core/mmu_sv39/mmu.sv',210,237),('core/mmu_sv39/mmu.sv',350,435)]),
      'CAND_PMP_TOR_LOWER_LOCK':('RTL_CANDIDATE_WITH_PRIOR_MISMATCH','pmpaddr write guard checks next.locked but current.addr_mode==TOR; expected next.addr_mode. Prior preserved trace mismatch remains candidate, no RTL fix performed.', [('core/csr_regfile.sv',1630,1652)]),
      'CAND_FCVT_SIGNED_MIN_NV':('RTL_FP_CANDIDATE_WITH_PRIOR_MISMATCH','Exponent >= int_width-1 marks overflow before rounding, special integer result sets NV; exact negative minimum requires directed repro and datapath review.', [('vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv',435,452),('vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv',700,711)]),
      'CAND_ZEXT_H_SUPPORT':('FRESH_REPRODUCED_ENCODING_DECODE_GAP_CANDIDATE','Fresh arch ELF disassembly contains zext.h 0x080f4fbb (low opcode0x3b/Op32). ZEXTH decode exists under Op, while RV64 Op32 bitmanip table lacks funct7=0x04/funct3=4. C.ZEXT.H expands to Op32, so inspect same gap. RVB config=1. Strong source candidate, no RTL change or waveform/root-cause signoff claimed.', [('core/decoder.sv',710,760),('core/decoder.sv',785,829),('core/compressed_decoder.sv',608,635),('core/include/cv64a6_imafdc_sv39_config_pkg.sv',24,30)]),
      'REF_PMP_OFF_READBACK':('REFERENCE_CONFIG_GAP','RTL implements G=1 OFF/TOR bit0 mask; preserve mismatch against Spike profile, do not change expected.', [('core/csr_regfile.sv',825,855)]),
      'REF_PMP_NA4_WARL':('REFERENCE_CONFIG_GAP','PMP sequential update drops NA4 writes and R=0,W=1 entries; compare capability-specific oracle separately.', [('core/csr_regfile.sv',2568,2600)]),
      'REF_HPM3_8_STORAGE':('REFERENCE_CAPABILITY_GAP','Review hardware event counter storage and write support separately from Spike event support; never waive missed bins.', [('core/perf_counters.sv',180,245)]),
      'REF_COUNTER_INHIBIT':('REFERENCE_CAPABILITY_GAP','mcountinhibit/counter storage requires matching reference capabilities; timing-dependent live counts are outside trace oracle.', [('core/csr_regfile.sv',610,627),('core/csr_regfile.sv',1458,1471)]),
      'REF_CACHE_CUSTOM_CSR':('REFERENCE_CUSTOM_CSR_GAP','Custom cache CSR read/write is implemented locally; Spike rejection cannot be promoted to DUT PASS equivalence.', [('core/csr_regfile.sv',785,810),('core/csr_regfile.sv',1575,1600)]),
      'REF_FTRAN_CUSTOM_CSR':('REFERENCE_CUSTOM_CSR_GAP','FTRAN is custom and needs its own reviewed oracle; retain standard Spike rejection.', [('core/csr_regfile.sv',355,380),('core/csr_regfile.sv',998,1020)]),
      'MONITOR_FENCEI_VISIBILITY':('COVERAGE_MONITOR_GAP','Prior ordered-retire functional PASS with native MISS stays MISS; inspect sampler history/patch visibility, no synthetic HIT.', [('src/cov/fence_cov.sv',1,180)])}
    source=R/'reports/mentor_coverage_20261102/known_issues.tsv'
    issues=list(csv.DictReader(source.open(),delimiter='\t'));out=[]
    for item in issues:
        k=item['issue_id'];status,note,locations=notes[k];evidence=[]
        for x in item['evidence_files'].split('; '):
            p=Path(x)
            if p.is_file():evidence.append({'path':str(p),'sha256':sha(p),'comparison':load(p) if p.suffix=='.json' else None})
        out.append({'issue_id':k,'classification':status,'review':note,'new_run_reproduction':'See per-run result.json; no automatic blanket reproduction claim','waiver':False,'source_evidence':[excerpt(*v) for v in locations],'historical_evidence':evidence,'original_register':item})
    save(O/'mentor_issue_source_review.json',out)
    elf=O/'excluded_arch_retry/rv64i_m-zext.h_64-01/test.elf'
    if elf.exists():
        cmd=['riscv64-unknown-elf-objdump','-d',str(elf)];dis=subprocess.check_output(cmd,text=True)
        lines=dis.splitlines();matched=[]
        for i,l in enumerate(lines):
            if '\tzext.h\t' in l:matched+=lines[max(0,i-1):i+2]
            if len(matched)>=12:break
        save(O/'zext_h_disassembly_evidence.json',{'command':cmd,'elf_sha256':sha(elf),'sample_disassembly':matched,'candidate':'Op32 decode table gap; preserve failed result and inspect waveform before signoff'})
    tsv(O/'mentor_issue_source_review.tsv',out,['issue_id','classification','review','waiver','new_run_reproduction'])
    save(O/'mentor_source_gap.json',{'requested_directory_exists':(C/'reports/mentor_coverage_20261102').exists(),'actual_directory':str(source.parent),'register_sha256':sha(source),'original_mentor_message_or_attachment':'Not located as a distinct original artifact; register has 9 user-reported known-issue summaries, not original remarks. No fabricated quotation.'})
def audit():
    rows=[]
    for p in sorted((R/'reports/scope_e0_full_20261104/replay').glob('*/result.json')):
        x=load(p)
        if x['coverage_eligible']:rows.append({**x,'validation':'UNKNOWN','validated_eligible':False})
    for p in sorted((O/'runs').glob('*/checkpoint.json')):rows.append(load(p)['result'])
    # One ELF only once in each accounting union; exact native model guard remains active.
    distinct={x['elf_sha256']:x for x in rows if x['coverage_eligible']};rows=list(distinct.values())
    if not rows:return
    bins=br.merge_covergroups([br.read_covergroups(Path(x['coverage_output'])) for x in rows])
    assert len(bins)==2219
    policies=[]
    for r in br.scope_rows(bins):
        bid=r['id'];kind=None;reason=None;src=None
        if r['native_bin_type']=='ignore':
            kind='NATIVE_IGNORE';reason='Native bin_type=ignore; exclude accounting only; never waive checker failure or actual bug.';src=bins.metadata[bid]
            if bid.endswith('.issue_2'):
                reason='Native ignore: ariane_pkg ISSUE_WIDTH=1, issue_count2 unreachable in this configuration. retire2 remains active.';src=[excerpt('core/include/ariane_pkg.sv',37,44),excerpt('src/cov/superscalar_cov.sv',18,32)]
            elif bid.endswith('.required_but_not_cleared'):
                reason='Native ignore marks diagnostic checker FAIL, not positive coverage. Reported MRET/MPRV RVH0 bug remains OPEN; raw hits retained. This is not an unreachable-bin proof.';src=[excerpt('src/cov/privilege_cov.sv',39,47),excerpt('core/csr_regfile.sv',2020,2044)]
            elif bid.endswith('.target_mismatch'):
                reason='Native ignore marks trap-target checker FAIL, not positive coverage. Any mismatch remains diagnostic bug evidence; raw hits retained. Not an unreachable-bin waiver.';src=bins.metadata[bid]
            elif bid.endswith('region_denied'):
                reason='Native ignore from explicit NA target: model documents absent data-side PMA region checks; MMU physical path checks PMP. Region capability targets remain enabled. Not a waiver for LR/write permission bugs.';src=[excerpt('src/cov/atomic_cov.sv',78,100),excerpt('core/mmu_sv39/mmu.sv',478,492)]
            elif bid.endswith('cause0_instruction_address_misaligned'):
                reason='Native ignore for instruction-address-misaligned target with C/IALIGN16 configuration; source metadata retained. Does not remove load/store misalignment faults.';src=[bins.metadata[bid],excerpt('core/include/cv64a6_imafdc_sv39_config_pkg.sv',17,35)]
        elif bid.startswith('cg_atomic.cross_aq_rl_main_ram.') and not bid.endswith('_x_main_RAM_LRSC_AMO'):
            kind='CANDIDATE_SCOPE_EXCLUSION';reason='Model target explicitly all aq/rl on RAM; non-RAM cross excluded by ignore_bins not_ram, unsupported by Verilator COVERIGN. Scope decision, not a reachability claim.';src=excerpt('src/cov/atomic_cov.sv',68,71)
        elif bid.startswith('cg_atomic.cross_atomic_kind_region.') and bid.endswith('_x_BootROM_no_AMO_no_LRSC'):
            kind='CANDIDATE_SCOPE_EXCLUSION';reason='Explicit model atomic_on_bootrom ignore intent, COVERIGN; do not exclude standalone BootROM capability or claim all atomic traps impossible.';src=excerpt('src/cov/atomic_cov.sv',62,67)
        elif bid=='cg_pmp.cp_cfg_register.pmpcfg2_entries8_15':
            kind='KEEP_FEASIBLE';reason='CSR_PMPCFG2 decoded read/write; entries8..15 forced0, CSR access still sampled. NR_PMP=8 does not make this CSR bin unreachable.';src=[excerpt('core/csr_regfile.sv',810,819),excerpt('core/csr_regfile.sv',1608,1617),excerpt('core/csr_regfile.sv',2570,2600)]
        if kind:policies.append({'id':bid,'disposition':kind,'reason':reason,'hits':r['hits'],'evidence':src})
    assert sum(p['disposition']=='NATIVE_IGNORE' for p in policies)==6
    candidate={p['id']:p['reason'] for p in policies if p['disposition']=='CANDIDATE_SCOPE_EXCLUSION'};assert len(candidate)==15
    save(O/'exact_bin_policy.json',{'status':'NATIVE_IGNORE_ACTIVE; 15_ATOMIC_EXCLUSIONS_CANDIDATE_ONLY','model':br.model_fingerprint(bins),'entries':policies})
    tsv(O/'exact_bin_policy.tsv',policies,['id','disposition','hits','reason'])
    warnings=[];log=C/'logs/coverage_scope_rebuild_hpdcfg/verilator.log'
    for m in re.finditer(r'%Warning-COVERIGN: (.*?):(\d+):(\d+): ([^\n]+)',log.read_text()):
        f,l,c,msg=m.groups();p=Path(f);ls=p.read_text().splitlines();n=int(l)
        warnings.append({'file':f,'line':n,'message':msg,'source':ls[n-1],'source_sha256':sha(p),'disposition':'REVIEW_EXACT_CROSS_INTENT; no automatic blanket exclusion'})
    save(O/'coverign_review.json',{'log':str(log),'sha256':sha(log),'warnings':warnings,'note':'Atomic 15 mapped to exact-bin candidates. Other COVERIGN warnings retained for source review; absence of HIT is never sufficient exclusion evidence.'})
    old=list(csv.DictReader((R/'reports/mentor_coverage_20261102/raw_unhit_triage.tsv').open(),delimiter='\t'));triage={x['bin']:x for x in old}
    review_file=O/'coverign_exact_review.json'
    broader={x['id']:x for x in load(review_file)['entries']} if review_file.exists() else {}
    missing=[];groups=collections.defaultdict(lambda:dict(raw_total=0,raw_hit=0,applicable_total=0,applicable_hit=0,missing=0))
    for r in br.scope_rows(bins):
        bid=r['id'];g=bid.split('.')[0];v=groups[g];v['raw_total']+=1;v['raw_hit']+=r['hits']>0;v['applicable_total']+=r['enabled'];v['applicable_hit']+=r['enabled'] and r['hits']>0
        if r['hits']:continue
        v['missing']+=1;prior=triage.get(bid,{});cl=prior.get('action_class','UNREVIEWED')
        if r['native_bin_type']=='ignore':rank=9;cat='NATIVE_IGNORE_DIAGNOSTIC'
        elif bid in candidate or bid in broader:rank=8;cat='EXPLICIT_MODEL_IGNORE_CANDIDATE_NOT_APPLIED'
        elif prior.get('known_issue'):rank=6;cat='KNOWN_ISSUE_REVIEW_KEEP_OPEN'
        elif cl in ('MODEL_OR_NA','REFERENCE_GAP','DUT_OR_ISA_CONFIG'):rank=5;cat=cl+'_NOT_AUTOMATIC_WAIVER'
        elif bid.startswith(('cg_pmp.cp_fault_combination.','cg_pmp.cp_selected_fault.')):rank=4;cat='COMPETING_FAULT_SETUP_HOOK_REQUIRES_HARNESS_REVIEW'
        elif g in ('cg_compressed','cg_m_ext','cg_rv64i_alu','cg_f_ext_arith','cg_d_ext_arith','cg_pmp'):rank=1;cat='DIRECTED_CANDIDATE_FEASIBILITY_PENDING'
        elif g in ('cg_trap_vector','cg_interrupt','cg_perf','cg_memory_map','cg_fence_t'):rank=4;cat='HARNESS_PLATFORM_OR_MONITOR_REVIEW'
        else:rank=2;cat='TARGETED_SOURCE_REVIEW'
        meta=bins.metadata[bid];missing.append({'rank':rank,'group':g,'bin':bid,'classification':cat,'native_bin_type':r['native_bin_type'],'source':meta.get('f','')+':'+meta.get('l',''),'prior_reason':prior.get('reason',''),'next_action':prior.get('next_action','Inspect exact sampler and construct selfchecking test; retain MISS until native evidence exists.')})
    missing.sort(key=lambda x:(x['rank'],x['group'],x['bin']))
    tsv(O/'missing_bins.tsv',missing,['rank','group','bin','classification','native_bin_type','source','prior_reason','next_action'])
    tsv(O/'group_coverage.tsv',[dict(group=k,**v) for k,v in sorted(groups.items())],['group','raw_total','raw_hit','applicable_total','applicable_hit','missing'])
    e0=[x for x in rows if x['index']<240];extra=[x for x in rows if x['index']>=240]
    save(O/'live_audit.json',{'completed_unique_eligible_ELFs':len(rows),'E0_eligible':len(e0),'post_E0_eligible':len(extra),'not_full_until_240_E0_results':len(e0)<240,'native':br.accounting(br.scope_rows(bins)),'candidate_atomic15':br.accounting(br.scope_rows(bins,candidate)),'missing_total':len(missing),'warning_records':len(warnings),'group_count':len(groups)})
    print(json.dumps(load(O/'live_audit.json')),flush=True)
if __name__=='__main__':O.mkdir(parents=True,exist_ok=True);review();audit()
