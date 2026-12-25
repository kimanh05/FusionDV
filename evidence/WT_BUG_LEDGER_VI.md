# CVA6 WT · Kiểm chứng coverage tiếp nối · 05/11/2026

**Validated tăng 216 bin lên 1.612/2.020 (79,80%). Observed tăng 13 bin lên 1.664/2.020 (82,38%).** Credit gồm 202 bin theo oracle strict RTL–Spike và 14 bin theo oracle độc lập đọc trace RTL. Cả 13 bin mới observed đều được validated ngay trong lượt này.

| Chỉ số | Seed sau re-audit | Sau lượt này | Chênh lệch |
|---|---:|---:|---:|
| Native universe | 2.219 | 2.219 | 0 |
| Exclusion theo policy đóng băng | 199 | 199 | 0 |
| Observed | 1.651/2.020 (81,73%) | 1.664/2.020 (82,38%) | +13 |
| Validated | 1.396/2.020 (69,11%) | 1.612/2.020 (79,80%) | +216 |
| Chưa observed | 369 | 356 | −13 |
| Chưa validated | 624 | 408 | −216 |

## Cấu hình và cách tính

- Các test dùng harness `Variane_native_signature` có SHA-256 `bd8611bbdef3655b14aa6d58da816b5cadbfb7fd24a5b3fbe6a7ffb1d1123cb7`, liên kết với archive đã ghim `work-ver-cov-scoped-hpdcfg/Variane_testharness__ALL.a`. Dependency file của archive này và của binary tham chiếu `work-ver-cov/Variane_testharness` đều chỉ đúng `core/include/cv64a6_imafdc_sv39_config_pkg.sv` (WT). Lượt thăm dò `wt_followup_20261105_a` dùng trực tiếp binary tham chiếu và dừng ở kiểm tra native key. Nó phát 2.275 key, trong đó 2.167 khớp nguyên key với seed. Cả 2.219 tên bin seed có mặt trong kết quả này, nhưng phép khớp theo tên sẽ bỏ qua chênh lệch metadata. Lượt A không tham gia merge. Hai dependency file được lưu trong gói bằng chứng.
- Seed lấy từ `reports/reaudit_directed_final_20261105T085152Z/observed.dat` và `adjudicated/validated.dat`. Seed đã có 23 credit của đợt trước. Mỗi stage kiểm cùng tập 2.219 native key nguyên bản, ánh xạ ID 1:1 và cùng policy 2.020 bin. Ghi credit từ test dương, đúng key có count dương và đúng oracle cho bin đích. Negative control không tham gia merge. Lượt xác minh cuối so set trước/sau từng stage và loại trừ khả năng đếm lại credit.
- `new_hits_verified.tsv` lưu từng bin mới, delta observed và validated, hash native key, ELF, trace hai bên và raw coverage. `tests_verified.tsv` lưu exit code, first tohost, đường dẫn log và hash trace theo test. `remaining.tsv` liệt kê 408 bin còn thiếu validation, trong đó 356 có observed count bằng 0.
- Đã kiểm 718 đường dẫn được ghim, gồm E0 SHA-256 `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836` và C70 SHA-256 `424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc`.

## Kết quả từng cặp test

`1` là PASS, `3` là FAIL theo lần ghi tohost đầu tiên. Mỗi ô ghi RTL/Spike. Có 19 ca dương và 19 negative control trong năm stage. RTL dương có 15 PASS, 3 FAIL, 1 timeout. Trong 19 đối chứng, 15 ca dừng đúng nhánh FAIL trên RTL, 3 ca đi đến PASS vì hành vi sai đang được tái hiện và 1 timeout. Hàng có credit chỉ dùng các cặp mà RTL dương PASS và đối chứng RTL FAIL.

