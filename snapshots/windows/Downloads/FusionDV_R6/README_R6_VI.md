# FusionDV R6 cho CVA6 PULP WT

Tài liệu này hướng dẫn kiểm chứng R6. Trạng thái hiện tại nằm trong `BAO_CAO_R6_VI.md`. Sau khi có ZIP đã xác minh, số liệu của bản phát hành nằm trong `evidence/r6/comparison.json` và hai `summary.json`.

## Kiểm tra sau khi giải nén

Giải nén vào hệ tệp Linux phân biệt chữ hoa và chữ thường. ZIP giữ các artifact lịch sử có cả `program.S` và `program.s` trong cùng thư mục. Môi trường replay cần Ubuntu, Python 3, Verilator, GNU binutils/GCC cho RISC-V và các binary DUT/Spike đã ghim trong gói. Các tuyến cần backend ngoài sẽ chạy preflight riêng.

```bash
sha256sum -c FusionDV_Mentor_20261106_Agent_BMC_WT_R6.zip.sha256
unzip FusionDV_Mentor_20261106_Agent_BMC_WT_R6.zip -d ~/fusiondv-r6
cd ~/fusiondv-r6
sha256sum -c --quiet SHA256SUMS
sha256sum -c wt_evidence.json.sha256
bash setup.sh
(cd fusiondv-cva6-integration-v110/tools && python3 -m unittest -v \
  test_cva6_agent test_cva6_compact_v116 test_cva6_hole_analysis test_cva6_wt_evidence)
```

## Chạy cùng checkpoint và ngân sách

Chạy lần lượt trên cùng máy, với cùng toolchain và phạm vi WT. Ollama Windows cần model `qwen3:4b-instruct` và WSL cần gọi được cầu nối PowerShell. `--provider ollama` dùng endpoint HTTP cục bộ hoặc endpoint đã cấu hình. Để dùng Claude, chỉ định `--provider claude --model <model>` với model hỗ trợ structured outputs và cung cấp `ANTHROPIC_API_KEY` qua môi trường. Adapter Claude được kiểm bằng mock.

```bash
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
flags=(--post-r3 --wt-evidence wt_evidence.json --rounds 2 --plateau 0
       --timeout 90 --llm-timeout 240 --seconds 900 --max-cycles 30000
       --agent-retries 1 --agent-fallback stop)
bash run.sh campaign "${flags[@]}" --provider deterministic --out runs/deterministic
bash run.sh campaign "${flags[@]}" --provider windows-ollama --out runs/qwen
bash run.sh campaign "${flags[@]}" --provider deterministic --out runs/deterministic --resume
bash run.sh campaign "${flags[@]}" --provider windows-ollama --out runs/qwen --resume
```

Đọc `selector_context.json` để xem target, predicate RTL, tài liệu liên kết, lịch sử và SHA của gói bằng chứng. `decision_*_metrics.json` ghi thời gian chờ model. `feedback.json` ghi gate, native ID, coverage delta và SHA của artifact. `summary.json` ghi thời gian tổng, số lượt, thời gian tới từng target và số bin validated quy đổi theo giờ. Mốc thời gian tới target gồm lập kế hoạch và thực thi. Một cặp chạy là phép đo tại chỗ, có thể chịu ảnh hưởng của khởi động model và thứ tự chạy.

Agent phân tích và đề xuất stimulus, oracle và cách thực thi. Python kiểm tra trích dẫn và binding đã đăng ký trước khi chạy. `NEEDS_GENERATOR` yêu cầu điều khiển stimulus. `NEEDS_HARNESS` yêu cầu hỗ trợ thiết lập hoặc quan sát trạng thái. `NEEDS_ORACLE` yêu cầu kiểm tra độc lập đủ mạnh. `BLOCKED_NEEDS_EXTENSION` ghi trường hợp chưa có tuyến thực thi đã đăng ký mà nguyên nhân chưa phân loại được. Các trạng thái này được lưu dưới dạng kế hoạch kỹ thuật và không cấp credit.

Trong workspace, chạy `bash run_fresh_r6.sh`, rồi `bash verify_replay_r6.sh | tee r6-live-verification/reproducibility.log` với `set -o pipefail`. `bash package_r6.sh` kiểm điều kiện phát hành, giải nén ZIP vào thư mục mới, kiểm toàn bộ SHA, chạy regression và chạy lại deterministic trước khi xuất ZIP.
