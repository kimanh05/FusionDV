#!/usr/bin/env python3
"""Checkpoint summaries and final reviewable delivery; no frozen E0 writes."""
import ast,collections,csv,difflib,importlib.util,json,re,shutil,subprocess,sys
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';O=R/'reports/scope_continue_20261104';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';E=R/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1'
def module(p,name):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
m=module(R/'tools/scope_continue_20261104.py','runner');br=m.br
def gather():
    rows=[]
    for p in (R/'reports/scope_e0_full_20261104/replay').glob('*/result.json'):
        x=m.load(p)
        if x['coverage_eligible']:rows.append({**x,'validation':'UNKNOWN','validated_eligible':False,'dut_completion':True})
    for p in (O/'runs').glob('*/checkpoint.json'):rows.append(m.load(p)['result'])
    rows=sorted({x['index']:x for x in rows}.values(),key=lambda x:x['index'])
    for x in rows:
        if x['validation']=='UNKNOWN' and x.get('error'):
            x['checkpoint_validation']='UNKNOWN';x['validation']='INCOMPLETE_VALIDATION'
    return rows
def diagnostic(rows):
    # Independently require actual retirement, signature stores, successful retired tohost.
    src=E/'code_v1/atomic_arch_campaign.py';tree=ast.parse(src.read_text(encoding='utf-8-sig'))
    funcs=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in ('elf_info','trace_info')]
    import struct
    ns={'subprocess':subprocess,'struct':struct,'re':re};exec(compile(ast.Module(body=funcs,type_ignores=[]),'<read-only trace audit>','exec'),ns)
    out=[]
    for x in rows:
        if x['validation']!='SIGNATURE_MATCH':continue
        sy,initial=ns['elf_info'](Path(x['elf']));d=Path(x['directory']);info,_=ns['trace_info'](d/'trace_rvfi_hart_00.dasm',initial,sy['begin_signature'],sy['end_signature'],sy['tohost'])
        valid=info['retired']>0 and info['signature_stores']>0 and 1 in info['tohost_writes']
        out.append(dict(index=x['index'],name=x['name'],retired=info['retired'],signature_stores=info['signature_stores'],tohost_writes=info['tohost_writes'],gate=valid,signature_source='Direct simulated SRAM; AMO memory updates do not depend on RVFI reconstruction'))
        if not valid:x['validated_eligible']=False;x['post_gate_error']='Missing retired signature/tohost evidence'
    m.save(O/'architectural_retirement_audit.json',out)
    # Native current-binary vs independently linked harness pilot: exact bin-count comparison.
    pilot=R/'reports/scope_e0_arch_pilot_20261104/replay/039/logs/round1b/coverage_smoke.dat'
    x=next((x for x in rows if x['index']==39),None)
    if pilot.exists() and x:
        a=br.read_covergroups(pilot);b=br.read_covergroups(Path(x['coverage_output']));br.assert_same_model(a,b)
        m.save(O/'harness_native_equivalence_pilot.json',{'native_coverage':str(pilot),'native_sha256':m.sha(pilot),'signature_harness_coverage':x['coverage_output'],'same_model':True,'all_bin_counts_equal':a==b,'different_counts':sum(a[k]!=b[k] for k in a),'scope':'One ELF exact coverage comparison; not full formal harness equivalence'})
    inventory=m.load(O/'inventory.json');seen={t['elf_sha256']:'E0' for t in inventory[:240]};audit=[]
    selected={t.get('recipe_source'):t for t in inventory[240:]}
    for p in sorted((R/'experiments/manual_directed').rglob('comparison.json')):
        q=m.load(p);elf=Path(q.get('elf',''));r={'comparison':str(p),'elf':str(elf)}
        if not elf.is_file():r['disposition']='UNAVAILABLE_ELF_NOT_RUN'
        elif not q.get('commands'):r['disposition']='MISSING_REPRODUCIBLE_COMMAND_NOT_RUN'
        else:
            h=m.sha(elf);r['elf_sha256']=h
            if str(p) in selected:r['disposition']='INCLUDED_DISTINCT_ELF';seen[h]=str(p)
            elif h in seen:r.update(disposition='DUPLICATE_ELF_NOT_DOUBLE_COUNTED',same_as=seen[h])
            else:r['disposition']='NO_TOHOST_OR_UNSELECTED_REQUIRES_REVIEW'
        audit.append(r)
    m.save(O/'directed_inventory_audit.json',{'inventory_records':len(audit),'dispositions':dict(collections.Counter(x['disposition'] for x in audit)),'records':audit})
