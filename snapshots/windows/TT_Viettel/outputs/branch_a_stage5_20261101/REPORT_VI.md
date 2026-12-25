# Nhánh A — tiếp tục closure: +54 bin, 64,88% (01/11/2026)

Đã viết và thực thi 9 chương trình mới (gồm một bản xác nhận PMP tăng cường): 5 bài PASS trên Spike và RTL, 4 lượt chẩn đoán bị loại. Observed union tăng từ **1422/2275 (62,51%)** lên **1476/2275 (64,88%)**, thêm đúng **54 bin mới**. Còn 799 bin chưa hit; cần thêm 117 bin để đạt ít nhất70% (1593/2275).

Không đổi mẫu số, không sửa RTL/sampler, không sửa Python tests/E1 cũ. E1 nguyên bản vẫn1240/2275; union mới nằm riêng. Các bài Assembly mới có dual self-check và MATCH_SCOPED, nhưng toàn bộ1476 còn chứa E1 cũ chưa trace-validate đầy đủ. Đây chưa phải accepted coverage hoặc full architectural signoff; E2/E3 không thay đổi.

## Năm bài PASS

| Bài | Nghĩa vụ kiểm tra | Commits RTL/Spike | Bin mới theo union |
|---|---|---:|---:|
| csr_privilege_legality | 10 illegal CSR scenarios M/S/U; 2 legal S/U FP-CSR scenarios; exact cause/PC/raw tval | 424/424 | 12 |
| hpm3_8_su_gates | 30 tổ hợp S/U × HPM3..8 × mcounteren/scounteren, legal đọc0 hoặc illegal đúng kỳ vọng | 1223/1223 | 29 |
| cycle_instret_denied | S/U gate-denied cycle/instret và M write-RO phải illegal, không so sánh live timing | 309/309 | 8 |
| id_zero_csrs | mimpid và mconfigptr có giá trị0 theo contract | 14/14 | 2 |
| sc_write_denied | SC.W/SC.D bị PMP cấm ghi: cause7, đúng PC/VA, memory không đổi | 122/122 | 3 |
| **Tổng** | **5 bài, 2092 ordered commits mỗi phía** | | **54** |

Mỗi bài: Spike rc0, RTL rc0, completion đến tohost, trace MATCH_SCOPED và monitor deviation count0. Ordered comparison kiểm PC/opcode/privilege/GPR/FPR, không resync hoặc mask CSR mismatch. Các trap handler tự kiểm cause/epc/tval và số lần trap qua GPR; không suy ra full CSR/PTE/memory/trap equivalence cho toàn chương trình.

SC test thiết lập reservation bằng LR trong M-mode trên vùng RAM R/W, sau đó giới hạn quyền ghi rồi thực hiện SC ở quyền hiệu dụng S. Không thực hiện LR trên vùng R-only, nên không dùng known issue COV-060/017/071 làm tiêu chí PASS. Hai lần SC gây đúng store access fault, dữ liệu giữ nguyên. Test chỉ kiểm hai tình huống này, không tuyên bố closure toàn bộ reservation/ordering semantics.

## Giới hạn của 29 bin HPM gating

Nhóm này kiểm quyền truy cập và giá trị0 khi event selector bằng0; không chứng minh nonzero counter storage hoặc độ chính xác đếm event. Trong29 bin có6 index bins, các access/gate cross bins, các CSR legality bins và7 bin event-select được monitor ghi nhận khi ghi selector0. Không có thử nghiệm nonzero event code/count accuracy trong bài PASS này. Native monitor bật tb_hpm_event_mapping_defined; không thay flag hoặc sampler trong phiên.

Array labels trong native coverage là vị trí trong danh sách bins: với bins hpm[]={[3:31]}, hpm[0] tương ứng CSR HPM3, không phải HPM0. Danh sách exact ID và testcase provenance nằm trong new_bins.tsv.

## Hai khoảng trống của reference counter model

Hai bài vẫn giữ nguyên expected result theo contract và RTL self-check đều PASS, nhưng Spike self-check FAIL:

1. hpm3_8_storage: event selector0; ghi0x123403 vào mhpmcounter3. RTL đọc lại0x123403, Spike đọc0. Spike rc3, RTL rc0. RTL chạy hết93 commits, Spike dừng tại test index3 (18 commits). Chưa coi đây là lỗi RTL; cần review implementation/config của Spike counter storage.
2. cycle_instret_frozen: ghi mcountinhibit=5 (CY/IR inhibit). RTL đọc lại5 và vượt qua toàn bộ frozen-value checks; Spike đọc0 ngay bước đầu. Spike rc1, RTL rc0. Không dùng live cycle/instret values để so sánh timing giữa ISS và RTL.

