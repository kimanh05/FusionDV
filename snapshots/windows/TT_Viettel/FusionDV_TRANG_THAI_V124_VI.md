# FusionDV — chạy E0 và kiểm instruction E1 (26/10/2026)

Đã chạy E0 riscv-dv/PyFlow thật trên cùng binary CVA6 Verilator được pin. Kết quả đang cập nhật trong WSL; các bản sao cạnh tài liệu này là snapshot tại thời điểm xuất.

## Kết quả E1 đã kiểm chứng

30/30 ELF E1 DRVFuzz có **12.901 instruction tĩnh** (trung bình 430,033; min 408; median 428,5; max 453). Có 3.946 instruction RVC. Dùng `riscv64-unknown-elf-objdump -d -z`, chỉ đọc executable sections, không đếm data sections. Không có mục executable không giải mã được trong 30 ELF này.

Trace RVFI hart 00 có **31.600 instruction retire** (trung bình 1.053,333; min 845; median 1.056; max 1.188), gồm 9.540 lệnh boot ROM và 22.060 lệnh chương trình/handler. Có 7.029 lần retire lệnh RVC. Không khử trùng PC: một lệnh trong vòng lặp chạy nhiều lần được tính nhiều lần.

Đã đối chiếu toàn bộ header instruction với companion record thanh ghi/bộ nhớ theo PC và opcode: khớp cả 30 trace. Logger `corev_apu/tb/rvfi_tracer.sv` chỉ ghi header khi `rvfi.valid`; 942 trap event dạng exception không được cộng thành instruction retire. Handler thực sự retire vẫn được cộng. Chỉ có một hart được lưu; không nhân theo số hart hay đếm hai lần hai loại trace.

CSV/JSON chi tiết trong WSL:

```text
/home/kiman/fusiondv-cva6-integration-v110/experiments/benchmark_v121/e1_instruction_audit_v124/
  instructions.csv
  instructions.json
  rvfi_crosscheck.json
  test*.objdump
```

## E0 đã chạy và đang mở rộng

Smoke seed 260126: DUT SUCCESS sau 3.494 cycles; 624 instruction retire; riêng E0 chạm 339/2.275 bin. E0 hợp baseline chung đạt 515/2.275, tức 9 bin mới so với baseline. Một deviation `DEV_074_ECALL_TVAL` được ghi trong log; completion không phải chứng minh tương đương kiến trúc. Những testcase tiếp theo được lưu riêng và union theo exact native bin ID.

Generator: nguồn local `/home/kiman/riscv-tools/riscv-dv`, PyFlow trong `dvvenv`, target/ISA `rv64imafdc`, ABI `lp64d`, boot M, 300 random instructions, không subprogram, cấu hình branch hiện hữu. ELF mới có entry 0x80000000 và tohost 0x80004000. `manifest.json` lưu git revision, các thay đổi local, hash nguồn/công cụ/cấu hình. 300 random instructions không phải tổng instruction ELF sau khi thêm startup/handler.

Không gọi baseline 506 bin là riscv-dv-only. Báo cáo tách `e0_only_hit` và `common_baseline_union`; không lấy lịch sử candidate E1/E2 hoặc development memory. Mọi native coverage phải khớp fingerprint `cva6_cov_8006298144a3ce6c` với 2.275 bin.

Controller PID lúc khởi chạy: **92093**. Đợt đầu hướng tới tổng 100 test với ngân sách cumulative 7.200 giây. Sau đó chỉ mở rộng mục tiêu 500 rồi 1.000 nếu 50 test gần nhất còn thêm ít nhất 2 native bin. Giới hạn cumulative đo của các đợt mở rộng là 14.400 giây; không bảo đảm đạt 500/1.000 trong giới hạn này. `queue_state.json` và các `generation_command.json`/`dut_command.json` là lệnh thực tế từng lượt; budget trong manifest ban đầu thuộc smoke, budget mở rộng ở queue state và CLI batch.

Hai bộ điều phối cũ PID 81134 và 82294 đang tạm dừng; worker con hiện có đã được để hoàn tất. Controller tự gửi CONT để tiếp tục chúng khi E0 kết thúc hoặc lỗi. Không kill generator/DUT cũ, không xóa experiment. Thời gian tạm dừng vẫn nằm trong wall-clock budget của runner v121 cũ; khi tiếp tục, runner có thể kết thúc arm sớm theo ngân sách cũ. Kết quả worker chưa kịp được parent ghi checkpoint vẫn nằm nguyên ở thư mục DUT để parent xử lý tiếp.

E0 khóa DUT cho từng lượt, lưu rồi phục hồi shared coverage và trace trong `finally`. Không xây lại DUT; không merge baseline. Hash baseline sau smoke và regression vẫn là `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`.

## Xem trạng thái và tiếp tục

Chạy trong WSL:

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
cat experiments/benchmark_v121/e0_riscvdv_v124/queue_state.json
tail -n 5 experiments/benchmark_v121/e0_riscvdv_v124/batch_100.log
cat experiments/benchmark_v121/e0_riscvdv_v124/REPORT_VI.md
```

Checkpoint được ghi sau mỗi test. Không khởi chạy bản thứ hai khi controller vẫn RUNNING. Nếu controller đã kết thúc và cần tiếp tục, adapter sẽ đọc lại native evidence đã checkpoint; bảo đảm các campaign khác không giữ DUT trước khi dùng lệnh:

```bash
python3 experiments/benchmark_v121/implementation_v124/fusion_e0_v124.py \
  --out experiments/benchmark_v121/e0_riscvdv_v124 \
  --tests 500 --seconds 14400
```

Thư mục test bị gián đoạn được giữ lại và đánh dấu, không lấy coverage chưa qualify. `coverage_curve.csv` ghi theo số test, thời gian và tổng retired instructions; `results.json` có chi tiết từng covergroup và danh sách bin chưa quan sát. `REPORT_VI.md` cập nhật sau mỗi test.

## Khoảng trống coverage

E1 hiện có 680/2.275 = 29,89% khi hợp baseline chung; đây là số đã có trước phiên này. Để đạt ít nhất 70% cần 1.593 bin, 80% cần 1.820 bin. Không thể suy ra chỉ tăng số test sẽ đạt những mốc đó.

Profile E0 hiện boot M, `no_csr_instr=1`, `no_data_page=1`; chưa có bằng chứng tạo stimulus IRQ ngoài. Sampling model có các scenario M→S/U, SRET, CSR PMP readback và interrupt gating/delegation. Vì vậy đây là đợt đo nền random hữu hạn, không phải closure đầy đủ. Các nhóm chưa chạm cần target/privilege/CSR/IRQ stimulus có kiểm chứng ở đợt riêng; giữ cùng universe khi so sánh. Không gán nhãn unreachable cho bin chỉ vì chưa quan sát. Không đổi model hay giảm mẫu số để nâng tỷ lệ.

Regression hiện có: 8 test benchmark v121 và 6 test E5 v122 đều PASS. Không sửa DATA/SEQUENCE/BMC hay các runner đang chạy; implementation mới đặt dưới experiments để giữ nguyên source pins của campaign cũ.