| Stage và test | Dương | Đối chứng | Bằng chứng và credit mới |
|---|---|---|---|
| B · `mscratch` | 1/1 | 3/3 | Strict Spike. Mỗi bên ghi/đọc 0, all-ones và 64 walking-one. 309 commit khớp từ entry đến tohost, 66 readback khớp từng giá trị. Đối chứng đảo điều kiện lần đọc cuối. **+132 validated**. |
| B · `sscratch` | 1/1 | 3/3 | Cùng hợp đồng 66 mẫu và 309 commit, trên CSR S. Đối chứng đảo điều kiện lần đọc cuối. **+67 validated**. |
| B · `ram_amoadd` | 1/1 | 3/3 | Strict Spike. `AMOADD.D.AQRL` trả 41, tải lại ô nhớ được 42. Đối chứng kỳ vọng 43. Native target `cg_memory_map.cp_access_type.AMO` không hit trong ca này, nên 0 credit. |
| B · `locked_tor` | —/— | —/— | Setup đầu khóa vùng chỉ đọc đè lên đoạn code. Cả hai dừng trước tohost. Thay bằng vùng dữ liệu ở stage D. |
| B · `clint_alias` | 1/3 | 3/3 | Oracle RVFI đọc đúng bốn PC của ELF. Store/load tại `0x02010000` lần lượt đọc `1,0,1,0`; Spike đọc `0,0,0,0`. Đối chứng giữ nguyên truy cập và đảo kỳ vọng lần rearm. **+4 observed, +4 validated**. |
| B · `plic_priority` | 1/1 | 3/3 | Priority nguồn 1 tại `0x0c000004` đọc `5,0,5,0`, cả hai phía. Đối chứng đảo kỳ vọng lần rearm. Ca này kiểm thanh ghi priority, 0 credit. |
| C · `m_ecall_context` | 3/1 | 1/3 | Cause/EPC đúng, `mtval` RTL = `0x73` và Spike = 0. Đối chứng kỳ vọng sai `mtval≠0` nên RTL đi tới PASS. 0 credit. |
| C · `compressed_addi16sp_zero` | 1/1 | 3/3 | Strict Spike. Raw `0x6101` trap cause 2 tại đúng PC. Đối chứng đảo điều kiện EPC. Native ALU zero bin không hit. 0 credit. |
| C · `locked_tor_edges` | 1/1 | 3/3 | Strict Spike. Với MPRV và MPP=S, `0x80008000` và `0x8000800f` đọc `0x5a`. `0x80007fff` và `0x80008010` trap cause 5, handler xác nhận cả hai EPC. Đối chứng kỳ vọng cause 7. 0 credit. |
| D · `locked_tor_data_range` | 3/1 | 1/3 | TOR entry 1 có L=1, A=TOR và entry 0 OFF. RTL vẫn đổi `pmpaddr0` từ `0x20002000` thành `0x20002010`; Spike giữ nguyên. 0 credit. |
| D · `m_ecall_cause_epc` | 1/1 | 3/3 | Cause/EPC hit đúng 3 bin. Cổng chấp nhận ban đầu từ chối vì `DEV_074_ECALL_TVAL`. 0 credit tại stage D. |
| D · `mpp_reserved_probe` | 3/1 | 1/3 | Sau thử ghi MPP=2, RTL đọc `mstatus=0x8000000a00007000`, Spike đọc `0x8000000a00006000`. RTL giữ MPP=2, Spike giữ MPP=0. Ca này khôi phục CSR và không MRET vào trạng thái dành riêng. 0 credit. |
| E · `m_ecall_cause_epc` | 1/1 | 3/3 | Oracle độc lập đọc RVFI tại PC trap và handler, xác nhận privilege M ở cả hai, cause 11 và EPC bằng symbol ECALL `0x80000024`. Đối chứng kỳ vọng cause 9. Cổng oracle cho phép riêng deviation tval đã lưu đầy đủ và chỉ cấp credit ba bin cause/source/target. **+3 validated**. |
| E · `misa_fixed_wt` | 1/3 | 3/3 | Oracle WARL độc lập xác nhận RV64 và A/B/C/D/F/I/M/S/U, trước và sau yêu cầu xóa C đều đọc `0x800000000014112f`. Spike profile rv64gc đọc `0x800000000014112d` rồi `0x8000000000141129`. Đối chứng yêu cầu giá trị thay đổi và RTL ghi FAIL. **+1 validated**. |
| F · `clint_reserved_middle` | 1/1 | 3/3 | Sau ghi 0xff tại `0x02010800`, RTL đọc reserved offset = 0, MSIP thật = 1, rồi MSIP = 0 sau clear. Đối chứng yêu cầu reserved read khác 0. Oracle độc lập theo PC; ca dương cũng khớp strict Spike. **+3 observed, +3 validated**. |
| F · `clint_reserved_end_minus_1` | 1/1 | 3/3 | Cùng oracle trên byte cuối `0x02010fff`, dùng SB/LBU. Ca dương cũng khớp strict Spike. **+3 observed, +3 validated**. |
| F · `compressed_zero_slli` | 1/1 | 3/3 | Raw `0x0402` giữ x8 = `0x1234` và tiếp tục. Đối chứng đảo điều kiện x8. Strict Spike. **+1 observed, +1 validated**. |
| F · `compressed_zero_srli` | 1/1 | 3/3 | Raw `0x8001`, cùng oracle x8 và đối chứng. Strict Spike. **+1 observed, +1 validated**. |
| F · `compressed_zero_srai` | 1/1 | 3/3 | Raw `0x8401`, cùng oracle x8 và đối chứng. Strict Spike. **+1 observed, +1 validated**. |