Cả hai lượt bị loại toàn bộ khỏi cumulative union, dù native RTL coverage có thể hit thêm bin. Không đổi expected thành0, không override readback hoặc bỏ các CSR reads để ép MATCH. Profile spike_counters.json chỉ khai báo ISA Zicntr/Zihpm; không giả lập thêm storage bằng giá trị override. Các bài counter-enable PASS nói trên vẫn độc lập và hợp lệ trong phạm vi access-gating đã kiểm tra.

## Ứng viên lỗi mới: locked TOR không bảo vệ lower bound

Feature FL-054 / COV-061 / TP-030 yêu cầu locked TOR bảo vệ pmpaddr của cận dưới tương ứng. Đã tái hiện bằng hai chương trình, giữ riêng cả hai:

- pmp_tor_lower_bound: setup entry5 OFF, entry6 TOR + L=1 + R=1; thử ghi pmpaddr5. Spike giữ nguyên, RTL đổi giá trị; Spike PASS, RTL FAIL.
- pmp_tor_lower_bound_confirm: bổ sung đọc pmpcfg0 để xác nhận entry6 thực sự L=1/TOR và đọc pmpaddr6 để xác nhận upper bound trước khi thử sửa lower bound. Những readback và self-check tiền điều kiện này khớp giữa hai phía.

Ở bản tăng cường, tại PC0x80000064 (đọc pmpaddr5), Spike trả0x20000030, RTL trả0x20000038: lower bound đã dịch32 byte trên RTL dù TOR entry phía trên đang khóa. Return codes theo thứ tự Spike/RTL là[0,2]. First mismatch index25; hai stream đều32 commits nhưng đi vào nhánh PASS/FAIL khác nhau. Không cộng coverage từ hai lượt.

Điểm nghi ngờ trong core/csr_regfile.sv:1642: guard kiểm entry phía trên locked nhưng lại dùng addr_mode của entry hiện tại để so với TOR. Contract phụ thuộc entry phía trên là TOR. Khi entry5 OFF và entry6 locked TOR, điều kiện hiện tại không ngăn write pmpaddr5. Đây là giả thuyết nguyên nhân từ source cộng với reproducer runtime; cần mentor review và xác nhận sửa RTL, không tự sửa trong Nhánh A.

new_issue_candidate.json ghi contract, điều kiện, mismatch và source location. Trạng thái REVIEW_REQUIRED_NOT_WAIVED: không tự thêm vào danh sách known issue đã được mentor xác nhận, không waiver, không xóa bin hoặc denominator. Known issues cũ vẫn giữ nguyên trong known_issues.json.

## Evidence, bảo toàn và tái chạy

branch_a_stage5_audit_20261101 hợp nhất26 lượt PASS (21 cũ +5 mới), exact2275-bin universe. Kiểm hash ELF/coverage, completion, return codes và zero deviation; toàn bộ hash E1 input cũ vẫn khớp. new_bins.tsv ghi54 ID mới; per_group.tsv ghi trước/sau từng nhóm; remaining_bins_triage.tsv liệt kê799 bin còn lại. Nhãn REVIEW không phải kết luận impossible hoặc waiver.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/branch_a/run_directed.py --case csr_privilege_legality --case hpm3_8_su_gates --case sc_write_denied --out experiments/manual_directed/replay_NEW_UNIQUE_NAME
```

Case storage/frozen/TOR có policy quarantine, chỉ dành tái hiện và runner trả nonzero. Bản tăng cường dùng --case pmp_tor_lower_bound_confirm. Mỗi output là thư mục mới; lock dùng chung giữa các runner Nhánh A. Timeout mỗi simulator90s, max200000cycles. Không chạy regression rộng, không chạy đồng thời các DUT jobs trong phiên.

Đã recompile9 source và kiểm loadable code/data giống ELF đã thực thi; sửa comment mapping không đổi instruction. Whole-ELF container hash có thể khác vì symbol file tạm của compiler. Runner đã syntax-check và kiểm --help; helpers đã chạy thực tế. Không lặp toàn bộ các bài chỉ để kiểm wrapper.

Cả4 lượt mismatch mới bị thử đưa vào audit đều bị từ chối và không tạo merged union. Manifest ghi hash RTL/binary/source/reference/profile và các evidence files; source RTL và DUT binary vẫn khớp hash báo cáo trước.

## Hướng closure sau lượt này

Nên tiếp tục khi có obligation đúng và reference đủ khả năng, nhưng không nên đẩy mọi remaining bin bằng cách đổi oracle cho khớp. Ưu tiên review locked-TOR reproducer, rồi khôi phục reference counter storage/inhibit phù hợp với contract trước khi đóng nhóm đó. IRQ/debug/FENCE.T/memory-map và các ignored/không áp dụng cross bins cần review applicability riêng. Mục tiêu70% còn117 bin có bằng chứng; không cam kết đạt bằng Assembly thuần trên harness hiện tại khi reference/model còn khoảng trống.
