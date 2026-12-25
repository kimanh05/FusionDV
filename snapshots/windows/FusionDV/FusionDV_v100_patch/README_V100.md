# FusionDV v1.0 — multi-strategy routing + reproducible ISS evaluation

## Trạng thái kỹ thuật (đọc trước khi demo)

Đây là **bản ISS research prototype**, chưa phải DUT/RTL verification system hoàn chỉnh.

- **DATA thực:** DRVFuzz gốc + SDModel + GCC/Spike + ISS checker (tái dùng v0.9.3).
- **SEQUENCE thực:** RISCV-DV PyFlow hazard/random + GCC/Spike + ISS checker (tái dùng v0.9.3). **Không phải SimFuzz gốc**.
- **Agent thật:** Qwen chạy local bằng Ollama chọn `strategy`, xác suất SDModel hoặc profile SEQUENCE; strict validator từ chối strategy không hỗ trợ goal; không tự gán HIT/MISS.
- **STATE:** chưa có BMCFuzz/Formal backend. **DUT coverage:** chưa đo.

Không gọi việc LLM trả về `DATA` cho goal tên `DIV_OVERFLOW` là chứng minh AI tốt hơn fixed registry. Phân loại 5 goal hiện tại quá dễ, thiếu ca khó và chưa có RTL.

## Cài đặt (Windows PowerShell, không phải Ubuntu)

1. Giải nén nguyên thư mục **`FusionDV_v100_patch`** vào `C:\Users\kiman\FusionDV`.
2. Mở PowerShell:

```powershell
cd C:\Users\kiman\FusionDV
.\.venv\Scripts\Activate.ps1
python .\FusionDV_v100_patch\install.py --plan
python .\FusionDV_v100_patch\install.py --apply
python -m unittest discover -s tests -p test_v100.py -v
python fusiondv.py doctor
```

Installer chỉ **thêm** ba script, một file test và ba lệnh vào `fusiondv.py`. Không xóa/sửa benchmark cũ, không đổi DRVFuzz/Spike/RISCV-DV, không xóa historical runs. Có backup launcher trong thư mục ngoài project.

## Demo 3–5 phút (mentor)

```powershell
# 1. Qwen gọi qua Ollama, CHỈ lựa chọn plan; không chạy tool
python fusiondv.py agent-v1 --goal DIV_OVERFLOW --policy llm --plan-only
python fusiondv.py agent-v1 --goal LW_ADD_ADJACENT_RAW --policy llm --plan-only

# 2. Qwen chọn strategy và gọi DRVFuzz -> Spike THẬT
python fusiondv.py agent-v1 --goal DIV_OVERFLOW --policy llm --budget 1

# 3. Qwen chọn strategy và gọi RISCV-DV -> GCC -> Spike THẬT
python fusiondv.py agent-v1 --goal LW_ADD_ADJACENT_RAW --policy llm --budget 1 --seed 43
```

Nếu `ROUTE_REJECTED`, LLM đã chọn sai strategy: ghi nhận lỗi thật, không có backend được chạy. Nếu SEQUENCE `MISS`, vẫn là kết quả hợp lệ nếu pipeline chạy thành công. Nếu mạng/Ollama timeout, `ERROR`, không chuyển thành HIT.

Kết quả lưu tại `experiments/runs_v100/<UTC>_<id>/result.json`: có `planning_seconds`, `backend_seconds`, route, evidence, scope ISS.

Muốn demo kiểm soát không dùng Qwen:

```powershell
python fusiondv.py agent-v1 --goal DIV_OVERFLOW --policy registry --budget 1
python fusiondv.py agent-v1 --goal LW_ADD_ADJACENT_RAW --policy registry --budget 1 --seed 43
```

## Thực nghiệm A — Routing decision, không dùng backend

Smoke:

```powershell
python fusiondv.py bench-router --repeats 1 --policies always_data registry llm
```

Đánh giá tiếp (5 goals × 10 repeats × 3 policies = 150 decisions, 50 lần gọi Qwen; có thể mất vài phút):

```powershell
python fusiondv.py bench-router --repeats 10 --policies always_data registry llm
```