Oracle strict ở đây so chuỗi ordered PC, opcode, privilege và GPR/FPR writeback, từ entry qua lần ghi tohost đầu tiên. Các kết quả bộ nhớ có load readback tường minh. Negative control scratch kiểm đường báo lỗi của chương trình ở mẫu cuối, còn 66 mẫu đều được kiểm trên cả hai trace. Ngoài đối chứng chạy bằng ELF, `oracle_mutations.tsv` lưu các lần checker độc lập bác bỏ readback, privilege hoặc bit WARL bị sửa trên bản sao dữ liệu. Credit CLINT mô tả alias MSIP và các reserved offset của harness hiện tại. Lượt này chưa xác thực interrupt delivery, PLIC claim/complete hay điều kiện no-retrigger IRQ.

## Quyết định theo từng bin trong 172 SUSPECT/UNPROVEN

`audit_280_final.tsv` có đúng 172 dòng suspect và 108 dòng harness-limit. Mỗi dòng ghi native ID, source và hash, predicate, loại bằng chứng, quyết định `include` và đường dẫn bằng chứng runtime khi có. Cột predicate phân biệt những trường hợp sau.

| Số bin | Kết luận từ source và test |
|---:|---|
| 86 | 17 custom CSR và 69 FENCE.T/custom extension nằm ngoài lượt directed theo yêu cầu. Cả 86 vẫn nằm trong policy native đóng băng. |
| 60 | 32 FP có `bnd_mask` không thể bật bit lớp đích, gồm các opcode rơi vào default và các integer-to-FP chỉ phát bit 0–2. 28 compressed có ràng buộc raw decode/rd hoặc zero-immediate không thể đi vào commit sampler. Ca `0x6101` đối chiếu trực tiếp một trường hợp trong nhóm này. |
| 3 | Stage F chứng minh ba shift zero đi qua đường HINT, giữ nguyên x8, khớp Spike và hit cả ba exact bin. Collector phân lớp zero khi mẫu retire. |
| 8 | Hai ECALL S/M→S bị chặn bởi mask `medeleg` và điều kiện privilege. Sáu IRQ nguồn M→S bị chặn bởi mask `mideleg`; sampler SIP/SIE còn kiểm chính bit delegation. |
| 11 | Atomic ROM/MMIO có giới hạn model/harness. Các `ignore_bins` trong cross cần đối chiếu với native metadata của từng key trước khi đổi policy. Access attempt và hỗ trợ atomic tại thiết bị có predicate riêng. |
| 3 | Cross CSR unimplemented × commit phụ thuộc whitelist do collector tự duy trì. Cần chứng minh tương đương với RTL decode ở từng privilege. |
| 1 | MPP=2 có bằng chứng RTL giữ giá trị dành riêng khi đọc lại. Native cross lấy mẫu tại MRET, còn probe đọc lại MSTATUS và khôi phục giá trị. Giữ bin trong denominator. |

Các test CLINT alias đã xác thực 10 exact bin của memory map, gồm bảy dòng trong nhóm 108 harness-limit và ba bin phân lớp biên. UART lệch map, cache-controlled và clock/reset/peripheral tiếp tục giới hạn phép kiểm tích hợp. Các điều kiện sampler có chứng cứ mới vẫn giữ nguyên quyết định kế toán của policy 199 exclusions để so sánh trực tiếp với seed. Không áp dụng waiver.

## Sổ lỗi WT

