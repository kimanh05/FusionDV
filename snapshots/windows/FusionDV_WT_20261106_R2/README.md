# FusionDV · Campaign CVA6 WT · 06/11/2026

## Chuẩn bị Ubuntu WSL

Dùng Ubuntu 24.04 x86-64 trên WSL2. Gói có mã FusionDV, DRVFuzz và Cascade, simulator WT, Spike, snapshot mã nguồn CVA6 và submodule, cùng dữ liệu coverage và log chạy. Giải nén vào filesystem Linux và chọn đường dẫn ASCII không dấu cách để Yosys đọc harness STATE.

~~~bash
sudo apt update
sudo apt install -y python3 unzip coreutils util-linux procps git \
  gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf
cd /mnt/c/path/to/downloads
sha256sum -c FusionDV_Mentor_20261106_Agent_BMC_WT_R2.zip.sha256
mkdir ~/fusiondv-agent-wt
unzip -q FusionDV_Mentor_20261106_Agent_BMC_WT_R2.zip -d ~/fusiondv-agent-wt
cd ~/fusiondv-agent-wt
bash setup.sh
mkdir -p runs
~~~

STATE cần [OSS CAD Suite bản 2026-10-13](https://github.com/YosysHQ/oss-cad-suite-build/releases/tag/2026-10-13). Giải nén bộ chính thức vào `riscv-tools/oss-cad-suite` rồi chạy lại `bash setup.sh`. Preflight so SHA của Yosys, slang, smtbmc, Z3, GCC/binutils, RTL và sampler. DATA/Cascade có preflight riêng. WT simulator và Spike dựng sẵn được kiểm SHA tại mỗi replay.

Nguồn CVA6 ở `source/cva6-pulp-v1.0.0-source.tar.gz`, commit `9338c2ca7cf1a47aef54322f89ce867825c3c8d5`, kèm revision các submodule. Overlay coverage, harness WT và pins nằm trong `riscv-tools/cva6-pulp-v1.0.0/`. Xem `LEGACY_README.md` cho quy trình build, `work-ver-wt/pins.json` cho binary, harness và archive đầu vào. Runtime đã kiểm từ binary pin. Tái dựng byte-identical từ source chưa được kiểm chứng.

## Chọn Agent

Claude đi qua [Anthropic Messages API](https://platform.claude.com/docs/en/api/messages/create). Nhập API key qua môi trường và chọn model hỗ trợ structured outputs. Claude Code đăng nhập theo cơ chế riêng, và tài khoản thuê bao Claude khác với API key cần cho lệnh sau.

~~~bash
read -rp 'Claude model ID: ' FUSIONDV_MODEL; export FUSIONDV_MODEL
read -rsp 'Anthropic API key: ' ANTHROPIC_API_KEY; export ANTHROPIC_API_KEY; echo
bash run.sh campaign --provider claude --rounds 2 --out runs/claude
unset ANTHROPIC_API_KEY
~~~

Với Ollama, tải `qwen3:4b-instruct` hoặc chỉ định model khác. Dùng `--provider windows-ollama` nếu Ollama chạy trên Windows và WSL interop đã bật.

~~~bash
bash run.sh campaign --provider ollama --model qwen3:4b-instruct \
  --ollama-url http://127.0.0.1:11434/api/chat --rounds 2 --out runs/qwen
~~~

`--agent-retries 0..2` giới hạn số lần thử lại. `--agent-fallback stop` dừng khi hết lần thử. `--agent-fallback ranked` ghi rõ fallback và chọn ứng viên đứng đầu đã qua preflight. `--provider deterministic` chọn theo xếp hạng để kiểm wiring độc lập với dịch vụ LLM. Mỗi lượt lưu context top-K, lý do và nguồn quyết định. Log ghi model yêu cầu, model trả về, phiên bản adapter, thời gian và token khi provider cung cấp.

## Smoke, campaign và phục hồi

~~~bash
bash run.sh smoke --provider deterministic --goal SEQUENCE --out runs/smoke
bash run.sh smoke --provider deterministic --goal STATE --timeout 100 \
  --state-target cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_0 --out runs/bmc-even
bash run.sh smoke --provider deterministic --goal STATE --timeout 100 \
  --state-target cg_rv64i_ctrl.cross_branch_opcode_taken.BEQ_x_taken --out runs/bmc-beq
bash run.sh smoke --provider deterministic --goal DATA --timeout 90 --out runs/data
bash run.sh smoke --provider deterministic --goal STATE --timeout 90 \
  --state-target cg_pmp.cp_pmp_permission_scenario.R_allow_load --out runs/pmp-read
bash run.sh smoke --provider deterministic --goal STATE --timeout 90 \
  --state-target cg_pmp.cp_pmp_permission_scenario.W_allow_store --out runs/pmp-write
bash run.sh campaign --provider windows-ollama --rounds 10 --plateau 8 --seconds 900 \
  --timeout 90 --llm-timeout 70 --agent-retries 0 --agent-fallback ranked --out runs/wt
~~~

Thêm `--resume` vào nguyên lệnh campaign để phục hồi cùng output. Campaign khóa thư mục, kiểm SHA mã điều phối và artifact của vòng đã lưu, dựng lại union coverage từ native bins và lưu riêng vòng bị ngắt trước khi chạy tiếp. `--plateau` dừng sau số vòng đo DUT liên tiếp không có delta observed hoặc validated. `--seconds` kiểm ngân sách trước khi mở vòng kế tiếp. Generator, DUT, Spike và Agent có timeout riêng. Exit 0 xác nhận các lượt đã chạy có kết quả đo DUT. Credit validated xem riêng trong trường `gate`.

Trong AUTO, nếu hai lượt gần nhất của một backend đều có delta 0 và còn backend khác khả dụng
chưa rơi vào tình trạng đó, bộ điều phối tạm gác backend ấy và ghi lý do vào `escalation.json`.
Agent chọn trong các ứng viên còn lại. Khi mọi backend khả dụng đều thiếu tiến triển, danh sách
được mở lại và giới hạn campaign quyết định thời điểm dừng. Dùng `smoke --goal` để kiểm tra
từng backend độc lập với quyết định AUTO. Mỗi lượt ghi `feedback.json`, `selector_context.json`
và số token/thời gian khi adapter cung cấp. Dòng `WITHHELD` chỉ có thể góp vào observed.

## Mục tiêu BMC

| Mục tiêu | RTL và phạm vi | Bằng chứng |
| --- | --- | --- |
| `cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_{0,1}` | Proxy `branch_unit`, bit 0 trước khi clear | Baseline lịch sử và `evidence/r2/jalr-r2/` |
| `cg_rv64i_ctrl.cross_branch_opcode_taken.BEQ_x_taken` | Proxy `branch_unit`, mô hình comparator bằng | `evidence/r2/beq-r2/` |
| `cg_pmp.cp_pmp_permission_scenario.R_allow_load` | RTL `pmp` + `pmp_entry`, PMP 8 entry, NAPOT 8 byte khóa trong M-mode | `evidence/r2/pmp-R_allow_load-r2/` |
| `cg_pmp.cp_pmp_permission_scenario.W_allow_store` | Cùng mô-đun PMP, kiểm quyền ghi và đọc lại giá trị | `evidence/r2/pmp-W_allow_store-r2/` |

Property PMP cover trong 2 bước SMT. Cùng một địa chỉ phải được phép với config mục tiêu
và bị chặn với config khóa bỏ quyền R/W/X. Trình kiểm độc lập đọc VCD, xác minh tín hiệu
đầu vào/ra, tái dựng mô hình SMT và ELF, rồi kiểm lệnh CSR, toán hạng và giá trị load trên RVFI.
CVA6 và Spike phải qua gate, và sampler WT phải hit chính xác bin của property.
Hai bin PMP đã validated trong checkpoint nên replay có delta 0.
Proof scope là mô-đun RTL với shim kiểu dữ liệu và domain đã khai báo.
Full-core BMC, trap/TOR, WFI, interrupt và MMU còn ngoài registry. Mục tiêu không đăng ký
hoặc không qua preflight được ghi trong `backend_status.json`. Các lỗi đã biết giữ nguyên
trong `evidence/WT_BUG_LEDGER_VI.md`.

## Benchmark C70

Chuẩn bị corpus conventional độc lập và freeze trước khi chạy. Manifest là mảng JSON, mỗi phần tử có `elf` (đường dẫn tương đối với manifest) và `sha256`. Xem `TESTPLAN.md` cho giao thức và yêu cầu ELF.

~~~bash
bash run.sh benchmark --provider windows-ollama --rounds 2 --max-cycles 200000 \
  --conventional /path/to/frozen_c70_manifest.json --out runs/c70
~~~

Hai arm bắt đầu tại blind C70 với 1.554 observed và 1.189 validated / 2.213 applicable. Scope này riêng với WT ngày 05/11. Chưa đo so sánh với corpus conventional độc lập.

Xem `BAO_CAO_BAN_GIAO_VI.md` và `evidence/agent-unit-tests.log`. Báo cáo HTML WT mở offline. Sổ lỗi và log lịch sử nằm trong `evidence/`.

## Kiểm lại đối chứng và log R2

~~~bash
root=$PWD
cd fusiondv-cva6-integration-v110/tools
FUSIONDV_PMP_EVIDENCE="$root/evidence/r2" python3 -m unittest -v \
  test_cva6_agent test_cva6_campaign_wt test_cva6_compact_v116 \
  test_cva6_orchestrator_regression test_cva6_deviation test_cva6_candidate_state \
  test_cva6_differential_gate test_cva6_wt_r2
~~~

`evidence/r2/` lưu từng vòng, gồm exact native bins, gate, thời gian, lý do chọn,
token khi có, log solver và trace. Các lệnh tái chạy tạo bằng chứng mới. Một số đường dẫn
tuyệt đối trong log chỉ nhận diện vị trí chạy ban đầu.