`report.md`, `summary.json`, `decisions.csv` trong `experiments/router_v100/`. Các số đo: JSON validity, **routing accuracy** trên 5 goal, phân theo goal family, lỗi parser/LLM, median/p95 planner latency. `always_data` là naive baseline (4 DATA/1 SEQUENCE -> 80% nếu không lỗi). `registry` đã biết nhãn -> 100%, trần cho bài toán nhỏ này. Không khẳng định LLM có lợi ích hơn deterministic registry nếu bằng nhau, đừng gọi đây là đo coverage.

Cực kỳ quan trọng: lặp cùng 5 câu **không** tạo thành 50 bài toán mới/độc lập. Bộ dữ liệu có **chỉ 5 goals**, chia family lệch 4:1. Để đánh giá robust, cần thêm coverage holes khác biệt từ Coverage Matrix/testplan và trace thực của DUT.

## Thực nghiệm B — Backend ISS HIT/MISS thật, ngân sách bằng nhau

```powershell
# Chạy thử 1 seed × 5 config; có thể mất vài phút
python fusiondv.py bench-iss --seeds 43

# Sau khi ổn, chạy 10 seed cố định, mỗi config 10 trial, 1 testcase/trial
python fusiondv.py bench-iss --seeds 43:52
```

Cấu hình: `data_p05`, `data_p10` cho DIV_OVERFLOW; `sequence_hazard`, `sequence_random`, `sequence_combined` cho LW_ADD_ADJACENT_RAW. Output tại `experiments/iss_bench_v100/`: `config.json` (cả hash source v093), `trials.csv`, `summary.json`, `report.md`.

- **SEQUENCE**: cùng seed áp dụng cho mỗi profile -> matched seed comparison (còn phụ thuộc vào phiên bản generator).
- **DATA / DRVFuzz**: seed trong runner hiện **không điều khiển được DRVFuzz RNG**. Phải ghi *unpaired*, không nói có paired-randomness design. Với 10 trial/nhóm, khoảng tin cậy rộng.
- **Budget** = 1 mới trên mỗi trial, không dùng baseline hợp nhất 2/4 của v0.8.
- Ghi riêng `HIT`, `MISS`, `ERROR`, `UNVERIFIED` và thời gian; không bỏ `ERROR` mà báo thành tích đẹp.
- Không so sánh trực tiếp `% HIT` cho `DIV_OVERFLOW` và `LW_ADD_ADJACENT_RAW` như cùng một bài toán.
- Kết quả không đo RTL/DUT functional coverage; chỉ là điều kiện được checker xác nhận trên Spike.

Nên kiểm tra `sequence_feedback_v093.json` của 1–2 trial: decoded `lw`, trap/commit, RAW pairs, xác thực checker trước khi tin tỷ lệ HIT.

## Bằng chứng đã có trước v1.0 (KHÔNG thay bằng số liệu mới)

v0.8 đã chạy 30 trial/ policy, budget 2, baseline 2/4: Fixed OFF 0/30; Fixed ON p=.5 14/30; Rule-Based 16/30; Qwen 27/30; đối chứng Fixed ON p=1 27/30. Qwen và Fixed p=1 cùng 90%, với thời gian trung bình 13.73s và 2.62s (các run độc lập). Không chứng minh AI cải thiện closure. Giữ `benchmarks_v08/` nguyên trạng để có bằng chứng tái lập.

## Checklist trước khi báo cáo mentor

1. `python -m unittest discover -s tests -p test_v100.py -v` tất cả PASS.
2. Qwen `agent-v1 --plan-only` đúng strategy 2 goals, nêu số giây planning.
3. `agent-v1` thực thi **ít nhất một DATA và một SEQUENCE**: chỉ báo HIT nếu feedback thật xác nhận.
4. `bench-router` có report, không gọi nó là functional coverage.
5. `bench-iss` có report nếu có thời gian; thống kê n, lỗi, HIT, median time; không tổng hợp các goal khác nhau thành một “tỷ lệ coverage”.
6. Diễn giải hạn chế: DRVFuzz goal metadata, chưa SimFuzz/BMCFuzz, chưa RTL DUT.

**Tối thiểu để demo ngay:** unit tests + 2 lệnh `agent-v1 --plan-only` + 1 DATA/1 SEQUENCE execution. Để có kết quả nghiên cứu đáng tin hơn: chạy thực nghiệm B với ít nhất 10 seed và bổ sung nhiều goal từ coverage matrix/DUT, sửa checker/validation trước khi tuyên bố tối ưu được verification.