def summary(rows,final=False):
    subsets={'E0_scoped_observed':[x for x in rows if x['index']<240 and x['coverage_eligible']],
      'E0_scoped_validated':[x for x in rows if x['index']<240 and x.get('validated_eligible')],
      'existing_directed_observed':[x for x in rows if x['index']>=240 and not x.get('new_post_E0') and x['origin']=='POST_E0_DIRECTED' and x['coverage_eligible']],
      'pre_new_observed':[x for x in rows if not x.get('new_post_E0') and x['coverage_eligible']],
      'pre_new_validated':[x for x in rows if not x.get('new_post_E0') and x.get('validated_eligible')],
      'cumulative_scoped_observed':[x for x in rows if x['coverage_eligible']],
      'cumulative_scoped_validated':[x for x in rows if x.get('validated_eligible')]}
    result={'final':final,'E0_attempted':sum(x['index']<240 for x in rows),'E0_completed':sum(x['index']<240 and x.get('dut_completion',False) for x in rows),'E0_signature_matches':sum(x['index']<240 and x['validation']=='SIGNATURE_MATCH' for x in rows),'post_E0_attempted':sum(x['index']>=240 for x in rows),'validation_counts':dict(collections.Counter(x['validation'] for x in rows)),'deviations_runs_not_event_counts':dict(collections.Counter(d for x in rows for d in set(x.get('deviations',[]))))}
    for name,rr in subsets.items():result[name]=m.merge(rr,name)
    frozen=br.read_covergroups(E/'e0_observed_plus_validated_arch.dat');fresh=br.read_covergroups(O/'E0_scoped_observed.dat')
    removed=sorted(set(frozen)-set(fresh));common=set(frozen)&set(fresh)
    modeldiff={'purpose':'Compare names only across different models; never merge counts/universes','removed_bins':[{'id':k,'frozen_hits':frozen[k]} for k in removed],'added_bin_ids':sorted(set(fresh)-set(frozen)),'removed_total':len(removed),'removed_frozen_hit':sum(frozen[k]>0 for k in removed),'common_frozen_hit_fresh_miss':[k for k in sorted(common) if frozen[k]>0 and fresh[k]==0],'common_fresh_hit_frozen_miss':[k for k in sorted(common) if fresh[k]>0 and frozen[k]==0]}
    m.save(O/'old_vs_scoped_universe_review.json',modeldiff);result['model_difference']=dict(removed_total=modeldiff['removed_total'],removed_frozen_hit=modeldiff['removed_frozen_hit'],common_lost_hit=len(modeldiff['common_frozen_hit_fresh_miss']),common_new_hit=len(modeldiff['common_fresh_hit_frozen_miss']))
    before=br.read_covergroups(O/'pre_new_observed.dat');new=[x for x in rows if x.get('new_post_E0')]
    delta=[]
    for x in new:
        if not x['coverage_eligible']:continue
        bins=br.read_covergroups(Path(x['coverage_output']));br.assert_same_model(before,bins)
        hits=[k for k,v in bins.items() if v and not before[k]]
        vb=br.read_covergroups(O/'pre_new_validated.dat');vhits=[k for k,v in bins.items() if v and not vb[k]] if x.get('validated_eligible') else []
        delta.append({'name':x['name'],'validation':x['validation'],'validated_eligible':x.get('validated_eligible',False),'new_raw_bins_vs_pre_new':hits,'new_raw_count':len(hits),'new_validated_bins_vs_pre_new':vhits,'new_validated_count':len(vhits),'note':'Each test compared with same pre-new union. Shared new bins are counted once in cumulative union; denominator unchanged.'})
    m.save(O/'new_test_coverage_delta.json',delta);result['new_test_delta']=delta
    result['new_test_union_delta']={'raw':result['cumulative_scoped_observed']['raw_hit']-result['pre_new_observed']['raw_hit'],'validated':result['cumulative_scoped_validated']['raw_hit']-result['pre_new_validated']['raw_hit']}
    retries=m.load(O/'excluded_arch_retry_results.json') if (O/'excluded_arch_retry_results.json').exists() else []
    result['excluded_arch_retry_compile_attempts']=len(retries);result['excluded_arch_retry_build_errors']=sum(x['validation']=='BUILD_ERROR' for x in retries)
    result['total_unique_units_attempted_including_build_errors']=len(rows)+result['excluded_arch_retry_build_errors']
    result['total_DUT_completion']=sum(x.get('dut_completion',False) for x in rows)
    pins=m.load(O/'protected_sha256.json');result['originals_unchanged']=all(m.sha(p)==h for p,h in pins.items());assert result['originals_unchanged']
    result['tested_ELFs_unchanged']=all(m.sha(x['elf'])==x['elf_sha256'] for x in rows);assert result['tested_ELFs_unchanged']
    result['checkpoint_evidence_unchanged']=all(m.sha(p)==h for cp in (O/'runs').glob('*/checkpoint.json') for p,h in m.load(cp)['evidence'].items());assert result['checkpoint_evidence_unchanged']
    hp=m.load(O/'harness/pins.json');result['harness_archive_unchanged']=all(m.sha(p)==h for p,h in hp.items());assert result['harness_archive_unchanged']
    m.save(O/'final_summary.json' if final else O/'E0_checkpoint_summary.json',result);return result
