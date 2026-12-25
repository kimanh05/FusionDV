#!/usr/bin/env python3
"""Build a local mentor issue register from preserved evidence; never changes coverage or RTL."""
from pathlib import Path
import json, hashlib, re, importlib.util
R=Path(__file__).resolve().parents[2];C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';O=R/'reports/mentor_issues';O.mkdir(parents=True,exist_ok=True)
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
old=json.loads((O/'register.json').read_text()) if (O/'register.json').exists() else {'items':[]};prior={x['id']:x for x in old['items']};items=[]
def evidence(name):
 d=R/'experiments/manual_directed'/(name+'_20261101');p=d/'comparison.json'
 if not p.exists():return None
 v=json.loads(p.read_text());return dict(run=str(d),comparison_sha256=sha(p),status=v['status'],spike_rtl_return_codes=v['return_codes'],first_mismatch=v['first_mismatch'],elf=v['elf'],elf_sha256=v['elf_sha256'])
def add(id,kind,title,expected,observed,runs=(),source=(),review='REVIEW_REQUIRED',note=''):
 ev=[x for n in runs if (x:=evidence(n))]
 row=dict(id=id,kind=kind,title=title,expected=expected,observed=observed,evidence=ev,source_locations=list(source),review_status=review,waiver=False,coverage_disposition='Do not promote a failed/mismatched run; denominator unchanged',note=note)
 for k in ['mentor_notes','owner','resolution','disposition','review_status']:
  if k in prior.get(id,{}):row[k]=prior[id][k]
 items.append(row)
known=json.loads((R/'experiments/e2_e3_benchmark/benchmark_20261030_v2/known_issues.json').read_text())
for id,desc in known['issues'].items():add('KNOWN_'+id.replace('/','_'),'USER_REPORTED_KNOWN_ISSUE',id+': '+desc,'Theo contract đã được mentor/người dùng cung cấp','Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại',review='KNOWN_USER_REPORTED',note='Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.')
add('CAND_PMP_TOR_LOWER_LOCK','DUT_RTL_CANDIDATE','Locked TOR cho đổi lower bound khi entry trước OFF','Entry6 locked TOR phải khóa PMPADDR5 dù entry5 OFF','Bản confirm kiểm lock/cfg/upper bound rồi thấy RTL đổi PMPADDR5, Spike giữ nguyên',['pmp_tor_lower_bound','pmp_tor_lower_bound_confirm'],[str(C/'core/csr_regfile.sv')+':1642'],note='FL-054/COV-061/TP-030. Guard dùng addr_mode của entry hiện tại; đây là nghi vấn nguyên nhân từ source, không sửa RTL hoặc tự coi mentor đã xác nhận.')
add('CAND_FCVT_SIGNED_MIN_NV','DUT_FP_FLAGS_CANDIDATE','FCVT.W.D(-2^31) đặt NV trên RTL','Kết quả -2^31 và fflags=0 với input biểu diễn chính xác và trong range','Numeric result khớp, RTL fflags=0x10, Spike=0',['fp_exact_boundaries'],[str(C/'vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv')+':443',str(C/'vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv')+':702'],note='Ngưỡng overflow exp>=INT_WIDTH-1 rồi special-case NV là nghi vấn cần review; chưa chứng minh bằng waveform/root-cause fix.')
add('CAND_ZEXT_H_SUPPORT','DUT_ISA_CONFIG_REVIEW','ZEXT.H và C.ZEXT.H bị RTL Illegal Instruction','Opcode được yêu cầu trong Feature/Coverage Matrix và Spike extended ISA chấp nhận','RTL trap trong các bài chứa ZEXT.H/C.ZEXT.H; các opcode khác được tách ra và PASS',['extra_isa_corners','zcb_corners'],[str(C/'core/decoder.sv'),str(C/'core/compressed_decoder.sv')],note='Cần phân loại revision/decoder/build/config; flag RVB/Zcb không tự chứng minh mọi opcode đã implemented.')
add('REF_PMP_OFF_READBACK','REFERENCE_CONFIG_REVIEW','PMPADDR OFF readback khác nhau','Project G=1 đọc OFF/TOR với bit0=0','RTL clear bit0, Spike giữ bit0 ở profile đang dùng',['pmp_napot_lock'],[str(C/'core/csr_regfile.sv')+':843'],note='Chưa gọi là lỗi RTL. Bài NAPOT/lock độc lập đã PASS; không đổi expected để ép MATCH.')
add('REF_PMP_NA4_WARL','REFERENCE_CONFIG_REVIEW','Unsupported NA4 WARL khác nhau','Project bỏ qua NA4 write và giữ entry trước','RTL giữ cfg0x1f, Spike trả0x17 dù header ghi granularity8',['pmp_na4_warl'],[str(C/'core/csr_regfile.sv')+':2577'])
add('REF_HPM3_8_STORAGE','REFERENCE_CAPABILITY_REVIEW','HPM3..8 storage chưa khớp reference','Event0: giá trị ghi vào counter implemented phải đọc lại được','RTL selfcheck PASS, Spike trả0 sau write0x123403 và FAIL',['hpm3_8_storage'],[str(C/'core/perf_counters.sv')+':209'],note='Không làm yếu oracle hoặc ghi đè giá trị đọc trên Spike; HPM gate-only tests được giữ riêng.')
add('REF_COUNTER_INHIBIT','REFERENCE_CAPABILITY_REVIEW','mcountinhibit/frozen counters chưa khớp','CY/IR inhibit đọc lại5 và giữ frozen values','RTL selfcheck PASS, Spike đọc mcountinhibit0 và FAIL',['cycle_instret_frozen'],[str(C/'core/csr_regfile.sv')],note='Không so sánh live cycle timing để suy ra core lỗi.')
for name,id,title,expected,locations in [('cache_control_csrs','REF_CACHE_CUSTOM_CSR','Custom cache CSR reference support','Reset1, write0/read0, all-ones write legalize1',[str(C/'core/csr_regfile.sv')+':799',str(C/'core/csr_regfile.sv')+':1586']),('ftran_patterns','REF_FTRAN_CUSTOM_CSR','FTRAN reference support','FTRAN writable7 bits, đúng zero/all-one/walking-one',[str(C/'core/csr_regfile.sv')+':365',str(C/'core/csr_regfile.sv')+':1010'])]:
 ev=evidence(name)
 if ev:
  classification='REFERENCE_CAPABILITY_REVIEW' if ev['spike_rtl_return_codes'][1]==0 and ev['spike_rtl_return_codes'][0]!=0 else 'DUT_REFERENCE_MISMATCH_REVIEW'
  observed='RTL selfcheck PASS; Spike trap Illegal Instruction on custom CSR and FAIL' if classification=='REFERENCE_CAPABILITY_REVIEW' else 'See exact mismatch and exit status in evidence; requires classification'
  add(id,classification,title,expected,observed,[name],locations)
