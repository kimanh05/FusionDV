# FusionDV – Benchmark quy mô lớn (Synthetic)

**Mục tiêu:** kiểm tra khả năng **chọn strategy ban đầu** của Qwen3 chạy trên laptop Windows, so sánh công bằng với baseline và ghi số liệu tái lập được. **Không chứng minh coverage closure trên DUT**, và chưa đo Agent switching/handoff.

## Quy mô
- 36 archetype tình huống kiểm định (12 DATA / 12 SEQUENCE / 12 STATE)
- 10 cách diễn đạt/bối cảnh mỗi archetype: **360 synthetic goals**
- 100 random seeds cho mỗi goal: **36.000 goal–seed pairs / policy**
- 7 policy: FIXED_DATA / FIXED_SEQUENCE / FIXED_STATE / RANDOM_BALANCED / RULE_BASED / ORACLE_REFERENCE (mức trần do nhãn xác định) / LLM_ROUTER.
- 252.000 lượt goal–seed–policy (mỗi lượt được cấp tối đa 3 mock-tool attempts). Đây **không phải 252.000 test RTL**.

## Cách chạy trên Windows PowerShell
Đặt file `fusiondv_benchmark_large.py` vào `C:\Users\kiman\FusionDV` (cùng cấp `.venv`).

Thử nhanh không gọi LLM (kiểm tra luồng):

```powershell
.\.venv\Scripts\python.exe fusiondv_benchmark_large.py --goals 30 --seeds 5 --skip-llm
```

Thử nhanh có Qwen3 (kiểm tra Ollama):

```powershell
.\.venv\Scripts\python.exe fusiondv_benchmark_large.py --goals 30 --seeds 5
```

Chạy đủ quy mô (LLM được gọi một lần/goal và các quyết định được cache tự động):

```powershell
.\.venv\Scripts\python.exe fusiondv_benchmark_large.py --goals 360 --seeds 100
```

Nếu đang chạy mà dừng, cứ chạy lại đúng lệnh. File `fusiondv_large_results/llm_routing_cache.jsonl` giữ các lựa chọn Qwen3 trước đó. **Không xóa cache**. Trên GPU tích hợp + RAM 16 GB, 360 lần inference có thể mất đáng kể thời gian; tốc độ tùy máy, không có bảo đảm về thời lượng.

## Các file đầu ra

- `synthetic_goals.csv`: tất cả descriptions + nhãn tham chiếu (nhãn **không gửi cho Agent**).
- `routing_decisions.csv`: nhãn, chiến lược Rule-Based, quyết định Qwen3, đúng/sai.
- `synthetic_trials.csv`: mock outcomes cho các policy và seed.
- `benchmark_summary.csv`: closure rate, 95% CI theo seed, số attempt, chi phí mô phỏng.
- `run_manifest.json`: model và giả định môi trường mô phỏng.
- `llm_routing_cache.jsonl`: kết quả inference lưu dần để tiếp tục được.

## Nguyên tắc đọc kết quả

1. Xác suất HIT và chi phí trong mô phỏng được **định nghĩa bởi code**, không đo từ DUT. Kết quả closure chỉ hợp lệ trong mô hình giả định.
2. Bộ 360 goal thực chất chỉ có **36 scenario archetypes**. Không đánh đồng 36.000 lượt mô phỏng với 36.000 mục tiêu kiểm định độc lập.
3. `ORACLE_REFERENCE` đọc nhãn đúng để đặt mức trần **theo mô hình synthetic**; không phải một phương pháp triển khai được trong thực tế.
4. LLM và Rule-Based phải dùng cùng descriptions; không được sửa nhãn sau khi thấy kết quả.
5. Benchmark hiện đánh giá *initial routing*, **không** đánh giá tool calling vòng lặp, chuyển strategy, artifact handoff, hành vi của RTL, đối chiếu Spike hoặc coverage thực.
6. Các số liệu dùng trên slide nên ghi *Preliminary Synthetic Evaluation – Qwen3 4B; 36 archetypes/360 generated cases; 100 seeds; mock environment*.

## Bước kế tiếp để có giá trị kiểm định thực

Tích hợp generator tạo chương trình RISC-V, chạy trên ISS (Spike) và parse execution trace để xác nhận điều kiện coverage thực sự xuất hiện trong trace; sau đó tích hợp DUT/testbench khi có môi trường phù hợp. Luôn phân biệt **ISS-executed scenario coverage** với **DUT functional coverage** và **DUT correctness**.
