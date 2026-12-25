# Benchmark CVA6 — cách dùng và giới hạn bằng chứng

Repo đang chạy thực: `/home/kiman/fusiondv-cva6-integration-v110` trong Ubuntu WSL trên máy cá nhân. Không dùng server Viettel/VCS.

## Đã triển khai gì?

|Nhánh|Chính sách|Thực thi|
|---|---|---|
|E0|RISCV-DV-only|Chặn. Log có PyFlow nhưng chưa chứng minh nguồn toàn bộ baseline; chưa có adapter E0 được kiểm chứng trong runner này.|
|E1|DRVFuzz DATA-only|Runner v121; không qua Qwen.|
|E2|Cascade SEQUENCE-only|Runner v121; seed Cascade rõ ràng.|
|E3|DATA, SEQUENCE luân phiên quyết định trước|Runner v121; bắt đầu DATA, không tự chuyển AUTO.|
|E4|Qwen local chọn giữa DATA và SEQUENCE mỗi test|Runner v121; request/response/metrics thật được lưu, lỗi model không tự fallback.|
|E5|Qwen như E4, thêm fallback formal đắt|Runner v122, arm độc lập; sau 5 test DUT-completed liên tiếp có unique_new=0 và target JALR duy nhất chưa HIT trong chính arm. Target đã HIT thì bỏ qua. Chưa có kết quả formal của E5 trong snapshot đầu.|

STATE chỉ là `CVA6_JALR_PROXY_BMC_V120` trên branch_unit, không phải port BMCFuzz full-core. Không dùng HIT từ development để bỏ qua hay thưởng coverage cho arm mới. Kết quả E5 chỉ được công bố khi có bằng chứng thực, không lấy unit tests thay formal/DUT benchmark.

## Baseline và tính công bằng

Official Round1G giữ nguyên 506/2275, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. Native universe exact 2275 bin IDs và fingerprint được đối chiếu trước khi tính gain. `baseline_provenance_audit.json` lưu git HEAD/status và hash source RTL/Rust/TOML; manifest từng campaign lưu source/tool/profile/DUT binary pins và full bin ID list.

Audit tìm thấy native PyFlow riêng có 321 HIT; các file Round1G còn lưu không tái tạo được exact 506-bin baseline. Vì vậy không gọi baseline 506 là riscv-dv-only. Chi tiết trong `experiments/benchmark_v121/BASELINE_PROVENANCE_VI.md`.

Union development 690/2275 (184 ngoài official) là candidate chưa merge qua nhiều run, không phải arm benchmark. Runner không đọc experience memory, pending ledger hoặc latest_feedback của development. Mỗi arm/trial bắt đầu từ cùng baseline; lỗi không cộng coverage; corpus và log được giữ riêng. DUT worker dùng cùng `.fusiondv-dut-worker.lock`, bảo toàn coverage/trace chung và timeout toàn process group.

DRVFuzz pin hiện tại không cung cấp seed CLI và dùng `rand::rng()` nội bộ. Do đó **không có seeded generation pairing cho DATA**. Seed trial chỉ kiểm soát Cascade. Corpus ELF/assembly/testcase và command/hash được lưu để tái chạy DUT; không gọi metadata seed là reproducibility của DRVFuzz. Qwen temperature=0 cũng không phải bảo đảm bit-for-bit lựa chọn model.

Giới hạn công việc bằng số attempt và thời gian. Batch đầu: E1–E4 mỗi arm tối đa 30 attempt hoặc 1800 giây active wall time, một trial; E5 cùng giới hạn nhưng chạy riêng sau khi tài nguyên rảnh. Đây là batch sơ bộ, chưa phải 60 phút × nhiều seed/trial. Simulator được pin cùng binary, cùng 30000 max cycles và 120 giây timeout mỗi test. Wall time arm tính từ vòng đầu, bao gồm kiểm tra pin mỗi test, LLM, generator/biên dịch, DUT và native feedback; preflight chung trước arm chưa được phân bổ. Không dùng chỉ simulator CPU time thay tổng thời gian. Báo cáo chi phí tiền và điện là NOT_MEASURED, token/latency model được lưu.

Biên dịch ở đây là biên dịch/link ELF do generator thực hiện. DUT Verilator dùng binary đã build sẵn và được pin SHA chung cho mọi arm; phiên này không đo lại chi phí build simulator từ RTL. Các attempt được chạy tuần tự do simulator ghi shared coverage; arm chạy sau không dùng coverage/memory của arm trước. Khác biệt tải máy theo thời điểm chưa được loại bỏ bằng random hóa thứ tự arm hay nhiều trial, nên batch đầu chưa đủ cho kết luận thống kê.

## Đọc kết quả đang cập nhật

