# FusionDV consistency audit — offline

Registry dẫn xuất: r7/target_registry/v1/registry.json và registry.tsv, đủ1935 bins. Build từ checkpoint, audit271, Known Issues và capability registry hiện có; không thay nguồn gốc. Loader kiểm input hashes và từ chối snapshot stale. Đây là view chuẩn để tích hợp tiếp, chưa phải production routing registry. Không tuyên bố mọi thành phần đã dùng view này.

## Nguồn có thẩm quyền và xung đột

| Quy tắc | Nguồn | Hiện trạng / sửa tiếp |
|---|---|---|
| Universe1935, R7 O1664/V1539 | frozen checkpoint/scope và pins | View kiểm đúng; không promotion |
| RTL behavior/config | frozen r7/build/src-r7 + binary pins | Không dùng source upstream stale để kết luận |
| Scope thực nghiệm | user constraints + ledger/testplan | custom CSR/fence.t UNRESOLVED/HOLD; denominator không phải quyền execution |
| Platform | frozen TB address map | memory matrix khác DUT;134 memory holes cần per-target preflight |
| Capability | backend_capabilities.json + adapter validation | Candidate route không bằng exact-target support; view không cấp backend mới |
| Known Issues | known_issues.json và FPU_TRIAGE mới hơn | Chưa hợp nhất status: registry cũ có universe2020; không tự nâng candidate |
| Acceptance | oracle/validator + pilot sidecar | Sidecar conservative withholding; còn thiếu target evidence checker |
| Observed accounting | credit_bins legacy | Vẫn cộng raw observed kể cả mismatch; không đổi lịch sử; production chưa dùng qualified metric |
| Agent objective | orchestrator/prompt validated objective | Chưa đồng bộ observed objective mới; chưa sửa scheduler trong lượt này |
| E0/R7 attribution | checkpoint riêng, common metric definitions | Không nhập directed R7 vào E0; view baseline R7 phải overlay E0 khi dùng Agent |

View giữ rõ observed/validated, hit predicate khi có audit, scope hold, issue IDs, candidate routes và admitted_exact_backends. Fields thiếu thông tin ghi rõ unknown;1935 entries không phải1935 target contracts hoàn chỉnh. Issue matching hiện theo explicit bin_summary; không có nghĩa không match thì sạch lỗi. Capability snapshot được hash, chưa tự chuyển route strings thành executable bindings.

## Rà271 và shortlist

Không đủ bằng chứng để công bố10–20 target đã khả thi.0 target mới được admit cho live closure trong lượt này. Các nhóm không bị custom/platform hold vẫn có chướng ngại cụ thể:

- Integer/ALU: không có nhóm integer độc lập còn mở trong271; không tạo danh sách target đã hit để đủ quota.
- FP boundary: nhiều max không biểu diễn được, exact INT_MIN liên quan KI-FCVT-NV; F2F boundary sampler semantics chưa rõ. Candidate generator profile không chứng minh target reachable.
- Compressed: C.EBREAK raw trap sample thiếu; C.NOP min/max cần predicate audit, không chỉ đổi immediate.
- CSR chuẩn: MPP2 là KI; WARL-noop x illegal cần legality sampler review. mscratch control không phải hole mới.
- PMP: nhóm selected_fault/competing_fault có tiềm năng nhưng cần hook/predicate binding và expected priority. Không đổi PMP-deny thành peripheral PASS.
- IRQ/trap: external MEIP cần source/harness control; một số delegation/vector crosses xung đột mask. Không coi không route là unreachable.

Shortlist điều tra có điều kiện gồm4 target cùng family: cg_pmp.cp_selected_fault.{misaligned,access_fault} và cg_pmp.cp_fault_combination.{misaligned_plus_access_fault_selects_misaligned,PMP_deny_plus_memory_map_deny_selects_access_fault}. Đây chưa là executable shortlist. Cần chứng minh sampler hook có producer trước viết stimulus; TL-HOOKS cảnh báo setup hooks chưa được ghi. Không dự đoán số gain.

## Pilot tiếp theo

Không chuẩn bị pilot closure giả với4 target chưa binding. Pilot control mscratch đã có selfcheck/collector/tests tại r7/closure/csr_pilot, command tham khảo:

```
timeout --signal=TERM --kill-after=5s 100s python3 r7/closure/csr_pilot/pilot.py --live --out r7/closure/csr_pilot/mscratch_control01
```

Chỉ là diagnostic, không đề xuất mở live hiện tại: admission còn WITHHELD sẽ exit2.1testcase,0GPT,1job,2GiB address-space/process, compile15s, replay30s mỗi tool, RAMavailable2.5GB/swapfree1GB preflight. Evidence giữ nguyên thư mục mới, union IDs trong summary; không update checkpoint. Backup source ở r7/review/csr_pilot_fix_20261111/backup.

## Agent integration và duy trì đồng bộ

Đề xuất loader view chung với checkpoint overlay: holes=scope−observed cho generation; observed−validated cho validation; scope/capability/issue holds độc lập. Agent nhận candidate reasons/cost/runtime/feedback và chỉ chọn adapter allowlist đã validate, không tự thêm exact target. Backend effectiveness phân biệt raw/qualified/validated gain. Saturation chỉ khi có đủ accepted supported attempts và gain/time giảm, không dùng unsupported/withheld làm bằng chứng plateau.

Mỗi backend/test/KI mới: sửa nguồn có thẩm quyền, thêm binding/evidence contract, rebuild view vào version directory mới, kiểm hash/count/negative scope tests và review diff. Không duy trì một shortlist thủ công như nguồn routing. Production cần tích hợp loader + selection validator và metric protocol sau khi scope/acceptance chốt; chưa triển khai trong lượt này.

## Thay đổi và kiểm thử

Chỉ thêm r7/target_registry/{build.py,test_registry.py,v1/registry.json,v1/registry.tsv,tests.log} và báo cáo này. Không sửa production hay dữ liệu cũ; rollback bằng bỏ artifacts mới.3 registry tests PASS (counts, custom hold/no false capability, freshness). Unit/regression pilot trước:6+12 PASS; lượt này không rerun vì không sửa pilot. Không chạy live/model/solver/benchmark/ext1.

Kết luận: view chung và invariant tests đã có; toàn hệ thống CHƯA đồng bộ production. Exact-target acceptance, source-to-backend binding và scope conflicts vẫn là các điều kiện chặn closure. Coverage thực đo không thay đổi.
