## 1. File đã tạo / sửa

**Tạo mới**

| File | Vai trò |
|---|---|
| `fusiondv-cva6-integration-v110/tools/fusiondv_modeb.py` | Mode B cho DRVFuzz: shim DUT, trace adapter, runner native, quy đổi coverage bằng common validator (`validate`), view `summary.json`/`events.jsonl` tương thích với phân tích Mode A |
| `fusiondv-cva6-integration-v110/tools/fusiondv_modeb_cva6_shim` | File thực thi đặt vào `RISCV_WRAPPER_CVA6_RV64_BIN` cho DRVFuzz |
| `fusiondv-cva6-integration-v110/tools/test_fusiondv_modeb.py` | 3 test: adapter store/exception; vòng native chạy được; **DUT chạy qua shim = DUT chạy bởi common runner** (trace, commit log, coverage DB, hits, gate, oracle) |
| `r7/bench/run_queue.py` | Driver benchmark mới: tuần tự hoặc tối đa 2 job, watchdog RAM, resume, ghi tài nguyên từng job, dừng cả cây tiến trình |
| `r7/bench/triage_modeb.py` | Triage Mode B: quy tắc `triage_bench` trên các run đã validate + phân loại/xác nhận phát hiện native của DRVFuzz |
| `r7/bench/derive_hybrid_trigger.py`, `r7/bench/hybrid_trigger.json` | Dẫn xuất ngưỡng Hybrid từ dữ liệu phát triển (main1, nhánh UCB) |
| `r7/bench/ext1_plan.json` | Kế hoạch benchmark mở rộng, ghi trước khi chạy |
| `r7/bench/modeb/MODEB_AUDIT.json`, `r7/bench/modeb/drvfuzz/probe*` | Audit Mode B ba backend + bằng chứng probe |
| `r7/triage/fpu/` (`ieee_ref.py`, `fpu_triage.py`, `sticky_fit.py`, `make_repro.py`, `FPU_TRIAGE.json`, `instances_main1.json`, `groups_main1.json`, `repro/`) | Triage FPU với tham chiếu IEEE độc lập, fit mô hình, reproducer tối thiểu |
| `r7/review/CLAUDE_md_before_20261108_session2.md` | Bản CLAUDE.md trước khi sửa |

**Sửa**

| File | Thay đổi |
|---|---|
| `tools/fusiondv_orchestrate.py` | Hoàn thiện `HybridPlanner` (phần đã viết dở trước khi WSL treo): thêm backoff cooldown, ghi trạng thái trigger; **sửa lỗi**: packet gửi Claude trước đây không chứa trường `invocation` nên Claude không biết mình ở chế độ Hybrid; ghi `hybrid_source` vào mỗi attempt; ghi tham số Hybrid và phiên bản Claude CLI vào `campaign_config.json` |
| `tools/test_fusiondv_orchestrate.py` | +2 test Hybrid (13 → 15) |
| `configs/backend_capabilities.json` | Thêm `native_mode` cho từng backend (không đi vào packet của planner) |
| `r7/bench/analyze_bench.py` | Nhánh hybrid/Mode B, CPU/RAM từ `job.json`, số lần gọi Claude, số đợt plateau, bins/giây, so sánh cặp theo seed + sign test |
| `r7/bench/triage_bench.py` | Bỏ qua campaign Mode B (để không ghi đè `triage.json` của `triage_modeb.py`) |
| `CLAUDE.md` | Viết lại (xem §3) |
| `r7/bench/analysis/main1/{tables.md,metrics.json}` | Được tạo lại với cột mới khi thử `analyze_bench.py`; các số cũ giữ nguyên (đã đối chiếu) |

Không sửa RTL, oracle, scope, checkpoint, DUT/Spike, nguồn upstream, `known_issues.json`, `evidence/`.

## FPU table source
