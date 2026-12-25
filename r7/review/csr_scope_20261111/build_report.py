import json,csv,re,hashlib
from pathlib import Path
root=Path.cwd(); out=root/'r7/review/csr_scope_20261111'
paths=['r7/knowledge/known_issues.json','r7/triage/fpu/FPU_TRIAGE.json','r7/review/observed_metric_audit_20261111/results_final/unobserved_271.json','r7/closure/csr_pilot/live01/summary.json']
k,f,holes,s=[json.loads((root/p).read_text()) for p in paths]
rows=[]
for h in holes:
 b=h['bin_id']; matches=[]
 for e in k['entries']:
  a=e.get('affected_bins_or_groups',{}); regex=a.get('regex')
  if b in a.get('ids',[]) or (regex and re.search(regex,b)) or b in [v['id'] for v in e.get('bin_summary',{}).get('bins',[])]: matches.append(e['id'])
 if b.startswith('cg_fence_t.'): status='HOLD_SCOPE_CUSTOM'
 elif any(i.startswith('KI-') for i in matches): status='KNOWN_ISSUE_REVIEW'
 elif b.startswith('cg_memory_map.'): status='SETUP_PLATFORM_REVIEW'
 elif any(i.startswith('SN-') for i in matches): status='SAMPLER_OR_REACHABILITY_REVIEW'
 else: status='UNKNOWN_REQUIRE_TARGET_PREFLIGHT'
 rows.append(dict(bin_id=b,feature_group=h['feature_group'],issue_ids=';'.join(matches),disposition=status,trigger=json.dumps(h['trigger'],ensure_ascii=False),evidence=h['source'],next_method='Review predicate and acceptance contract before directed execution'))
with (out/'holes_271.tsv').open('w') as w:
 d=csv.DictWriter(w,fieldnames=list(rows[0]),delimiter='\t');d.writeheader();d.writerows(rows)
