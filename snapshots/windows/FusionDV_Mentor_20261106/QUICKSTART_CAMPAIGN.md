# FusionDV · Campaign CVA6 WT · 06/11/2026

## Ubuntu WSL

Dùng Ubuntu 24.04 x86-64 trên WSL2 và Python 3.12. Giải nén vào filesystem Linux. Gói chứa source, profile backend, DRVFuzz, Cascade, simulator CVA6 WT và Spike.

~~~bash
sudo apt update
sudo apt install -y python3 unzip coreutils util-linux procps \
  gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf
cd /mnt/c/path/to/downloads
sha256sum -c FusionDV_Mentor_20261106_Campaign_WT.zip.sha256
mkdir -p ~/fusiondv-campaign-wt
unzip -q FusionDV_Mentor_20261106_Campaign_WT.zip -d ~/fusiondv-campaign-wt
cd ~/fusiondv-campaign-wt
sha256sum -c SHA256SUMS --quiet
cd fusiondv-cva6-integration-v110
python3 tools/cva6_campaign_wt.py --help
python3 tools/cva6_campaign_wt.py campaign --help
~~~

Runtime WT nằm dưới `riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/`. Biến `FUSIONDV_TOOLS_ROOT` có thể trỏ tới bản sao đầy đủ của `riscv-tools`. Runtime WT và dependency đã pin phải khớp SHA. Xem `LEGACY_README.md` cho GCC/binutils, build CVA6, overlay, thư viện và OSS CAD Suite. `work-ver-wt/pins.json` ghi nguồn build harness WT. Tái dựng byte-identical chưa được kiểm chứng.

## Provider

Cài và khởi động Ollama tại localhost cổng 11434, rồi chạy `ollama pull qwen3:4b-instruct`. Nếu Ollama chạy trên Windows, đặt `FUSIONDV_PROVIDER=windows-ollama` và bật WSL interop.

~~~bash
export FUSIONDV_PROVIDER=ollama
export FUSIONDV_MODEL=qwen3:4b-instruct
~~~

Để dùng Claude, nhập model ID hỗ trợ structured outputs và key được cấp. Adapter Claude kế thừa chưa được gọi live trong đợt kiểm thử này.

~~~bash
export FUSIONDV_PROVIDER=claude
read -rp 'Claude model ID: ' FUSIONDV_MODEL; export FUSIONDV_MODEL
read -rsp 'Anthropic API key: ' ANTHROPIC_API_KEY; export ANTHROPIC_API_KEY; echo
# Chạy smoke hoặc campaign, sau đó unset ANTHROPIC_API_KEY.
~~~

## Smoke và campaign

~~~bash
python3 tools/cva6_campaign_wt.py smoke --out runs/smoke-wt
python3 tools/cva6_campaign_wt.py campaign --rounds 2 --top-k 8 \
  --timeout 90 --llm-timeout 100 --out runs/wt-two-rounds
~~~

Dùng tên output mới mỗi lần chạy. `smoke --goal DATA` kiểm riêng DRVFuzz. `smoke --goal STATE` thử wiring JALR với bộ formal đã pin. AUTO loại STATE khi target đã validated hoặc formal/bridge lệch pin.

Mỗi vòng lưu preflight, context, quyết định và lý do, manifest ELF, trace RVFI, log Spike, native coverage, `native_bins.json` và `feedback.json`. `summary.json` ghi baseline, delta, cumulative, thời gian, cycles và lý do dừng. `--plateau` dừng sau số vòng liên tiếp không có delta. `--seconds` chặn vòng mới sau mốc thời gian. Một vòng đang chạy vẫn có thể hoàn tất sau mốc đó. `--timeout` và `--llm-timeout` giới hạn từng bước. Exit 0 xác nhận các lượt đã chạy có kết quả đo DUT. Kiểm riêng cột `gate` để biết credit validated.

Rank ưu tiên lỗ chưa observed và giảm ưu tiên backend đã thử nhiều lần. Qwen/Claude chọn action hợp lệ. Scheduler chọn lệnh và profile. DATA và Cascade sinh ELF theo profile, khả năng chạm bin phụ thuộc chương trình sinh ra. STATE hỗ trợ một predicate JALR. Cascade lưu seed. DRVFuzz lưu ELF vì profile hiện hành không nhận seed.

Observed cần DUT hoàn tất với đúng 2.219 record native và đúng metadata. Validated cần thêm Spike hoàn tất, PC/opcode/privilege/GPR/FPR trùng theo thứ tự qua lần ghi `tohost` đầu tiên với giá trị 1, và log không báo trap hoặc deviation. STATE còn cần RVFI input, target, link và native HIT đúng JALR. Gate giới hạn ở các trường kể trên. Coverage khi gate withheld giữ ở observed nếu DUT hoàn tất. Delta là union exact ID trong scope đã chốt.

## Benchmark C70

Hai arm dùng cùng seed simulator `20261028`, simulator WT, gate và checkpoint blind C70 **1.554 observed, 1.189 validated / 2.213 applicable**. C70 bỏ 6 native ignore. WT tháng 11 dùng scope 2.020 riêng.

Chuẩn bị ELF conventional từ riscv-dv hoặc quy trình directed của mentor từ blind C70. Freeze thứ tự và hash trước khi chạy. Manifest là mảng JSON có `elf` (đường dẫn tương đối với manifest) và `sha256` (từ `sha256sum`). ELF RV64 cần entry `0x80000000` và symbol `tohost` ở `0x80001000` hoặc `0x80004000`. `--conventional-first` đổi thứ tự arm.

~~~bash
python3 tools/cva6_campaign_wt.py benchmark --rounds 2 --max-cycles 200000 \
  --seconds 3600 --conventional /path/to/frozen_c70_manifest.json --out runs/c70-pilot
~~~

Chế độ này đo hai arm trên cùng checkpoint và gate. Chưa có phép so sánh với corpus conventional độc lập. Protocol lịch sử còn yêu cầu chi phí tạo corpus, hard wall/token budget và các trial theo seed đã đăng ký. Xem `TESTPLAN.md` và `evidence/benchmark_protocol.json`. Giữ tài liệu hậu C70 ngoài quy trình tạo corpus.

## Kiểm thử và bằng chứng

~~~bash
cd tools
python3 -m unittest -v test_cva6_campaign_wt test_cva6_compact_v116 \
  test_cva6_orchestrator_regression test_cva6_deviation \
  test_cva6_candidate_state test_cva6_differential_gate
~~~

Xem `CAMPAIGN_RELEASE.md` và `evidence/live-wt-verified/summary.json`. HTML mở offline và báo snapshot WT ngày 05/11/2026. HPDcache chỉ có smoke riêng. Các ELF và log trong `evidence/` là bằng chứng lịch sử. Lệnh campaign luôn gọi generator để sinh ELF mới.

