import pathlib as P,json,csv,collections,hashlib,shutil
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=sorted((R/'reports').glob('spike_coverage_audit_*'))[-1]
s=json.loads((O/'summary.json').read_text());rows=json.loads((O/'results.json').read_text());bins=list(csv.DictReader((O/'bins.tsv').open(),delimiter='\t'))
with (O/'runs.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['kind','run','strict_scoped_pass','historical_filter_pass','native_hits','elf_sha256','first_tohost_RTL','first_tohost_Spike','failed_checks','first_mismatch','filtered_first_mismatch'])
 for r in rows:w.writerow([r['kind'],r['run'],r['scoped_pass'],r.get('historical_pc_filter_pass'),r.get('native_hits'),r.get('elf_sha256'),r.get('rtl_first_tohost'),r.get('spike_first_tohost'),','.join(k for k,v in r.get('checks',{}).items() if not v) or r.get('error',''),json.dumps(r.get('first_mismatch')),json.dumps(r.get('historical_filter_first_mismatch'))])
def pct(n):return f'{100*n/2275:.2f}%'
text=f'''# Kiểm chứng coverage với Spike — 01/11/2026

## Kết luận đã kiểm chứng

1516/2275 = {pct(1516)} là raw observed union của E0/E1 legacy và Nhánh A, không phải toàn bộ đã match Spike. Đã tái dựng union bằng native coverage từng input và so đúng tập 2275 tên bin; không cộng trùng. Đây là snapshot đang báo cáo, không phải union mọi failed experiment trên đĩa.

| Cấp bằng chứng | Unique bin / 2275 | Ý nghĩa |
|---|---:|---|
| Raw observed snapshot | 1516 ({pct(1516)}) | Sampler RTL ghi nhận, chưa tự chứng minh đúng |
| Historical PC-filter scoped | 1199 ({pct(1199)}) | Đối chiếu có loại mọi PC dưới 0x80000000; không đạt strict ordered gate khi có debug commits bị loại |
| Strict scoped-validated, audit mới | 750 ({pct(750)}) | BOTH exit0, self-check/tohost PASS, first tohost=1, ordered PC/opcode/privilege/GPR/FPR từ entry không bỏ debug, zero monitors, native coverage và hash/provenance |
| Full architectural accepted của audit này | 0 (0%) | Chưa có kiểm chứng đầy đủ CSR/memory/PTE/trap; không promote accepted baseline |

Có 766 bin trong raw snapshot chưa được tập strict-scoped chứng minh. Trong số này có thể có bin được nhiều run hit, nên không được lấy số run fail để trừ trực tiếp khỏi 1516. Trong phạm vi PC-filter cũ có 1199 bin được audit match, vẫn còn 317 raw bin chưa có bằng chứng match trong phạm vi đó. Các con số là tập union theo tên bin.

## Kiểm tra từng nguồn

| Nguồn | Lượt kiểm tra | Match theo PC-filter cũ | Đạt strict scoped | Bin unique strict của riêng nguồn |
|---|---:|---:|---:|---:|
| E0 arch/atomic INCLUDED | 201 | 201 | 201 | 661 |
| E1 legacy coverage inputs | 32 | 26 | 17 | 192 |
| Nhánh A stage8 | 36 | 36 | 5 | 231 |
| Candidate đã mismatch/fail khác | 11 | 0 | 0 | 0 |

Tổng 280 evidence entries. Các tập 661, 192, 231 có giao nhau; union đúng là 750, không phải 1084. Riêng A và E1 strict: 231 + 192 - 128 = 295; cộng bằng chứng E0 mở rộng union lên 750.

### E0

Summary cũ: 205 attempted, 201 PASS, 2 VALIDATION_FAILED, 1 INFRA_ERROR, 1 BUILD_ERROR. Chỉ 201 INCLUDED được đối chiếu ở đây. Cả 201 ordered trace match tới FIRST tohost, signatures Spike/DUT bằng nhau, zero deviations, native coverage cho 661 unique bin. Baseline ban đầu 652 bin ghi `baseline_spike_validated=false`; union với 661 tạo 856 bin, không đồng nghĩa cả 856 đã validated.

Provenance E0: ELF hash trong checkpoint khớp result, mọi file thuộc checkpoint (ELF, traces, logs, signatures, native coverage) khớp SHA. Runner được lưu trong `code_v1/e0_arch_atomic_replay.py` dùng cùng biến `elf` cho cả Spike/RTL; DUT có `+debug_disable=1`. E0 không lưu riêng CLI arrays từng testcase, vì vậy mức liên kết ELF là runner + checkpoint, không phải command receipt độc lập. Không gọi đây là full signoff.

### E1

E1 legacy 1240 = union E0 856 với 32 coverage inputs. Summary ghi `DUAL_SELFCHECK_NO_TRACE_DIFF`; nhãn này không đảm bảo ordered trace. Audit mới tận dụng logs đã có, không chạy regression:

- 17/32 đạt strict scoped, bao phủ 192 unique bin.
- 9 lượt bổ sung chỉ match khi loại PC dưới 0x80000000, tổng PC-filter E1 là 26/32 và 414 unique bin.
- 6 lượt còn mismatch ngay cả khi dùng PC-filter: 3 `csr_000_csrrw`, 2 `fl_trap_000_scratch_misaligned`, 1 `fl_vm_001_sfence_mapping`. Các lượt này không đóng góp validated/accepted của audit.
- CSR `misa`: PC 0x80000046, opcode 0x30002ff3, x31 RTL=0x800000000014112f, Spike=0x800000000014112d. Đây là khác config/ISA cần phân tích; BOTH self-check PASS không xóa mismatch.
- Hai scratch/misaligned: first filtered mismatch index 924, PC 0x80000068, x5 RTL=2223, Spike=930 (counter CSR; không tự mask để ép match).
- SFENCE mapping: first filtered mismatch index 95, PC 0x8000017c, x7 RTL=0x1122334455667788, Spike=0x6677884411223344. Cần xem endian/expected/mapping; không sửa expected.

### Nhánh A

36/36 ELF và coverage/comparison SHA khớp audit stage8; BOTH exit0, first tohost=1, RTL SUCCESS, zero deviation và native 2275-bin universe. Theo parser cũ, 36/36 match, bao phủ 689 unique bin: 413 đã có trong E1 legacy và 276 mới. Do đó 1240 + 276 = 1516. Đây là lời giải chính xác cho nguồn gốc 1516.

31/36 có RTL debug commits PC thấp mà Spike không có. Parser cũ `if pc<0x80000000:continue` đã bỏ chúng. Ví dụ m_ext_semantics: sau PC 0x8000015c, RTL có `exception @ 0x80000160`, sau đó PC 0x800 privilege 2 và debug ROM; Spike tiếp tục chương trình. Không tự kết luận đây là bug kiến trúc, nhưng không được gọi là ordered trace đầy đủ khi chưa giải thích debug policy.

5 lượt A giữ mọi commit vẫn match: cov014_verified, zicond_corners, zcb_without_zext_h, id_zero_csrs, wfi_s_pending. Chúng bao phủ 231 unique bin, gồm 196 trùng legacy và 35 mới. Tập này chỉ là strict scoped, chưa accepted architectural.

## Gate mới và kiểm thử rejection

Tool audit lưu riêng trong thư mục `tool/`, không sửa tool cũ. Các điểm kiểm tra:

1. ELF SHA exact theo evidence; A/E1 kiểm command dùng cùng ELF. E0 dùng preserved runner + checkpoint, nêu rõ giới hạn provenance ở trên.
2. Lấy địa chỉ symbol tohost từ ELF, dừng ở FIRST store có dữ liệu vào tohost, bất kể giá trị. Giá trị đầu tiên cả hai phải bằng 1. Không tìm một PASS xuất hiện sau FAIL.
3. BOTH exit code 0, RTL SUCCESS, Spike first tohost PASS; E0 còn kiểm signatures giống nhau.
4. Giữ thứ tự commit từ entry 0x80000000 đến first tohost; PC/instruction/privilege/GPR/FPR bằng nhau. Không bỏ các PC thấp sau entry. Opcode compressed chuẩn hóa 16 bit, x0 bỏ theo ISA.
5. Zero deviation summary và không có DEV event; không chỉ tìm chuỗi `0 event(s)` ở vị trí bất kỳ.
6. Coverage native có đúng universe 2275 tên bin, SHA khớp dữ liệu gốc. Union boolean theo tên bin.
7. Failed/incomplete evidence không vào validated/accepted; lưu toàn bộ để debug. Gate mới không có quyền sửa baseline hay promote full accepted.

Synthetic regression đã PASS: first tohost=3 rồi tohost=1 vẫn bị từ chối. Trên failing run thật FCVT.W.D(-2^31), gate từ chối: PC 0x80000028 đọc fflags, x6 RTL=0x10 và Spike=0; first tohost RTL=3 (FAIL), Spike=1 (PASS), exits Spike/RTL=[0,1]. Không sửa expected. Lượt này vẫn có native RTL coverage nhưng bị quarantine.

Các failure evidence khác: cache_control_csrs, cycle_instret_frozen, ftran_patterns, hpm3_8_storage, pmp_na4_warl, pmp_napot_lock, pmp_tor_lower_bound, pmp_tor_lower_bound_confirm, zcb_corners; extra_isa_corners thiếu native coverage nên incomplete/reject. Chi tiết expected/actual, tohost, SHA và first mismatch nằm trong results.json/runs.tsv. Không có failed candidate nào được thêm vào validated union.

## Phạm vi và việc chưa làm

Không có full CSR write-stream, memory-content equivalence, PTE A/D equivalence, complete trap cause/tval/timing equivalence. GPR/FPR có thể gián tiếp đọc CSR/memory, nhưng không thay thế full architectural checks. 0 full accepted ở đây có nghĩa chưa chứng minh đủ gate full cho các input audit, không phủ nhận mọi kiểm chứng lịch sử khác.

Đã tái-diff offline toàn bộ 36 A + 32 E1 + 201 E0 INCLUDED; không cần chạy lại RTL/Spike cho các trace đã đầy đủ. Không chạy regression rộng. Không tái chạy 652-bin observational baseline thiếu liên kết per-test trong snapshot này. Không đổi RTL, source tests, expected, known issues, E0/E1 baseline hay sampler.

## Kế hoạch đóng khoảng trống

1. Ưu tiên đóng bằng chứng: dùng runner audit tách biệt, giữ ELF exact, chạy có kiểm soát các run có debug với `+debug_disable=1` nếu harness hỗ trợ; so cùng profile Spike. Coverage của replay phải lấy mới từ đúng lượt replay, không ghép trace mới với coverage cũ.
2. Sáu E1 mismatches: tách misa/config, counter nondeterminism và SFENCE/data mismatch; lưu reproducer riêng, không đổi expected hay mask tự động. Chỉ subset pass mới được đề xuất promotion scoped.
3. Truy xuất provenance của 652-bin E0 observational gốc theo input/run/ELF. Chưa truy được thì giữ observed; không kế thừa validation theo union.
4. Full gate: bổ sung ordered CSR, memory writes/read state và PTE/trap records với decoder đã kiểm chứng, self-check/sig cả hai, zero monitors; review độc lập trước accepted promotion.
5. 759 bin chưa raw-hit vẫn giữ mẫu số 2275: 116 targeted review; 301 model/NA; 175 map applicability; 68 custom ISA; 48 reference gap; 29 debug environment; 17 PMP config; 4 DUT/ISA/config; 1 monitor gap. Viết directed test nhỏ cho nhóm 116 sau khi chốt sampler/preconditions; không coi 759 đều là thiếu Assembly và không tự waiver.
6. Mốc raw 70% cần thêm 77 bin unique (1593/2275); mốc này không thay thế mục tiêu validated. Với strict scoped hiện 750, cần thêm 843 bin unique để chạm 1593 validated, chỉ khi từng evidence đạt gate.

## Tệp bằng chứng

- summary.json: số tổng; bins.tsv: toàn bộ 2275 bin, cờ membership từng tập.
- results.json: 280 run, checks, actual tohost, first strict/filtered mismatch, native hits, SHA ELF.
- runs.tsv: bảng từng run dễ lọc, failure reason và expected/actual.
- inputs_sha256.json: hash mọi input được đọc; evidence_backup.tar.gz + backup.sha256: bản backup bằng chứng; kiểm tra lại input không đổi sau audit.
- tool/coverage_evidence_audit.py: script audit; script không gọi simulator, chỉ đọc và ghi output tách biệt.

Thư mục WSL: `{O}`.
'''
# Ensure displayed numeric examples match recorded trace values rather than hand conversion.
text=text.replace('0x800000000014112f','0x'+format(9223372036856090927,'x')).replace('0x800000000014112d','0x'+format(9223372036856090925,'x'))
text=text.replace('0x6677884411223344','0x'+format(7383520305096045380,'x'))
text=text.replace('opcode 0x30002ff3','opcode 0x30102ff3')
(O/'REPORT_VI.md').write_text(text)
print(O)
