# FusionDV CVA6 DUT Worker v1.15

Worker riêng: `tools/cva6_dut_worker_v115.py`; v114 giữ nguyên, có bản sao trong
`experiments/cva6_closure/round1h/v115_backups/`.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 -m py_compile tools/cva6_dut_worker_v115.py tools/test_cva6_dut_worker_v115.py
python3 -m unittest discover -s tools -p test_cva6_dut_worker_v115.py
python3 tools/cva6_dut_worker_v115.py --dry-run
# Chỉ chạy một lần khi dry-run đạt:
python3 tools/cva6_dut_worker_v115.py --execute --timeout 120 --max-cycles 30000
```

Mặc định dry-run; --execute opt-in. Timeout 1..180 giây, cycles 1..30000.
Không hỗ trợ merge. Chỉ chấp nhận ELF SHA đã biết và plan EXPLORE_M_GENERATOR
khớp hash provenance của runner. `tohost` lấy từ nm, phải là 0x80001000.
Baseline phải có 506/2275 bins, 38 groups, universe cva6_cov_8006298144a3ce6c.
Bridge đọc coverage ở `$CVA6/tests/round1e/cva6_verilator_bridge.py`.

Mỗi lần tạo thư mục `dut-v115-UTC-UUID` chứa result.json; execute có dut.log,
coverage_isolated.dat và bản lưu coverage/trace đã tồn tại. Hash của ELF, runner
result, plan, bridge, binary và baseline được ghi lại. Coverage cũ được chuyển
sang thư mục run trước DUT rồi khôi phục sau DUT; hai trace hiện có cũng được
lưu/khôi phục. Không dùng coverage cũ nếu DUT không tạo coverage mới.

Khóa chung `$CVA6/.fusiondv-dut-worker.lock` bằng flock không chờ; không xóa
lock file. Mọi launcher khác phải dùng cùng khóa. Worker kiểm tra process DUT
đang chạy, nhưng không thể ngăn launcher ngoài tự khởi động sau kiểm tra nếu
launcher đó bỏ qua khóa. Không chạy simulator thủ công đồng thời.

GNU timeout -k 5s giới hạn DUT; watchdog ngoài giết process group nếu wrapper
không kết thúc. SIGKILL/mất điện có thể ngăn khôi phục; bản cũ vẫn nằm trong
run directory để phục hồi thủ công. Không tự chạy lại DUT khi có lỗi.

DUT_COMPLETED yêu cầu rc=0 và `*** SUCCESS *** (tohost = 0)`.
Deviations/error/mismatch được trích từ log để review, không được miễn trừ.
Architectural equivalence luôn NOT_CHECKED. Completion không chứng minh ISA đúng.

Coverage comparison báo newly_hit, baseline_hits_absent_in_isolated và target
cg_m_ext.cp_operand_corner.max_signed. Bins baseline vắng trong testcase riêng
không phải regression cumulative. Target cần MUL family với operand
0x7fffffffffffffff; ELF có MUL chưa chứng minh exact operand. Không suy ra
Agent gain/closure chỉ từ diagnostic hay completion. Diagnostic
logs/diagnostics/mul_max_signed tuyệt đối không merge. DIVW divisor-zero đã hit
ở Round1G, không dùng lại làm lý do chọn target thiếu.

Official coverage giữ 506/2275 đến khi có workflow merge được cho phép riêng.
Review result.json, dut.log, deviations, universe và isolated target hits trước
khi đưa feedback mới cho planner; chỉ qualified candidate mới xét merge sau.
