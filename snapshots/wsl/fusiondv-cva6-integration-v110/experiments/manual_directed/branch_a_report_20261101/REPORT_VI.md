# Nhánh A — Assembly directed: kết quả M-extension, 01/11/2026

Đã hoàn tất mốc M-extension COV-013/COV-014 (FL-014/FL-015, TP-009): biên dịch, self-check Spike và CVA6, ordered trace comparison, native-bin audit và báo cáo. Đã bổ sung RV64I memory COV-008/009, FL-009/010, TP-006. Đây chưa phải hoàn tất toàn bộ Nhánh A và chưa đạt mục tiêu 60%.

## Bằng chứng thực thi

| Bài | Self-check | RTL/Spike commits | Trace | Monitor deviations |
|---|---|---:|---|---:|
| m_ext_corners.S | PASS cả hai | 50 / 50 | MATCH_SCOPED | 0 |
| m_ext_semantics.S | PASS cả hai | 750 / 750 | MATCH_SCOPED | 0 |
| byte_lanes.S | PASS cả hai | 115 / 115 | MATCH_SCOPED | 0 |

Bài cũ có 12 kiểm tra: DIV/REM overflow 64/32 bit và divide-by-zero đủ tám opcode. Giữ nguyên source/ELF cũ. Bài mới có 54 kiểm tra: năm multiply opcode với sáu lớp operand; tám divide/remainder opcode với toán hạng thông thường, W-form có high-half garbage và zero divisor. File m_ext_semantics_cases.json ghi từng expected result. PASS là ghi giá trị 1 vào tohost 0x80004000; dòng harness `tohost = 0` là exit status thành công, không phải giá trị raw store.

Mỗi replay dùng đúng ELF được hash trong comparison.json; không regenerate giữa Spike và RTL. So sánh ordered PC/opcode/privilege/GPR/FPR từ entry đến tohost, không resynchronization. Hai return code bằng 0; completion-through-tohost bắt buộc. Đây là PASS_SCOPED; không tuyên bố full CSR/PTE/memory/trap equivalence hay toàn CPU đã được signoff.

## Coverage

- E0 riêng: 856/2275. Không đổi benchmark E2/E3.
- E1 observed trước: 1240/2275 = 54,51%.
- Union E1 + Assembly mới: **1249/2275 = 54.90%**, thêm đúng **9 bin**, không cộng trùng.
- M-extension: từ 42/55 lên **47/55** theo mẫu số hiện có.
- Toàn bộ 31 bin bắt buộc được liệt kê từ yêu cầu COV-013/014 đều HIT ngay trong các bài Assembly mới (không dựa vào HIT cũ).
- 8 bin M chưa hit là cross unsigned DIVU/DIVUW/REMU/REMUW với no_overflow/signed_overflow. Source m_ext_cov.sv đã ignore toàn bộ unsigned_ops và overflow coverpoint chỉ lấy mẫu signed opcode. Đây là tổ hợp không áp dụng của model đang chạy, cần review tool/model; không sửa sampler, không xóa bin, không đổi denominator để làm đẹp số.

5 bin mới là signed_overflow coverpoint và bốn cross signed-overflow của DIV, REM, DIVW, REMW; chi tiết trong summary.json. merged_bins.tsv tại thư mục báo cáo là logical union riêng. E1_CUMULATIVE_OBSERVED cũ được giữ nguyên. Chưa thực hiện accepted promotion hoặc full architectural signoff. Do E1 cũ chưa trace-validate đầy đủ, toàn bộ 1249 cũng không được gọi là accepted coverage.

## Mapping tín hiệu và tài liệu

Đã lưu nguyên văn bốn tài liệu được gửi vào docs/branch_a_inputs_20261101; 82 dòng feature, 47 dòng testplan, 89 dòng coverage và 51 dòng trace (không tính header). coverage_mapping.tsv nối Cov ID/Feature ID/Testplan ID và disposition của mốc này.

CPU-TRACE-SIGNALS là VtSingleCPUV2ZebuConfig; không dùng nguyên full path cho CVA6 PULP. Với M-extension, đã kiểm tra source thật: cva6_cov_bind.sv nối fu_data_id_ex và mult_valid_id_ex; cva6_cov_top.sv lưu operand_a/b theo trans_id, ghép với bản ghi retire; m_ext_cov.sv chỉ sample khi r.valid && r.ops_vld. Cần dynamic waveform/tag-lifecycle audit nếu yêu cầu signoff sampler độc lập; static source reading không thay thế audit đó. Hash source sampler/collector/bind và binary được lưu trong evidence manifest.

Feature List mô tả configuration cv64a6_sc_imafdc_sv39_wb và các tính năng integration cụ thể; không được mặc định CVA6 PULP hiện tại hỗ trợ giống hoàn toàn. Các mục PMP16, peripheral memory map, debug và custom ISA phải được kiểm tra applicability trước khi viết bài closure. Đây là việc khác với known RTL issue.

## Known issues do người dùng xác nhận

