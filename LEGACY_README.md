# Bàn giao FusionDV · CVA6 · 06/11/2026

## Demo dưới 10 phút

Dùng Ubuntu 24.04 trên WSL2 x86-64, giải nén vào filesystem Linux để giữ quyền chạy. Archive chứa simulator WT lịch sử, DRVFuzz, Spike và các dependency Python của Cascade cho Python **3.12**. Mốc demo của bộ điều phối là **Round1G 506/2.275**, có pin độc lập với C70 và báo cáo WT tháng 11.

```bash
# Nếu máy chưa có WSL, chạy "wsl --install -d Ubuntu-24.04" trong PowerShell.
sudo apt update
sudo apt install -y python3 coreutils util-linux procps gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf
mkdir -p ~/fusiondv-mentor
tar -xzf /mnt/c/path/FusionDV_Mentor_20261106.tar.gz -C ~/fusiondv-mentor
cd ~/fusiondv-mentor
sha256sum -c SHA256SUMS > checksum.log && tail -n 3 checksum.log
python3 verify_release.py
python3 verify_release.py --preflight
cd fusiondv-cva6-integration-v110
python3 tools/cva6_orchestrator_v116.py --dry-run --mock-qwen \
  --mock-backend DATA --goal DATA --skip-advisory
```

Kỳ vọng bốn unit test PASS và `DRY_RUN_PASS` cho DATA nếu toolchain sẵn sàng. Đổi cả `--goal` và `--mock-backend` sang `SEQUENCE` hoặc `STATE` để thử đúng nhánh tương ứng. Mock chạy kiểm tra luồng và ghi artifact, không sinh ELF hay chạy simulator. Preflight là kiểm tra khả dụng generator. Nếu STATE thiếu bộ formal đúng pin, nó in `UNAVAILABLE`.

## Bật STATE JALR

Gói dùng bốn tệp đã khôi phục theo SHA từ backup WSL cho bridge và sampler. Giữ source CVA6 đang làm việc riêng. Đặt OSS CAD Suite **20261013** đúng build đã pin tại `riscv-tools/oss-cad-suite` trong release. Có thể tạo liên kết đến bản cài đã đối chiếu trên máy này.

```bash
cd ~/fusiondv-mentor
ln -s "$HOME/riscv-tools/oss-cad-suite" riscv-tools/oss-cad-suite
python3 verify_release.py --preflight
python3 fusiondv-cva6-integration-v110/tools/cva6_state_proxy_v120.py
```

Các file formal trong suite, GCC, RTL branch unit, simulator, bridge và sampler phải khớp từng SHA trong `configs/cva6_state_proxy_v120.json`. Preflight ghi đường dẫn, expected và actual ở lỗi đầu tiên. Nếu máy mentor chưa có đúng build, chép bản suite đã xác minh rồi chạy lại. Giữ nguyên các pin. STATE chỉ có target `cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_1`. Solver cover sâu 2 bước, sinh witness từ branch-unit proxy, biên dịch ELF rồi kiểm tra input, đích và link bằng RVFI cùng native target HIT. Full-core formal và temporal equivalence vẫn ngoài phạm vi.

## Model và chạy một vòng thật

Ollama trong WSL dùng `FUSIONDV_PROVIDER=ollama` mặc định, endpoint loopback 11434. Chạy `ollama pull qwen3:4b-instruct` và `ollama serve` nếu dịch vụ chưa chạy. Với Ollama chạy trên Windows, chọn `windows-ollama`, cần WSL interop cho PowerShell và thư mục TEMP Windows.

```bash
cd ~/fusiondv-mentor/fusiondv-cva6-integration-v110
export FUSIONDV_PROVIDER=windows-ollama
export FUSIONDV_MODEL=qwen3:4b-instruct
# AUTO để Qwen chọn một backend hợp lệ. --plan-only dừng trước generator.
python3 tools/cva6_orchestrator_v116.py --plan-only --goal AUTO --llm-timeout 75
# Một smoke DATA khi cần chạy thật
python3 tools/cva6_orchestrator_v116.py --execute --goal DATA --skip-advisory \
  --round round1mentordata --timeout 45 --llm-timeout 75
```

Để dùng Claude, mentor nhập model ID Messages API được cấp và API key tại máy. Lựa chọn model/effort trong giao diện Claude không tự cấu hình API. Cấu hình sau gửi context compact sang Anthropic.

```bash
export FUSIONDV_PROVIDER=claude
read -rp 'Claude model ID: ' FUSIONDV_MODEL; export FUSIONDV_MODEL
read -rsp 'Anthropic API key: ' ANTHROPIC_API_KEY; export ANTHROPIC_API_KEY; echo
python3 tools/cva6_orchestrator_v116.py --plan-only --goal AUTO --llm-timeout 75
unset ANTHROPIC_API_KEY
```