def report(rows,s):
    def score(label):
        a=s[label];return f"{a['raw_hit']}/{a['raw_total']} raw ({a['raw_hit']/a['raw_total']*100:.2f}%), {a['applicable_hit']}/{a['applicable_total']} native applicable ({a['applicable_hit']/a['applicable_total']*100:.2f}%)" if a else 'Không có eligible coverage'
    failures=[x for x in rows if x['validation'] in ('MISMATCH_OR_RUN_FAILURE','SIGNATURE_FAIL') or not x.get('dut_completion',False)]
    candidates=m.load(O/'coverign_exact_review.json');live=m.load(O/'live_audit.json')
    retry=m.load(O/'excluded_arch_retry_results.json') if (O/'excluded_arch_retry_results.json').exists() else []
    text=f'''# Coverage E0 scoped — 04/11/2026

## Kết quả thực thi

E0 frozen giữ nguyên SHA256 `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836`: 856/2275 raw; 856/2269 native applicable. Candidate 3 BootROM lịch sử vẫn chỉ là candidate. Không merge universe cũ 2275 vào universe scoped 2219.

**Replay đủ {s['E0_attempted']}/240 đầu vào E0, {s['E0_completed']} DUT completion; {s['E0_signature_matches']}/201 architectural signature khớp Spike.** 39 đầu vào observational không được tự nâng thành ISA-validated. Binary scoped và RTL objects được pin trước/sau; harness SRAM được build riêng từ cùng archive, không rebuild RTL. `harness_native_equivalence_pilot.json` kiểm pilot LR/SC với native scoped.

Đối chiếu tên bin giữa hai universe (không merge): bỏ56 bin, trong đó9 bin từng HIT ở frozen E0; thêm0 bin. Một bin còn tồn tại nhưng fresh MISS là `cg_memory_map.cp_special_region_scenario.Debug_mode_debug_region_access_allowed`, phù hợp lượt replay dùng `+debug_disable=1`; vẫn giữ bin enabled, không waiver. Đây là chênh lệch cả scope và điều kiện chạy, không gọi coverage count tương đương frozen E0.

| Union | Coverage |
|---|---|
| E0 replay scoped observed | {score('E0_scoped_observed')} |
| E0 scoped validated (signature, không có deviation) | {score('E0_scoped_validated')} |
| Existing directed observed | {score('existing_directed_observed')} |
| Cumulative post-E0 observed | {score('cumulative_scoped_observed')} |
| Cumulative scoped validated | {score('cumulative_scoped_validated')} |

Attempted post-E0 có ELF: {s['post_E0_attempted']}. Validation counts toàn bộ run: `{json.dumps(s['validation_counts'])}`. DUT completion, signature match và ordered-trace match được lưu riêng. MATCH_SCOPED chỉ kiểm PC/opcode/privilege/GPR/FPR đến retired successful tohost, chưa phải full CSR/PTE/memory/trap equivalence. Signature lấy trực tiếp SRAM và có kiểm chiều dài/retired signature stores/tohost, không suy từ coverage HIT. Failed DUT/native partial không được merge vào observed; completed nhưng mismatch chỉ vào observed, không vào validated. Mỗi union deduplicate bằng ELF SHA256.

Tổng {s['total_unique_units_attempted_including_build_errors']} unit được thử, gồm một compile failure; {s['total_DUT_completion']} DUT completion. Post-E0 gồm92 manual distinct ELFs,38 archived E1/round1 distinct ELFs,3 tests mới,3 arch-retry ELF chạy được và1 arch retry build failure. `E1_directed_inventory_audit.json` lưu toàn bộ inventory/disposition; không chỉ chọn các historical PASS. Source/ELF cũ không bị sửa. Những attempt đã drain khi đổi harness nhưng chưa có checkpoint được giữ riêng trong `superseded_attempts.json`; không tự giả nhận return code.

## Tests mới và gain

Ba test mới trong `tests/manual_directed/post_e0_scope_20261104/`, thuộc POST_E0, không thêm vào frozen E0:
'''
    for x in s['new_test_delta']:text+=f"\n- `{x['name']}`: {x['validation']}; native gain so với union trước test mới **+{x['new_raw_count']}**: "+', '.join('`'+k+'`' for k in x['new_raw_bins_vs_pre_new'])+'\n'
    text+='''
`new_test_coverage_delta.json` chứa từng exact-bin và gate. Gain không đến từ giảm mẫu số. Test compressed trùng coverage từ architectural suite nên delta0. Full pmpcfg2 write/read test giữ nguyên mismatch Spike (sau write -1, RTL đọc0 trong khi Spike đọc các byte PMP legalized khác0). Test reset-read riêng chỉ kiểm reset read0 và MATCH_SCOPED; không dùng kết quả này để tuyên bố write/read đã đúng. Cumulative union của test mới chỉ tăng1 raw bin và1 validated bin, không cộng trùng gain của hai test cùng chạm bin pmpcfg2.

## Scope và ignore policy

6 native ignore giữ raw counts/metadata: `issue_2` (single issue=1), atomic region-denied (thiếu data PMA), instruction-address-misaligned (IALIGN=16), và hai checker-failure bins. Hai checker-failure bins vẫn là diagnostic/bug evidence, không waiver bug. `retire_2` không bị loại.

15 atomic cross candidates (12 aq/rl non-RAM + 3 atomic×BootROM) có exact IDs, source hash, source lines và reason trong `exact_bin_policy.tsv/json`. Không áp vào main accounting; standalone BootROM capability vẫn enabled. Candidate-only accounting trong `live_audit.json`. Đặc biệt `pmpcfg2_entries8_15` **không ignore**: RTL decode CSR hợp lệ dù entries8..15 hardwired0; test mới kiểm read/write-zero trên RTL và Spike profile 8 PMP.
'''
    text+=f"\nReview toàn bộ {live['warning_records']} COVERIGN warnings: {len(candidates['clauses'])} explicit ignore clauses ánh xạ thành {candidates['unique_candidate_bins']} exact candidates, {candidates['hit_conflict_bins']} bin đã HIT cần review. `coverign_exact_candidates.tsv` là review-only, không blanket waiver hay khẳng định mọi bin unreachable. C.NOP/HINT classifier hiện gọi mọi rd=x0/ADDI-immediate là C_NOP nên có thể có nonzero immediate; `c_nop_x_non_corner_legal` là xung đột model-intent cần giữ bằng chứng.\n"
    text+='''
## Mentor/source review

Đường dẫn được yêu cầu dưới CVA6 không tồn tại. Tìm thấy đúng `known_issues.tsv` và report tại FusionDV `reports/mentor_coverage_20261102/`. Đã review 19 mục và lưu các đoạn source có số dòng + SHA trong `mentor_issue_source_review.json/tsv`.

- MRET/MPRV: clear nằm trong RVH guard; RVH=0 hỗ trợ nghi vấn mentor, không waive.
- LR cause/PMP: decoder route LR vào STORE; MMU dùng write permission/store causes. Giữ target đúng ISA và bug OPEN.
- ECALL tval: fresh replay vẫn có DEV_074; instruction bits ở illegal instruction không tự đủ để gọi bug.
- DCSR.prv: write path thiếu legalization prv2; Debug monitor ngoài scope hiện hành, không giả tái hiện debug bugs. Debug region và stvec256B cần contract nền tảng, không tự kết luận generic ISA bug.
- Noncanonical data: đối chiếu fetch check và data MMU; cần reproducer riêng để chốt.
- Locked TOR lower bound: source guard dùng current.addr_mode thay vì next.addr_mode; prior trace mismatch được giữ, không sửa RTL.
- FCVT signed minimum: nguồn đánh overflow theo exponent trước rounding rồi NV; prior mismatch giữ riêng.
- ZEXT.H: fresh arch ELF có opcode0x080f4fbb (Op32). Source có ZEXTH trong nhánh Op nhưng bảng RV64 Op32 thiếu tổ hợp đó; C.ZEXT.H cũng expand sang Op32. Đây là candidate decode gap cụ thể để review, không gọi toàn extension unreachable và chưa sửa RTL.
- PMP WARL/HPM/custom CSR: phân loại reference capability/config gaps; không làm yếu oracle.
- FENCE.I: functional trace có thể PASS nhưng native MISS; không cộng HIT nhân tạo.

Chưa tìm thấy một file nguyên bản riêng chứa đầy đủ lời mentor; register là các tóm tắt đã lưu. Khoảng trống này được ghi trong `mentor_source_gap.json`, không bịa trích dẫn.

## Rerun bốn arch failures lịch sử
'''
    for x in retry:text+=f"\n- `{x['name']}`: historical={x['historical_status']}; fresh={x['validation']}; DUT completion={x.get('dut_completion',False)}.\n"
    text+='''
Các retry này là POST_E0_ARCH_RETRY; không thay inventory frozen. Compile failure và reference timeout giữ log riêng.

## Missing bins và next testlist

`missing_bins.tsv` chứa **mọi** raw MISS theo exact ID/group, priority, source và next action. `group_coverage.tsv` chứa raw/native applicable theo từng group; candidate scope không tự giảm denominator. Classification có chữ pending/review không phải bằng chứng feasibility.

1. PMP: pmpcfg2 read/write-zero mới; tiếp theo isolate LR R-only, load-vs-store fault cause và locked-TOR lower bound; kiểm CSR/cause/tval, giữ failure ngoài validated.
2. FENCE.I visibility: debug sampler/history bằng retired patch bytes; functional PASS/native MISS phải giữ tách biệt.
3. Atomic region capability: test trap BootROM và MMIO chỉ với platform contract rõ; không access thiết bị ngẫu nhiên để ép HIT. Aq/rl non-RAM là scope candidates, không test để đánh tráo waiver.
4. Trap vector/interrupt: cần harness inject IRQ và check cause/vector/return, không chỉ ELF tự tạo pending. Kiểm priority/delegation trước khi chọn exact missing bins.
5. HPM/custom CSR: pin capability-matched reference hoặc oracle riêng có review; đừng sửa expected để ép Spike MATCH.
6. Compressed: tách C.NOP hints khỏi true NOP và legal C.EBREAK trong debug-disabled environment; review exact encoding trước khi loại cross có HIT.
7. FP boundaries: isolate signed-min conversion và các remaining reachable rounding/boundary crosses; numeric result và fflags đều bắt buộc kiểm.

PMP fault-combination/selected-fault bins cần review `tb_fault_setup_pc` và competing-fault setup hooks trước; ELF phát một fault đơn lẻ không đủ chứng minh ưu tiên hai fault. Không xếp nhóm này thành chỉ cần thêm vài opcode để HIT.

## Reproduce và files

```bash
python3 ~/fusiondv-cva6-integration-v110/tools/scope_continue_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/scope_followup_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/scope_extend_directed_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/scope_finalize_20261104.py
```

Main runner resumable theo hashed per-run checkpoint; chạy lại không ghi đè evidence. Full exact commands/return codes/ELF hash nằm trong `runs/*/checkpoint.json`, compile commands và harness build log. Chạy retry bốn arch failures qua `scope_followup_20261104.py` sau khi main summary tồn tại. Tối đa 2 simulator đồng thời, test mới/retry tuần tự.

Files thêm: bảy helper scripts `tools/scope_*_20261104.py`, ba `.S`, link script và ELF/compile metadata của tests mới; reports/runs mới. `files_modified.json` và `added_files.patch` liệt kê chính xác. Không sửa RTL core, coverage SV, parser đã pin, binary scoped/native cũ hoặc frozen E0. Phiên trước parser patch vẫn trong report lịch sử; unit tests6/6 PASS lần này.
'''
    text+=f"\nProtected hash checks trước/sau: **{s['originals_unchanged']}**. {len(failures)} run cần review mismatch/timeout: `run_status.tsv`. Không khẳng định full architectural signoff.\n"
    (O/'REPORT_VI.md').write_text(text)