text='''# Rà soát CSR scope, Known Issues và pilot live01

Ngày 11/11/2026. Chỉ đọc offline; không thay code production, DUT, Spike, denominator hay checkpoint. Nguồn chính: CLAUDE.md, ledger WT, registry r7/knowledge, FPU_TRIAGE, frozen RTL/sampler, testplan/feature list trong evidence/r6/inputs và live01. Phụ lục liệt kê toàn bộ entries của registry, không đồng nhất VERIFIED tĩnh với reproduced runtime. Các nguồn ngoài workspace được registry trích dẫn chưa được tái xác minh toàn bộ trong lượt này.

## Kết luận scope

Có mâu thuẫn giữa scope thử nghiệm đã giới hạn và inventory coverpoint. `evidence/WT_BUG_LEDGER_VI.md` ghi 17 custom CSR + 69 FENCE.T/custom extension nằm ngoài lượt directed theo yêu cầu, nhưng vẫn trong frozen policy. TP-024/FL-039 và TP-045/FL-080 lại mô tả custom CSR. Do đó tồn tại RTL + bin trong denominator KHÔNG đủ để cấp quyền chạy target. Tạm hoãn custom targets cho đến khi chốt applicability/test scope; không tự loại chúng khỏi1935.

| CSR/nhóm | RTL/config và contract | Quyết định thử nghiệm hiện tại |
|---|---|---|
| fflags/frm/fcsr 0x001–003 | F/D enabled; chuẩn, phải kiểm FP result/flags và known FPU issues | Trong scope chuẩn; chọn operand tránh lỗi đã biết nếu mục tiêu khác |
| sstatus/sie/stvec/sscratch/sepc/scause/stval/sip/satp | S/Sv39; alias/delegation/WARL cần đối chiếu field, không ghi mọi bit tùy ý | Trong scope chuẩn, privilege/setup hợp lệ |
| mstatus/misa/medeleg/mideleg/mie/mtvec/mscratch/mepc/mcause/mtval/mip | RTL chuẩn có khác biệt MPP2, MPRV, misa read-only, tval | Trong scope, dùng contract theo field; mismatch phải triage |
| pmpcfg/pmpaddr | 8 PMP, RV64 cfg0/cfg2, G=1; TOR lock bug | Trong scope; tránh NA4/giả định G=0 và TOR lock mutation trong bài closure khác |
| cycle/instret/HPM/ID CSRs | Counter/ID implementation-specific; có trong chuẩn nhưng giá trị không phải golden Spike generic | Self-check/reference constants riêng, không blanket exact compare |
| 0x7C0/0x7C1 cache | csr_regfile.sv:799–800,1586–1587; TP-024; legacy directed excluded | IGNORE trong batch hiện tại; vẫn giữ denominator |
| 0x7C2 ACC_CONS | decode có điều kiện accelerator; wt_dut_knowledge ghi behavior accelerator-off chưa kiểm | UNKNOWN / không phát stimulus |
| 0x7C3 PAD / 0x7C4 CEIL | csr_regfile.sv:801–802,1588–1589; TP-045; RTL read/write có thật | HOLD_SCOPE: không tự coi TP-045 VtCPU là phê duyệt lại scope WT |
| debug 0x7B* | debug disabled, cg_debug excluded theo mentor | IGNORE |
| H/VS CSR, extension chưa bật, CSR không map | Cấu hình không đảm bảo hỗ trợ; không suy từ địa chỉ hợp lệ | Không positive-test; illegal-access test chỉ khi plan yêu cầu |

Bảng là phạm vi theo họ CSR, không phải allowlist đầy đủ từng địa chỉ. Cần tạo allowlist theo địa chỉ + quyền + config + testplan trước batch sau. Registry metadata vẫn có universe2020; mapping mới phải intersect tập1935, không dùng count cũ làm baseline.

## Pilot live01: kết quả và lỗi runner

Spike log: PC0x80000010, instruction0x7c329073 `csrrw zero, unknown_7c3, t0`, trap illegal rồi nhảy mtvec đến fail. DUT có implementation0x7C3 và vượt qua các readback branches. first_tohost theo oracle [1,3]; log console hiển thị giá trị exit đã decode (DUT0/Spike1), không nhầm với raw store1/3. Đây là khác biệt implementation/reference custom CSR, không bằng chứng DUT sai hay Spike sai theo ISA chuẩn.

DUT393cycles, exit0; Spike exit1. Gate WITHHELD: SPIKE_NOT_COMPLETED + COMMIT_FLOW_MISMATCH. Các GPR/STORE/FFLAGS/TRAP mismatches sau divergence không được tính thành nhiều root bugs. CSR_STATE chỉ PARTIAL trong run này.

101 raw scoped hit IDs; +7 unique raw IDs ngoài R7, +0 validated; run-gate hits0, plan-admitted0. Union raw thử nghiệm1671/1935, KHÔNG promotion, KHÔNG PASS-qualified coverage. Bảy IDs nằm trong summary credit_delta[0]. Runtime3.386s, child maxRSS272660KiB. Baseline vẫn1664/1539.

Runner trả0 vì main ghi summary rồi kết thúc bình thường, không chuyển gate WITHHELD thành nonzero. Vì vậy exit0 có thể che giấu failure với automation chỉ nhìn process status, dù summary/sidecar đã giữ failure. Đây là thiếu sót của pilot đã chuẩn bị. Chưa có artifact shell exitcode riêng; kết luận process0 dựa trên user và code path, không lấy dut_returncode làm pilot exitcode.

Acceptance hiện nhận ba boolean review và có thể admit toàn bộ hits khi tất cả true: chưa có schema evidence, bin-specific sampling window, phạm vi approval hay chữ ký/hash adjudication. Không dùng API này để tự waive mismatch. DUT success chỉ chứng minh đường selfcheck hiện có; chưa chứng minh zero-extension với input high32 khác0, ceil trigger/running-max, hoặc toàn bộ101 incidental bins.

## Ưu tiên mới và thay đổi cần duyệt

1. Tạm hoãn20 targets CSR trong priority30 và toàn nhóm fence.t68; không đưa custom0/cache CSR vào generator khi scope chưa chốt. Không sửa danh sách cũ; dùng disposition TSV của lượt review này.
2. 10 memory boundary targets còn lại vẫn cần platform/PMP preflight; UART/CC/clock/reset/peripheral của sampler khác DUT. Không ghi MMIO chỉ để tăng bin, không giả expected fault tương đương device functional PASS.
3. Ưu tiên bài chuẩn có exact target, native sampling và setup chứng minh được; chọn lại từ271 sau preflight. Chưa có cơ sở gọi một bin UNKNOWN là “đóng bình thường” chỉ vì không match KI.
4. Tách testcase status khỏi process completion: nonzero khi fail/withheld/incomplete, structured reason và partial evidence luôn lưu. Test timeout, DUT fail, Spike illegal, unknown CSR, outside-scope target và negative selfcheck.
5. Generator phải kiểm allowlist CSR+mode+config+plan trước compile; outside-scope hard reject. Approved custom self-check nếu có phải là profile riêng; Spike unsupported ghi rõ, không đổi validated rule.
6. Admission phải theo từng target và bằng chứng hashed: executed checks, expected/trap contract, sample events/window, mismatch adjudication cụ thể. Không blanket approve raw hits, không bypass bằng boolean.
7. KI-074: cause/privilege có thể hợp lệ theo scoped policy cũ; tval mismatch vẫn riêng. PMP/TOR: lỗi lock mutation khác address matching và G=1 reference mismatch. CSR_STATE là checker label, không tên bug: MPP2, FS dirty, misa, PMP granularity, lock state cần phân loại riêng (`r7/bench/triage_bench.py:99–112`). RTL_CANDIDATE không tự nâng confirmed.
8. FPU: đối chiếu registry cũ với triage mới. SI-DIVSQRT-FLAGS infinite operand đã có adjudication mới, phần exact-subnormal không tự nâng theo. RC-DIVSQRT-UNDERFLOW-NX vẫn BUG_CANDIDATE. Không cập nhật registry trạng thái trong review này.

## Mapping271 holes

`r7/review/csr_scope_20261111/holes_271.tsv` có đủ271 ID, predicate, source, issue IDs và disposition. Match dùng explicit IDs/regex/bin_summary của registry; không phải chứng minh causality. FPU triage root causes chưa có exact per-bin binding đầy đủ: cần operand/flags trace trước mapping nhân quả. Không match KI không có nghĩa không bị KI. Không tuyên bố unreachable mới.

## Toàn bộ registry: trạng thái, trigger, evidence và hệ quả
'''
for e in k['entries']:
 text+=f"\n### {e['id']} — {e['title']}\n\nRegistry: {e.get('kind')} / {e.get('status')}.\n\n{e.get('notes','')}\n\nĐiều kiện/nhóm: `{json.dumps(e.get('affected_bins_or_groups',{}),ensure_ascii=False)}`\n\nClosure/workaround theo nguồn (không mặc nhiên là quyền waiver): {e.get('consequence_for_planning','Chưa có workaround được chứng minh trong entry.')}\n\nBằng chứng: "+'; '.join(e.get('evidence',[]))+'\n'
text+='\n## Triage FPU mới hơn registry\n'
for e in f['root_causes']:
 text+='\n### '+e['id']+'\n\n```json\n'+json.dumps(e,ensure_ascii=False,indent=2)+'\n```\n'
(root/'BAO_CAO_CSR_SCOPE_KNOWN_ISSUES_20261111_VI.md').write_text(text)
(out/'input_hashes.json').write_text(json.dumps({p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in paths},indent=2))
print('registry entries',len(k['entries']),'FPU root causes',len(f['root_causes']),'holes',len(rows))
