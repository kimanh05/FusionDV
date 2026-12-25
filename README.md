# FusionDV

FusionDV là prototype coverage closure cho kiểm định CPU RISC-V trên CVA6. Mã R7 nối báo cáo coverage và checkpoint với bộ điều phối chọn backend, sinh testcase, chạy DUT, đối chiếu oracle và ghi riêng coverage observed và validated.

## Bắt đầu từ R7

- [Báo cáo R7](BAO_CAO_R7_VI.md), [báo cáo coverage closure](BAO_CAO_COVERAGE_CLOSURE_R7_20261111_VI.md) và [đối chiếu kết quả](BAO_CAO_CONSISTENCY_FUSIONDV_20261111_VI.md).
- [Điều phối](fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py), [backend](fusiondv-cva6-integration-v110/tools/fusiondv_backends.py), [GPT qua Codex CLI](fusiondv-cva6-integration-v110/tools/fusiondv_codex.py) và [adapter OpenAI](fusiondv-cva6-integration-v110/tools/fusiondv_openai.py).
- [Báo cáo Hybrid GPT](BAO_CAO_FUSIONDV_HYBRID_GPT_20261110_VI.md), [runner benchmark](r7/bench/run_bench.py), [hàng đợi](r7/bench/run_queue.py) và [phân tích benchmark](r7/bench/analysis/).
- [Điểm vào campaign WT](run.sh), [patch DUT R7](r7/build/patches/) và [patch dependency kèm commit gốc](dependency-patches/).

## Kiểm tra nhanh trên Linux

Từ gốc repo, xem tùy chọn của campaign và chạy bộ kiểm thử offline có mock cho điều phối và giới hạn gọi GPT.

~~~bash
bash run.sh --help
cd fusiondv-cva6-integration-v110/tools
python3 -B -m unittest test_fusiondv_gpt_budget test_fusiondv_codex
~~~

Bộ `test_fusiondv_orchestrate` có ca gọi generator và công cụ formal thật. Chạy bộ này sau khi cấp dependency theo cấu hình hiện hành. Baseline WT/E0 và các fixture coverage có SHA ghim nằm trong `evidence/`.

Chạy DUT thực cần toolchain RISC-V, Spike, Verilator, CVA6 và backend tương ứng với checkpoint. Xem [README bàn giao WT](README_R4.md), [test plan](TESTPLAN.md), [hướng dẫn codebase](fusiondv-cva6-integration-v110/docs/FUSIONDV_CODEBASE_GUIDE_VI.md) và [commit gốc dependency](dependency-patches/BASE_REVISIONS.tsv). Các script setup/replay và manifest SHA của release cũ tham chiếu môi trường và binary của gói gốc. Khi mang sang server, cần cấp các artifact được ghim và cấu hình lại đường dẫn theo môi trường thực tế.

## Các mốc trước R7

- [Bản tích hợp CVA6 trước R7 trên WSL](snapshots/wsl/fusiondv-cva6-integration-v110/) và [bản bàn giao R6](snapshots/wsl/fusiondv-r6-20261106/).
- [Prototype trên Windows](snapshots/windows/FusionDV/) và [bản bàn giao tổng hợp](snapshots/windows/TT_Viettel/FusionDV_Ban_giao_TT_Viettel.md).
- [Các bản Windows](snapshots/windows/), [các bản WSL](snapshots/wsl/) và [mã trong các gói patch trước đây](snapshots/packages/).

Snapshot Git ưu tiên mã, test, cấu hình, báo cáo, patch và dữ liệu tóm tắt. Máy gốc giữ các venv, binary DUT/ISS, archive release, cây dependency và dữ liệu trung gian của các lượt chạy cũ. Các mốc benchmark dùng checkpoint và ngân sách riêng. Đọc báo cáo của mốc tương ứng trước khi so sánh kết quả giữa các phương pháp.