| Trạng thái | Test và bằng chứng |
|---|---|
| Mở · replay cùng ELF ở re-audit | `lr_misaligned`: DUT cause 6 / Spike 4. `lr_pmp_denied`: 7 / 5. `lr_pmp_readonly`: DUT vào handler FAIL, Spike LR trả `0xabcdef`. |
| Mở · replay cùng ELF ở re-audit | `unmapped_read` và `unmapped_write`: harness báo AXI R/B error ở `0x50000000`, RTL vẫn retire, Spike trap access fault. |
| Mở · replay cùng ELF ở re-audit | `zext_h` và `compressed_zext_h`: RTL illegal, Spike ghi `0xbeef` với profile Zbb/Zcb tương ứng. |
| Tái hiện · PMP TOR lower-bound lock | Stage D, PC `0x80000048`. `core/csr_regfile.sv:1642` kiểm mode của entry `index` trong điều kiện lock của `index+1`. Quan sát phù hợp với lỗi chọn sai entry khi entry trước OFF. Pass của phép kiểm biên stage C kiểm address matching, còn phép ghi lại biên thuộc đường CSR riêng. |
| Tái hiện · `DEV_074_ECALL_TVAL` | Stage C/D/E. RTL đưa encoding `0x73` vào `mtval`, Spike và contract model đòi 0. Giữ các bin tval thiếu validation. |
| Mở · MPP reserved WARL | Stage D, PC `0x80000030`. MPP=2 đọc lại trên RTL WT với RVH=0. `core/csr_regfile.sv:1339` có đường ghi MSTATUS nguyên giá trị. Chưa thử đường MRET. |
| Mở từ re-audit | `DEV_074_EBREAK_TVAL`, `C.EBREAK` thiếu raw trap sample và các lệch FSQRT/FDIV. Các ca này chưa được chạy lại trong lượt mới. |

Bảy lỗi cũ vẫn trỏ đến cùng ELF và log tại `~/fusiondv-cva6-integration-v110/reports/reaudit_exact_20261105T084758Z`. Xem `../replay_summary.json` và `../evidence_wsl.tar.gz`. Điều kiện lock TOR và miền hợp lệ của MPP đối chiếu với [RISC-V Privileged ISA, Machine-Level ISA](https://docs.riscv.org/reference/isa/priv/machine.html).

## HPDcache · Build và smoke riêng

`~/fusiondv-cva6-integration-v110/reports/hpd_smoke_20261105_b` build thành công với Verilator 5.052 và `make -j1`. Dependency của chính binary này xác nhận `core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv`. Binary SHA-256 `0c0dfedc6795c316243c5e0412d73089bb41929fc9244ac5825f735a6a989393`. Lượt gọi Verilator 5.018 trước đó dừng ở mã 127; lượt B dùng đúng toolchain 5.052 và thư mục mới.

Smoke chạy đúng ELF `ram_amoadd` của stage WT B, SHA-256 `4731340d8ae3492d166bbddb4000938d9988706931e6325536c1e7661d8d10e8`. HPDcache và Spike đều ghi tohost=1, exit code 0, khớp đủ 22 commit. Đây là smoke AMO đơn lẻ. Raw coverage HPDcache nằm trong gói riêng `hpd_smoke_evidence.tar.gz` cùng build log, dependency, ELF và trace. Không nhập dữ liệu HPDcache vào universe hay điểm WT.

## Đường dẫn và tái hiện

Các lượt WT ở `~/fusiondv-cva6-integration-v110/reports/wt_followup_20261105_{b,c,d,e,f}`. `wt_evidence.tar.gz` chứa assembly, ELF, lệnh compile/run, log DUT/Spike, coverage raw, native merge, seed và policy. Chạy từ workspace hiện tại trong WSL, dùng thư mục đầu ra mới. Runner WT tuần tự một worker.

```bash
export PYTHONDONTWRITEBYTECODE=1
d=FusionDV_Work_20261105/reaudit
r="$HOME/fusiondv-cva6-integration-v110/reports"
stamp=$(date -u +%Y%m%dT%H%M%SZ)
o="$r/wt_repeat_$stamp"
mkdir "$o"
python3 "$d/review_exact_wt.py" "$o/audit_280.tsv"
python3 "$d/wt_followup.py" "$o/b"
python3 "$d/wt_followup.py" "$o/c" "$o/b"
python3 "$d/wt_followup.py" "$o/d" "$o/c" focused
python3 "$d/wt_followup.py" "$o/e" "$o/d" closure
python3 "$d/wt_followup.py" "$o/f" "$o/e" boundary
python3 "$d/package_followup_wt.py" "$o" "$o"/{b,c,d,e,f}
python3 "$d/hpd_smoke.py" "$o/hpdcache" "$o/b/tests/ram_amoadd/test.elf"
```