| ID | Mô tả | Xử lý |
|---|---|---|
| COV-042 | MRET không clear MPRV khi RVH=0 | Blocked bởi known RTL issue |
| COV-017/071 | LR fault cause 6/7/15 thay vì 4/5/13 | Blocked bởi known RTL issue |
| COV-060 | LR bị PMP kiểm như lệnh ghi | Blocked bởi known RTL issue |
| COV-074 | xtval chứa mã lệnh thay vì 0 | Known issue; monitor hiện có kỳ vọng PC cho DEV_074, mapping chưa xác nhận |
| COV-082 | EBREAK vào Debug vẫn ghi mepc/mcause | Blocked bởi known RTL issue |
| COV-083 | dcsr.prv=2 vẫn giữ nguyên | Blocked bởi known RTL issue |
| COV-084 | Không bảo vệ debug region ở normal mode | Blocked bởi known RTL issue |
| COV-044 | stvec vectored không căn 256B | Blocked bởi known RTL issue |
| COV-065 | VA non-canonical chỉ fault phía fetch | Blocked bởi known RTL issue |

Các item này được tách khỏi mục tiêu signoff chức năng bằng directed test khi RTL chưa sửa. Điều này không có nghĩa mọi bin của cả COV ID đều bất khả thi: monitor có thể ghi scenario hit dù behavior sai. Không waiver, không tự đánh PASS, không xóa khỏi 2275 bin. Không cần tái chạy hàng loạt các lỗi đã biết trong phiên này.

## Tái chạy có giới hạn

Từ /home/kiman/fusiondv-cva6-integration-v110:

```bash
python3 tools/branch_a/run_m_ext.py --out experiments/manual_directed/replay_M_YYYYMMDD_HHMMSS
```

Output phải là thư mục mới. Runner compile source vào output, chạy ba bài, kiểm trace/completion/deviation và lưu lệnh/hash; không sửa E1 hoặc RTL. Dùng lock để ngăn hai phiên runner này chồng lên nhau; vẫn cần tránh các runner khác dùng DUT cùng lúc. Replay helper dùng timeout 90 giây mỗi simulator và max 200000 cycles; không chạy regression rộng. Báo cáo union hiện tại được tạo từ ba lượt chạy có tên trong summary.json.

## Nhánh A còn lại

1. Audit applicability theo cấu hình DUT thật và phân loại remaining bins thành legal/missing, ignored/không áp dụng, known issue, harness chưa hỗ trợ. Không coi 1030 bin còn thiếu là 1030 tình huống đều cover được.
2. Directed Assembly cho byte-lane load/store, CSR hợp lệ và privilege/trap, sau đó PMP/Sv39. Mỗi bài phải self-check và compare trace; không sửa Python tests đã có.
3. Phần CSR misa và SFENCE của E1 đang có mismatch cần phân loại/config review trước signoff; không bỏ so sánh register để ép MATCH.
4. Mốc 60% cần 1365/2275, còn 116 bin mới so với observed union hiện tại. Mốc ít nhất 70% cần 1593/2275, còn 344. Không cam kết đạt các mốc bằng cách bỏ denominator hoặc gộp observed E2/E3 chưa accepted.
5. E2/E3 giữ nguyên accepted_unique=0; chỉ benchmark Agent mở rộng sau khi validation gate đáng tin cậy.

## Bảo toàn dữ liệu

legacy_integrity.json xác nhận mọi file coverage đầu vào và source-report hash được E1 summary tham chiếu vẫn khớp. Không sửa RTL, sampler, baseline, các Python tests cũ hoặc accepted coverage. File mới chỉ gồm suite Assembly bổ sung, runner, bản sao tài liệu và evidence/report riêng.

## Bổ sung memory byte-lane

Bài byte_lanes.S có 11 scenario self-check: SB/LB/LBU đủ 8 lane, SH/LH/LHU, SW/LW/LWU và SD/LD aligned. Khớp trace toàn bộ đến tohost, zero deviation. Bốn bin mới gồm byte_off[6] và SB_lane[4], [6], [7]. Phạm vi này không chứng minh full memory ordering hoặc PMP/Sv39. Dùng cùng replay_trace.py với ELF tests/manual_directed/rv64i_mem/byte_lanes.elf vào output mới.

Applicability phát hiện từ source PULP: cv64a6_imafdc_sv39_config_pkg.sv khai báo NrPMPEntries=8, khác Feature List yêu cầu 16. Đây là config gap cần xác nhận build binding, không ép cover pmpaddr8..15.

## Lệnh audit union riêng, không sửa E1

```bash
python3 tools/branch_a/audit_coverage.py \
  --run experiments/manual_directed/cov014_verified_20261101 \
  --run experiments/manual_directed/m_ext_semantics_20261101 \
  --run experiments/manual_directed/byte_lanes_20261101 \
  --out experiments/manual_directed/audit_NEW_UNIQUE_DIRECTORY
```

Đã chạy auditor trên ba evidence directories và kiểm tra output merged_bins.tsv giống byte-for-byte bản report. Auditor kiểm ELF/coverage/hash đầu vào, trace completion, return codes và zero deviation; không nâng thành accepted coverage. Unit syntax check hai script mới đã qua. Chưa chạy lại toàn bộ runner mới end-to-end lần thứ hai; ba bài thành phần đã compile và chạy thực tế như bảng trên. Không chạy regression rộng.

Sau sửa comment mapping COV-008/009, đã recompile và xác nhận ảnh loadable code/data giống byte-for-byte ELF đã chạy. ELF container khác ở symbol tên file tạm do compiler, nên không tuyên bố ELF file hash tái lập tuyệt đối. ELF đã chạy và hash gốc vẫn giữ nguyên.