Trong `experiments/benchmark_v121/main_20261026/`:

- `manifest.json`: cấu hình, source/tool pins, baseline SHA và exact universe.
- `results.json`, `results.csv`: attempt, generated/valid/completed, new-HIT test, unique new bins, union từng arm/trial, timing và lỗi.
- `REPORT_VI.md`: bảng tổng hợp hiện tại; `overlap.json`: giao exact new-bin sets giữa các arm/trial.
- `coverage_vs_elapsed_seconds.svg`, `coverage_vs_attempt.svg`: coverage theo thời gian và số test đã thử; đường bậc thang từ điểm đo thật.
- Mỗi `E*_trial*/test*/`: plan, generator corpus, log biên dịch/sinh, worker/DUT log, native `.dat`, feedback và measurement.
- E4 có `qwen_request.json`, `qwen_ollama.json`, `qwen_metrics.json` chứa model response, token và latency thực.
- `analysis/verified_statistics.json`, `analysis/costs.csv`: snapshot tái kiểm native cùng token/chi phí thời gian theo strategy; chạy lệnh bên dưới để cập nhật.

Nhánh E5 dùng thư mục `experiments/benchmark_v121/e5_20261026/` khi bắt đầu; trạng thái chờ nằm trong `experiments/benchmark_v121/e5_queue.log`. Không suy ra E5 đã chạy từ việc có code hoặc queue.

Mọi gain là **HIT_CANDIDATE**, architectural equivalence NOT_CHECKED; không promote, không merge. DUT SUCCESS hoặc Spike exit 0 chưa chứng minh mọi instruction có kết quả kiến trúc đúng. Deviations được giữ lại để review; không loại bin hay hạ mẫu số. Chưa có khoảng tin cậy hoặc kết luận Qwen vượt deterministic từ một trial.

## Lệnh ngắn, chạy trong terminal WSL

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
code docs/FUSIONDV_CODEBASE_GUIDE_VI.md docs/BENCHMARK_PROTOCOL_VI.md
tail -f experiments/benchmark_v121/main_20261026.log
```

Cập nhật bảng native/cost, không chạy thêm DUT:

```bash
python3 tools/analyze_fusion_benchmark_v123.py --root experiments/benchmark_v121/main_20261026
```

Nếu tiến trình chính đã dừng, giữ nguyên thư mục và cấu hình rồi resume; không gọi lệnh resume đồng thời với campaign còn chạy:

```bash
python3 tools/cva6_benchmark_resume_v123.py --out experiments/benchmark_v121/main_20261026 --tests 30 --seconds 1800 --trials 1 --resume
```

Helper resume kiểm đúng tập file pin ban đầu và cho phép có file mới không liên quan; file pin cũ drift vẫn bị chặn. Nó tái kiểm chứng native các row hoàn tất. Reservation bị ngắt giữa chừng được đếm thành attempt lỗi, không dùng lại hay tự cộng HIT; bằng chứng còn giữ để audit. Thời gian offline không tính vào active arm budget. Không tự đổi config/budget khi resume.

Chạy batch độc lập lớn hơn sau batch đầu (không nối với history development):

```bash
python3 tools/cva6_benchmark_v122.py --out experiments/benchmark_v121/full_3trials_60min --arms E1 E2 E3 E4 E5 --tests 300 --seconds 3600 --trials 3
```

Đây là lệnh tái lập đề xuất, **chưa chạy** full batch này. Cần để máy hoạt động trong nhiều giờ. Để resume batch v122, dùng cùng lệnh và thêm `--resume`, với source giữ nguyên từ lúc khởi tạo.

Sau khi DUT campaign đã dừng, có thể replay một corpus main đã hoàn tất (đổi tên thư mục output mới mỗi lần):

```bash
python3 tools/cva6_benchmark_replay_v121.py --generator experiments/benchmark_v121/main_20261026/E1_trial0/test00000/generator --out experiments/benchmark_v121/replay_main_case0
```

Replay kiểm source pin và corpus, không chạy lại DRVFuzz hay Qwen, không phải một testcase mới để cộng vào hiệu quả generator. Không chạy đồng thời với DUT đang giữ lock.

## Backup và kiểm tra

Source cũ được backup trước khi thêm runner tại `backups/benchmark_v121_initial/source_before.tar.gz`, kèm `source_manifest.json`. Các module cũ không bị sửa; worker/runner benchmark dùng file riêng để không làm drift pin development. Kiểm tra đã thực thi: 109 regression tools hiện có, 34 coverage/Cascade tests, 8 runner contract tests và 6 E5 gate tests đều PASS. Pilot E1–E4 đã dùng generator, DUT và native coverage thật; pilot chỉ xác nhận instrumentation, không dùng để chứng minh superiority.