Key chỉ qua header, log giữ payload và response. Chọn model hỗ trợ Structured Outputs. Adapter Claude chưa gọi live trong lần bàn giao. [Claude Messages API](https://platform.claude.com/docs/en/api/http/messages) · [Structured Outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)

`FUSIONDV_TOOLS_ROOT` có thể trỏ tới bộ công cụ riêng theo cùng layout. Để quay về Ollama, đặt lại provider và model trước khi tạo plan mới. Resume ràng buộc model, provider khi execute, round, baseline, feedback và hash bằng chứng. Dùng run ID mới sau lỗi. Xem `result.json`, `plan_availability.json`, `plan_*_metrics.json`, `plan_rejection_*.json`, `generator/generate.log` và DUT logs dưới `experiments/cva6_closure/`. Thiếu backend trong AUTO thì bộ chọn chỉ nhận phần còn khả dụng. Goal buộc một backend, nếu backend bị chặn vòng dừng trước generation. Output lỗi, thiếu schema hoặc timeout không tự chuyển thành lệnh chạy. Lần thử lại semantic tối đa một lượt, dùng thông báo từ validator.

## Cách điều phối

```mermaid
flowchart LR
    A[Native baseline và coverage holes] --> B[Kiểm tra pin và lọc goal]
    B --> C[Qwen hoặc Claude chọn action ID]
    C --> D[Schema và semantic validation]
    D --> E[DATA DRVFuzz]
    D --> F[SEQUENCE Cascade]
    D --> G[STATE JALR proxy]
    E --> H[ELF và manifest]
    F --> H
    G --> H
    H --> I[CVA6 Verilator và RVFI]
    I --> J[Kiểm lại hash và union exact bin ID]
    J --> B
```

- DATA dùng nhóm lỗ M-extension và các dấu hiệu operand corner từ sampler. DRVFuzz sinh mẫu có giới hạn, operand chính xác chưa được bảo đảm. SEQUENCE tìm các bin tên branch/jump/compressed và chạy Cascade với seed ghi trong manifest, sau đó kiểm Spike completion của ELF đã patch. STATE có đúng một predicate JALR và bị bỏ khỏi AUTO sau khi target đã được ghi nhận trong pending union.
- Đây là bộ lọc xác định theo action, profile, goal và khả dụng, lấy tối đa bốn ví dụ theo thứ tự gốc của từng ứng viên. Chưa có hàm điểm xác suất định lượng. Context mang theo số lỗ theo backend, ví dụ exact ID, predicate, trạng thái pending, feedback và hai kết quả đo gần nhất. LLM chọn action và ghi lý do. Scheduler giữ quyền chọn executable/flags và áp dụng giới hạn.
- Mỗi vòng ghi plan/request/response/metrics, manifest ELF và evidence theo run ID. Cơ chế khóa simulator và xác minh hash giúp tách lần chạy. Kết quả mới chỉ vào pending ledger theo exact ID. Candidate có thể quan sát được dù chưa có oracle kiến trúc. Deviation giữ để rà soát. Không có waiver tự động, đổi mẫu số hay tự merge.
- Chi phí hiện tại gồm inference, rehash Spike/pin, quét memory trước và sau, xác minh lại các run trong ledger và simulator đơn luồng ở cấp lịch chạy. STATE còn có SMT và tái dựng witness. Dùng `--skip-advisory` cho smoke để tránh gọi model lần nữa. Vòng đo đầy đủ vẫn giữ bước advisory mặc định. Giới hạn sẵn gồm timeout, 30.000 DUT cycles và BMC hai bước. Ubuntu x86-64 với khoảng 8 GB RAM cho demo cục bộ là mức chuẩn bị; dành thêm RAM cho Ollama và build Verilator. Release dùng CPU và toolchain Ubuntu. Giải nén vào thư mục không dấu cách để thuận tiện khi gọi công cụ build.

## Cài mới hoặc tái dựng

- Phiên kiểm tra dùng Ubuntu 24.04.3, Python 3.12.3, GCC RISC-V `13.2.0-11ubuntu1+12` và binutils `2.42-1ubuntu1+6`. Khi `objcopy` hoặc GCC sai pin, kiểm `dpkg-query -W gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf` và `sha256sum /usr/bin/riscv64-unknown-elf-{gcc,objcopy}`. DATA kiểm CLI và binary/config/evidence riêng. Spike x86-64 có sẵn trong `riscv-tools/install/bin/spike`.
- Source DRVFuzz và Cargo.lock có sẵn. Có thể dùng `cargo build --release --locked` trong bản sao riêng để phát triển. Binary tái build cần kiểm chứng và phát hành lại profile nếu SHA đổi.
- Dùng CVA6 commit trong `evidence/cva6-git.txt` và revision submodule trong `evidence/cva6-submodules.txt` nếu cần tái dựng. Clone `https://github.com/pulp-platform/cva6.git` vào thư mục mới, checkout commit, chạy `git submodule update --init --recursive`, rồi áp overlay `src/cov`, `tests/round1/ariane_tb_cov.cpp` và `Makefile.coverage.local` từ snapshot. Dùng Verilator **5.052** cùng GCC/Spike. Bản demo có sẵn executable đã pin. Tái dựng byte-identical của simulator chưa được chứng minh trong gói này, vì cấu hình build, thư viện và toolchain cũng phải khớp.
- Trên máy thiếu dependency hệ thống của binary, dùng `ldd` trên simulator/Spike. Kiểm SHA trước khi chuyển sang profile mới. Không thay bridge của repo WSL gốc để thử mở khóa.

Các mốc, benchmark và danh mục loại trừ nằm trong `RUN_HISTORY.md`, `TESTPLAN.md`, `EXCLUSIONS.md`. Xem `evidence/` để đối chiếu trạng thái smoke thực tế.

Từ thư mục FusionDV, chạy lại nhóm regression Python của release bằng lệnh sau.

```bash
cd tools
python3 -m unittest -v test_cva6_compact_v116 test_cva6_orchestrator_regression \
  test_cva6_deviation test_cva6_candidate_state test_cva6_differential_gate
```