def next_testlist():
    missing=list(csv.DictReader((O/'missing_bins.tsv').open(),delimiter='\t'))
    plans=[
      ('P0','lr_read_permission_and_cause','LR_Ronly_allow','Isolate LR on R-only PMP and aligned/page/access-fault variants; assert correct load cause/tval.','Known bug reproducer, keep failure OPEN; no waiver.'),
      ('P0','locked_tor_lower_bound','locked_TOR_protects_lower_bound','Keep entry5 OFF, entry6 locked TOR; attempt write PMPADDR5 and compare exact readback.','Fresh RTL mismatch; investigate next-entry addr_mode guard.'),
      ('P0','rv64_zext_h_op32','ZEXT_H','Isolate raw Op32 zext.h and C.ZEXT.H expansion, pin RVB1 and compare Spike retire/trap.','Fresh encoding-specific decode candidate; no RTL edits authorized by this test plan.'),
      ('P1','mret_mprv_clear','cg_privilege.cross_xret_mprv_clear.','MRET to S/U with MPRV1; capture mstatus before/after; isolate trap-return semantics.','Known MPRV/RVH0 bug; diagnostic ignore never waives failure.'),
      ('P1','trap_vector_irq_matrix','cg_trap_vector.','Hardware IRQ injection with priority/delegation and mtvec/stvec mode checks.','Requires explicit IRQ harness and cause/target oracle; scoped ELF alone insufficient.'),
      ('P2','pmp_competing_faults','cg_pmp.cp_fault_combination.','Audit tb_fault_setup_pc/mask, independently establish both fault predicates, then verify selected cause/tval.','Harness/setup proof required; do not synthesize a coverage HIT from one fault.'),
      ('P2','atomic_region_capability','cg_atomic.cp_region_capability.','Platform-reviewed BootROM/MMIO atomic trap scenarios, retaining standalone region capability.','Requires platform map/reference contract; aq/rl non-RAM cross exclusions remain candidates.'),
      ('P2','fencei_observation_optional','cg_fence.cp_fencei_visibility.','Separate pre-fence old-code observation from post-fence execution correctness.','Old code before fence is not required; monitor/goal review, no forced stale instruction.'),
      ('P2','hpm_capability_matched_reference','cg_perf.','Pin implemented HPM3..8 versus WARL9..31 and use reference with matching storage/event support.','Keep custom capability mismatch outside validated union.'),
      ('P3','memory_map_platform_matrix','cg_memory_map.','Review exact RAM/cache/MMIO/debug address map and supported access type before each case.','Unreviewed map target is not automatically unreachable; avoid arbitrary peripheral side effects.')]
    out=[]
    for rank,name,token,stimulus,gate in plans:
        targets=[x['bin'] for x in missing if token.upper() in x['bin'].upper() and x['native_bin_type']!='ignore' and x['classification']!='EXPLICIT_MODEL_IGNORE_CANDIDATE_NOT_APPLIED']
        out.append(dict(priority=rank,test=name,missing_target_count=len(targets),exact_missing_bins=';'.join(targets),stimulus=stimulus,acceptance_gate=gate))
    with (O/'next_testlist.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(out[0]),delimiter='\t');w.writeheader();w.writerows(out)
def main():
    rows=gather()
    if '--diagnostic' in sys.argv:
        diagnostic(rows);print(json.dumps(m.load(O/'harness_native_equivalence_pilot.json')));return
    if '--snapshot' in sys.argv:
        e0=[x for x in rows if x['index']<240];s=summary(e0);print(json.dumps(s));return
    assert (O/'summary.json').exists() and (O/'new_test_results.json').exists() and (O/'excluded_arch_retry_results.json').exists()
    diagnostic(rows);m.save(O/'final_results.json',rows);s=summary(rows,True)
    subprocess.run(['python3',str(R/'tools/scope_coverign_review_20261104.py')],check=True)
    subprocess.run(['python3',str(R/'tools/scope_audit_20261104.py')],check=True)
    next_testlist()
    rr=[dict(index=x['index'],name=x.get('name') if x.get('name')!='run' else Path(x['elf']).stem,origin=x['origin'],dut_completion=x.get('dut_completion',False),validation=x['validation'],validated_eligible=x.get('validated_eligible',False),deviations=','.join(x.get('deviations',[])),coverage_output=x.get('coverage_output','')) for x in rows]
    with (O/'run_status.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rr[0]),delimiter='\t');w.writeheader();w.writerows(rr)
    files=sorted((R/'tools').glob('scope_*_20261104.py'))+sorted((R/'tests/manual_directed/post_e0_scope_20261104').glob('*'))
    superseded=[]
    for p in (O/'runs').glob('*/attempt-*'):
        if not (p/'result.json').exists():superseded.append({'directory':str(p),'status':'SUPERSEDED_WITHOUT_RETURN_CODE_CHECKPOINT','log_sha256':m.sha(p/'dut.log') if (p/'dut.log').exists() else None,'native_coverage_sha256':m.sha(p/'logs/round1b/coverage_smoke.dat') if (p/'logs/round1b/coverage_smoke.dat').exists() else None,'merged':False})
    m.save(O/'superseded_attempts.json',superseded)
    m.save(O/'files_modified.json',{'WSL_files':[{'path':str(p),'sha256':m.sha(p),'action':'ADDED_THIS_SESSION'} for p in files if p.is_file()],'workspace_helper_copies':[{'path':str(p),'sha256':m.sha(p)} for p in Path.cwd().glob('scope_*_20261104.py')]})
    patch=''
    for p in files:
        if p.suffix in ('.py','.S','.ld'):patch+=''.join(difflib.unified_diff([],p.read_text().splitlines(True),fromfile='/dev/null',tofile=str(p)))
    (O/'added_files.patch').write_text(patch);report(rows,s)
    deliver=Path.cwd()/'coverage_E0_20261104';deliver.mkdir(exist_ok=True)
    for p in O.iterdir():
        if p.is_file() and p.suffix in ('.md','.tsv','.json','.patch'):shutil.copy2(p,deliver/p.name)
    print(json.dumps(s),flush=True)
if __name__=='__main__':main()
