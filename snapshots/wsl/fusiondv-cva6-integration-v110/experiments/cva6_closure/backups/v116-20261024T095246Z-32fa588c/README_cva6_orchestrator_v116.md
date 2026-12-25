# Một lệnh điều phối FusionDV v116

Chạy từ terminal WSL. Dry-run dùng Qwen giả lập, kiểm tra baseline/profile thật và nối các bước bằng dữ liệu mô phỏng. Không sinh ELF, không khởi chạy DUT, không suy ra coverage gain từ dry-run.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110 && python3 tools/cva6_orchestrator_v116.py --dry-run --mock-qwen
```

Chỉ khi chủ động muốn chạy **một round thật** (Qwen Windows + sinh một testcase + DUT tối đa 120 giây/30000 cycles):

```bash
cd /home/kiman/fusiondv-cva6-integration-v110 && python3 tools/cva6_orchestrator_v116.py --execute --timeout 120 --max-cycles 30000 --llm-timeout 300
```

Luồng: baseline native và JSON phải khớp → thu Experience Memory → xác minh feedback v115 đã có → Qwen v114 nhận memory và feedback → kiểm tra plan/provenance/profile → DRVFuzz DATA → ELF và manifest hash → adapter worker v115 → so coverage cô lập → feedback → memory snapshot mới → plan-only tiếp theo. Plan sau không được thực thi tự động.

Mỗi lần có thư mục riêng ở `experiments/cva6_closure/orchestrator_v116`. Có thể thêm `--run-id TEN_DUY_NHAT`; dùng lại ID bị từ chối, không tự replay round đã chạy hoặc gián đoạn. `result.json` ghi trạng thái và lỗi; log từng stage giữ riêng. Không có resume tự động. Tối đa hai lần yêu cầu planner; plan diagnostic, inspection cũ, stale hoặc action không hỗ trợ bị từ chối, không fallback ngầm. Qwen dùng bridge UTF-8 v114, context 8192; không gọi model thật trong mock dry-run.

Worker adapter giữ khóa chung `$CVA6/.fusiondv-dut-worker.lock`, lưu/khôi phục coverage và trace như v115. Orchestrator có khóa riêng để ngăn hai round đồng thời. Launcher ngoài không dùng khóa chung vẫn có thể gây xung đột; không chạy simulator thủ công cùng lúc. SIGKILL/mất điện có thể cần phục hồi từ bản lưu worker.

Chỉ DATA/DRVFuzz profile đã xác minh được nối. RISCV-DV SEQUENCE **CHƯA TÍCH HỢP**. Adapter mới thay pin ELF cũ bằng manifest hash + plan v114 + profile đã xác minh; nhánh DUT mới chưa được chạy thật trong lần triển khai này. Nếu generator không tạo tohost hợp lệ, worker chặn trước mô phỏng. Dry-run mô phỏng phần generator/DUT/compare, không chứng minh round thật sẽ thành công.

Collector memory v1 được tái dùng nguyên trạng; `memory_before.json`/`memory_after.json` là lớp bổ sung cho feedback v115/v116 và được chuyển vào planner. Các snapshot và plan được giữ theo round, không sửa memory cũ. Coverage chính thức **506/2275**, 38 groups; 44 bins cũ vẫn là candidate chưa review/merge. Diagnostic không tính Agent gain, không merge. Known issues REPORT_ONLY, không waiver, không đổi mẫu số, equivalence NOT_CHECKED. Không có merge CLI.

Kiểm thử:
```bash
python3 -m unittest discover -s tools -p test_cva6_orchestrator_v116.py
```

Các file v114/v115 giữ nguyên; backup file v116 có sẵn (nếu có) nằm ở `experiments/cva6_closure/backups/v116-*` kèm manifest. Không chạy `--execute` trong bước triển khai/kiểm thử.