# Independent, retired-trace SMC observation. Does not manufacture native coverage hits.
s=importlib.util.spec_from_file_location('bridge',C/'tests/round1e/cva6_verilator_bridge.py');b=importlib.util.module_from_spec(s);s.loader.exec_module(b);smc=[]
for name in ['fence_masks_smc','fence_sd_patch']:
 ev=evidence(name)
 if not ev or ev['status']!='MATCH_SCOPED':continue
 d=Path(ev['run']);epoch=0;stores=[];seen=[]
 for line in (d/'trace_rvfi_hart_00.dasm').read_text(errors='replace').splitlines():
  m=re.match(r'[0-3]\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
  if not m:continue
  pc,op=[int(x,16) for x in m.groups()]
  if pc<0x80000000:continue
  size=2 if op&3!=3 else 4
  for st in reversed(stores[-16:]):
   if st['address']<=pc and pc+size<=st['address']+st['size']:
    mask=(1<<(size*8))-1;equal=((st['value']>>(8*(pc-st['address'])))&mask)==(op&mask)
    if equal and st['epoch']<epoch:seen.append(dict(pc=hex(pc),opcode=hex(op),store_epoch=st['epoch'],retire_epoch=epoch))
    break
  if op==0x100f:epoch+=1
  mm=re.search(r'\bmem\s+0x([0-9a-f]+)\s+0x([0-9a-f]+)',line)
  if op&0x7f==0x23 and mm:
   addr,val=[int(x,16) for x in mm.groups()];stores.append(dict(address=addr,value=val,size=1<<((op>>12)&7),epoch=epoch))
   if addr==0x80004000 and val==1:break
 native=b.read_covergroups(d/'logs/round1b/coverage_smoke.dat').get('cg_fence.cp_fencei_visibility.new_instruction_observed_after_fence',0)
 smc.append(dict(run=name,post_fence_matching_retirements=seen,native_new_visibility_hits=native,trace_sha256=sha(d/'trace_rvfi_hart_00.dasm')))
(O/'smc_trace_audit.json').write_text(json.dumps(smc,indent=2))
if any(x['post_fence_matching_retirements'] and not x['native_new_visibility_hits'] for x in smc):add('MONITOR_FENCEI_VISIBILITY','COVERAGE_MONITOR_REVIEW','FENCE.I code mới chạy đúng nhưng native visibility bin MISS','RVFI có retire instruction bytes đúng với patch sau FENCE.I; native monitor nên phản ánh tình huống theo contract','Xem smc_trace_audit.json: independent ordered-retire observation và actual native counter',['fence_masks_smc','fence_sd_patch'],[str(C/'src/cov/fence_cov.sv'),str(C/'src/cov/cva6_cov_top.sv')],note='Functional test có thể PASS trong khi coverage miss; không gọi là core FENCE.I bug và không tự ghi HIT. Không yêu cầu stale instruction trước fence vì ISA cho phép old/new.')
register=dict(schema_version=1,updated_local_date='2026-11-01',purpose='Local mentor evidence register; no external message sent',policy='Separate user-reported known issues, DUT candidates, reference/config gaps, monitor gaps and test ambiguity; no failed-run promotion',items=items)
(O/'register.json').write_text(json.dumps(register,indent=2,ensure_ascii=False))
lines=['# Sổ vấn đề gửi mentor — FusionDV/CVA6','', 'Bản này phân loại theo bằng chứng; không quy mọi FAIL thành lỗi core hoặc lỗi người viết test. Chưa gửi ra ngoài. Không sửa RTL, đổi oracle hoặc xóa denominator.','',f'Tổng {len(items)} mục. Known issue do người dùng cung cấp được đánh riêng; candidate chưa tự coi là đã được mentor xác nhận.','']
for x in items:
 lines += ['## '+x['id']+' — '+x['title'],'', '- Phân loại: '+x['kind']+'; review: '+x['review_status'], '- Kỳ vọng: '+x['expected'], '- Quan sát: '+x['observed']]
 if x['source_locations']:lines+=['- Source để review: '+'; '.join('`'+z+'`' for z in x['source_locations'])]
 for ev in x['evidence']:lines+=['- Evidence: `'+ev['run']+'`; status='+ev['status']+'; rc[Spike,RTL]='+str(ev['spike_rtl_return_codes'])+'; ELF SHA256='+ev['elf_sha256']]
 if x['note']:lines+=['- Ghi chú: '+x['note']]
 lines+=['']
(O/'ISSUES_VI.md').write_text('\n'.join(lines),encoding='utf-8');print(json.dumps(dict(items=len(items),smc=smc),indent=2))
