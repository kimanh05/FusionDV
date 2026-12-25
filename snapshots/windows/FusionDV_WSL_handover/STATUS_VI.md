# Bàn giao FusionDV — triển khai trên WSL máy cá nhân

Snapshot: 2026-10-26T01:48:52+07:00. Campaign vẫn đang chạy; số dưới đây là sơ bộ và không phải kết quả so sánh hoàn tất.

## Hai việc đã thực hiện

- Đã tạo `docs/FUSIONDV_CODEBASE_GUIDE_VI.md`: cây source thật, giải thích từng module Python/harness/config, hàm/lớp/import, input/output, phân biệt ISS cũ với CVA6 pipeline và tool upstream. Đã gửi lệnh mở guide và protocol trong VS Code thành công.
- Đã tạo runner benchmark tách biệt, chạy pilot DUT E1–E4 và khởi động batch thật tối đa 30 attempt hoặc 1800 giây mỗi arm. E5 được xếp hàng chờ resource lock, chưa có số formal thực ở snapshot này. E0 bị chặn do bằng chứng nguồn chưa đủ.

## Số đo batch chính (không cộng pilot/development)

|Arm|Attempt đã ghi|DUT completed|Union candidate /2275|Bin mới unique|Wall seconds|
|---|---:|---:|---:|---:|---:|
|E1|20|20|668 (29.36%)|162|769.85|
|E2|Chưa bắt đầu|—|—|—|—|
|E3|Chưa bắt đầu|—|—|—|—|
|E4|Chưa bắt đầu|—|—|—|—|

Chưa kết luận Qwen tốt hơn round-robin hay generator đơn lẻ. Chưa có multi-trial/seed statistics. Các bin mới là HIT_CANDIDATE, architectural equivalence NOT_CHECKED; deviations được giữ nguyên; không promote hay merge. 690/2275 development chỉ là lịch sử chưa merge, không đưa vào bảng này.

## Kiểm chứng đã thực thi

- 109 regression tools hiện có PASS; 34 coverage/closure/Cascade tests PASS; 8 runner contract tests PASS; 6 E5 policy gate tests PASS (157 tests riêng biệt).
- Pilot một test thật mỗi E1/E2/E3/E4: generator, DUT completion, exact native universe, feedback đều thành công. Chỉ dùng pilot kiểm dụng cụ đo.
- Replay contract trên corpus main đã kiểm bằng dry-run worker, không chạy DUT lần hai và không cộng gain.
- Source cũ đổi: `[]`. Baseline SHA256 vẫn `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. Không sửa baseline hay sampler/DUT source.

## File mới và công dụng

|File|Công dụng|
|---|---|
|`tools/cva6_benchmark_v121.py`|E1–E4 riêng history, pins, counts/timing, checkpoint và CSV/JSON/SVG.|
|`tools/cva6_benchmark_worker_v121.py`|DUT worker riêng cho deterministic/live benchmark; lock/restore shared artifacts.|
|`tools/cva6_benchmark_v122.py`|Thêm E5 độc lập; revalidate history/stagnation và skip target đã HIT; bounded JALR only.|
|`tools/cva6_benchmark_worker_v122.py`|Worker E5, giữ validation formal/RVFI/native của v120.|
|`tools/cva6_benchmark_replay_v121.py`|Replay corpus ELF pin, không giả seeded DATA generation.|
|`tools/cva6_benchmark_resume_v123.py`|Resume v121 theo tập file pin ban đầu; file mới không liên quan không chặn resume.|
|`tools/analyze_fusion_benchmark_v123.py`|Tái kiểm native row/cost/token theo arm/strategy, xuất snapshot analysis.|
|`tools/queue_fusion_e5_v122.py`|Chờ khóa campaign rồi chạy E5 bounded.|
|`tools/test_cva6_benchmark_v121.py`, `tools/test_cva6_benchmark_e5_v122.py`|Contract, tamper baseline/source, exact overlap và gate tests.|
|`docs/FUSIONDV_CODEBASE_GUIDE_VI.md`, `docs/BENCHMARK_PROTOCOL_VI.md`|Guide và protocol/lệnh từng bước.|

Backup trước thay đổi: `backups/benchmark_v121_initial/source_before.tar.gz` và `source_manifest.json`. Snapshot source benchmark và provenance audit nằm trong `experiments/benchmark_v121/`.

## Chỗ xem và tiếp tục

Repo: `/home/kiman/fusiondv-cva6-integration-v110`.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
code docs/FUSIONDV_CODEBASE_GUIDE_VI.md docs/BENCHMARK_PROTOCOL_VI.md
tail -f experiments/benchmark_v121/main_20261026.log
python3 tools/analyze_fusion_benchmark_v123.py --root experiments/benchmark_v121/main_20261026
```

Bảng/đồ thị live: `experiments/benchmark_v121/main_20261026/REPORT_VI.md`, `results.csv`, `results.json`, `coverage_vs_elapsed_seconds.svg`, `coverage_vs_attempt.svg`, `overlap.json`. E5 queue: `experiments/benchmark_v121/e5_queue.log`.

Nếu tiến trình chính thực sự đã dừng, resume đúng cấu hình (không gọi khi tiến trình còn chạy):

```bash
python3 tools/cva6_benchmark_resume_v123.py --out experiments/benchmark_v121/main_20261026 --tests 30 --seconds 1800 --trials 1 --resume
```

## Giới hạn còn lại

- DATA pin không có seed CLI; chỉ đảm bảo corpus/DUT replay bằng ELF/hash, không khẳng định generator DATA cùng seed.
- E0 chưa thực thi: PyFlow riêng 321 HIT và các file Round1G còn lưu không tái tạo 506 exact baseline bins; không giả nhãn riscv-dv-only.
- Batch đang chạy, chưa hoàn tất E1–E5 và chưa chạy full 60 phút × nhiều trial. Lệnh full batch/chạy lại nằm trong protocol. Source E5 có gate tests nhưng chưa có kết quả formal benchmark thực; không thay bằng kết quả development.
- Chi phí tiền/điện NOT_MEASURED; token/model latency có metrics; preflight chung chưa được chia vào timing từng arm.
- Các bản copy trong thư mục Windows là snapshot; kết quả đang cập nhật nằm trong WSL.