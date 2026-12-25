# FusionDV R4 · Campaign CVA6 WT · 06/11/2026

## R4 · Hole Analysis và Capability Mapping

Phân loại theo điều kiện sampler thực sự quan sát. Một native bin có thể cần nhiều trục cùng lúc.

- **Data** gồm opcode, mã hóa, toán hạng, giá trị biên hoặc địa chỉ. **Sequence** gồm quan hệ trước–sau, setup và sự kiện tích lũy qua nhiều commit.
- **Architectural state** gồm CSR, privilege, dịch địa chỉ, trap và trạng thái interrupt trong core. **Environment** gồm nguồn IRQ, địa chỉ và phản hồi SoC/MMIO, hoặc hook testbench.
- **Oracle** là trạng thái riêng. Raw hit và credit qua replay được lưu riêng. 43 ID đã observed nhưng chưa validated có hàng đợi oracle riêng. Bộ chọn ưu tiên các ID này trong các đường đã qua preflight.

| Mốc WT | Applicable | Observed | Validated | Chưa validated |
|---|---:|---:|---:|---:|
| Stage F | 2.020 | 1.664 | 1.612 | 408 |
| R2, đầu vào của audit TSV R3 | 2.020 | 1.664 | 1.619 | 401 |
| R3 cuối, đầu vào R4 | 2.020 | 1.664 | 1.621 | 399 |

TSV `evidence/r3/audit-final/missing_validated.tsv` ghi checkpoint R2 dù tên thư mục có chữ `final`. Hai credit R3 là `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_min_in_range` và `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_WU_D_x_min_in_range`. R4 dựng lại chúng từ feedback, SHA native evidence và gate của các vòng R3. 399 lỗ gồm 356 unobserved và 43 observed-but-unvalidated. E0, C70 và chính sách scope WT giữ nguyên.

~~~bash
bash run.sh audit-capabilities --preflight --output holes.json
bash run.sh explain-hole cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range
bash run.sh campaign --post-r3 --provider deterministic --rounds 2 --plateau 0 --timeout 90 --out runs/r4
bash run.sh campaign --post-r3 --provider deterministic --rounds 2 --plateau 0 --timeout 90 --out runs/r4 --resume
~~~

`evidence/r4/hole_inventory.json` giữ metadata và SHA native key, SHA sampler, coverpoint hoặc cross, giá trị SV giải được, các callsite và khối sampler, oracle, chứng cứ lịch sử và route. Có 48 native label mà parser giới hạn chưa giải đủ các thành phần. Chúng vẫn có metadata, định nghĩa point và nguồn sample, nhưng cần xem SV và native export để chốt điều kiện từng phần. Nhãn đa trục tổng cộng có 337 data, 40 sequence, 190 architectural state và 199 environment. Các số chồng lấp.

| Trạng thái tĩnh | Số ID | Diễn giải |
|---|---:|---|
| EXPERIMENTAL | 17 | Có profile thăm dò qua preflight tại môi trường kiểm thử |
| NEEDS_HARNESS | 97 | Thiếu kích thích, setup lỗi hoặc hook quan sát theo audit đã đối chiếu |
| UNREACHABLE_PROVEN | 68 | Bị giới hạn bởi sampler/WT hiện tại, vẫn nằm trong mẫu số |
| BLOCKED_KNOWN_BUG | 3 | Hai ID ZEXT.H và một ID PMP TOR/LR |
| NEEDS_GENERATOR | 1 | C.EBREAK cần hợp đồng sinh và replay đúng scenario |
| UNKNOWN | 213 | Chưa đủ bằng chứng để cam kết route hoặc khả năng kích được |

15 cross FCVT có opcode được hỗ trợ độc lập trong whitelist RV64 của DRVFuzz và pool/encoder Cascade. DRVFuzz đi qua profile FP ghim, SDModel, `capture_fflags` và gate WT/Spike. Cascade có thêm hai opcode chuyển S↔D. Cả hai profile thăm dò có thể sinh chương trình hợp lệ, và chưa có điều khiển toán hạng theo từng native bin. BMC chỉ xét property exact đã đăng ký, auto-eligible và qua preflight. Property FP proxy được dùng ở R3 đã có credit, còn property PMP TOR/LR có DEV_060/DEV_071 nên chỉ dùng chẩn đoán. Không có ứng viên BMC tự động trong 399 lỗ cuối R3.

Ví dụ, `FCVT_S_WU_x_max_in_range` ở `f_ext_cov.sv:129` cần `I_FCVT_S_WU` và bit 2 của `bnd_mask`, ứng với 32 bit thấp của nguồn bằng `0xFFFFFFFF`. Cùng opcode với lớp out-of-range cần bit 3, nhưng nhánh int-to-FP chỉ gán bit 0–2. Với `cg_interrupt.cp_external_irq_scenario.nondelegated_MEIP_take_M_code11`, sampler kiểm mã IRQ 11 và trap target M. Trạng thái pending, enable và nguồn IRQ phải được phối hợp. Route hiện để UNKNOWN. Hai cross `C_NOP × min/max_legal` có `ignore_bins` trong SV nhưng vẫn xuất hiện trong native table, nên cần đối chiếu instrumentation trước khi giao cho generator.

Con số 382 là số ID không có route theo heuristic cũ tại R2, với 19/401 có route. Hai ID được validate cuối R3 nằm trong 19 ID đó. Trong 382 ID còn lại, 168 đã có giới hạn sampler/WT, harness hoặc lỗi đã biết, 1 cần generator và 213 còn UNKNOWN. Heuristic cũ đã gộp những trường hợp khác bản chất vào cùng một kết quả. Ba mục audit cũ ghi `POSSIBLE_CLASSIFIER_GAP` vẫn cần bằng chứng trước khi bật route. Các bin ngoài trọng tâm profile hiện tại vẫn được tính trong mẫu số.

`--post-r3` đưa danh sách top-K exact ID, evidence ID, oracle, chi phí tương đối, số lần thử, gain và nhóm lý do chặn vào context. Agent Claude hoặc Qwen chọn trong tập action đã qua preflight theo JSON schema chung. Backend chọn witness exact khi có binding BMC. Không luân phiên bắt buộc ở chế độ R4. Khi không có oracle đã nối cho một raw hit, hàng đợi riêng ghi nhận công việc còn lại thay vì cấp credit. Các vòng nghiệm thu R4 dùng deterministic selector để kiểm wiring và replay độc lập với dịch vụ LLM.

Gói ZIP phải giải nén trên Linux vì evidence có tên tệp phân biệt hoa/thường. Kiểm SHA trước khi giải nén.

~~~bash
sha256sum -c FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip.sha256
unzip -q FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip -d ~/fusiondv-wt-r4
cd ~/fusiondv-wt-r4
bash setup.sh
~~~

Các phần dưới ghi lại giao thức và baseline R3.

## Chuẩn bị Ubuntu WSL

Dùng Ubuntu 24.04 x86-64 trên WSL2. Gói có mã FusionDV, DRVFuzz và Cascade, simulator WT, Spike, snapshot mã nguồn CVA6 và submodule, cùng dữ liệu coverage và log chạy. Giải nén vào filesystem Linux và chọn đường dẫn ASCII không dấu cách để Yosys đọc harness STATE.

~~~bash
sudo apt update
sudo apt install -y python3 unzip coreutils util-linux procps git \
  gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf
cd /mnt/c/path/to/downloads
sha256sum -c FusionDV_Mentor_20261106_Agent_BMC_WT.zip.sha256
mkdir ~/fusiondv-agent-wt
unzip -q FusionDV_Mentor_20261106_Agent_BMC_WT.zip -d ~/fusiondv-agent-wt
cd ~/fusiondv-agent-wt
bash setup.sh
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
bash run.sh campaign --provider windows-ollama --rounds 2 --top-k 8 \
  --timeout 90 --llm-timeout 70 --agent-retries 0 --agent-fallback ranked --out runs/wt
~~~

Thêm `--resume` vào nguyên lệnh campaign để phục hồi cùng output. Campaign khóa thư mục, kiểm SHA các artifact vòng đã commit, dựng lại union coverage từ native bins và lưu riêng vòng bị ngắt trước khi chạy tiếp. `--plateau` dừng sau số vòng liên tiếp không có delta. `--seconds` kiểm ngân sách trước khi mở vòng kế tiếp. Generator, DUT, Spike và Agent có timeout riêng. Exit 0 xác nhận các lượt đã chạy có kết quả đo DUT. Credit validated xem riêng trong trường `gate`.

STATE hiện có ba property. Hai property JALR theo bit 0 của đích trước khi clear thuộc nhóm nhánh gián tiếp. BEQ taken thuộc nhóm nhánh có điều kiện. Solver cover chạy trên proxy `branch_unit` RTL với shim hẹp. Credit cần witness đúng predicate, ELF được kiểm, RVFI khớp toán hạng và đích, kèm link với JALR, gate Spike và exact native HIT. Những lỗ chưa đăng ký có trong `backend_status.json` với trạng thái unsupported cho BMC. DRVFuzz và Cascade có thể tiếp tục với lỗ thuộc nhóm tương ứng.

## Benchmark C70

Chuẩn bị corpus conventional độc lập và freeze trước khi chạy. Manifest là mảng JSON, mỗi phần tử có `elf` (đường dẫn tương đối với manifest) và `sha256`. Xem `TESTPLAN.md` cho giao thức và yêu cầu ELF.

~~~bash
bash run.sh benchmark --provider windows-ollama --rounds 2 --max-cycles 200000 \
  --conventional /path/to/frozen_c70_manifest.json --out runs/c70
~~~

Hai arm bắt đầu tại blind C70 với 1.554 observed và 1.189 validated / 2.213 applicable. Scope này riêng với WT ngày 05/11. Chưa đo so sánh với corpus conventional độc lập.

Xem `BAO_CAO_BAN_GIAO_VI.md` và `evidence/agent-unit-tests.log`. Báo cáo HTML WT mở offline. Sổ lỗi và log lịch sử nằm trong `evidence/`.

## R3 · tiếp nối checkpoint WT sau R2

```bash
bash verify_r3.sh
bash run.sh campaign --post-r2 --provider windows-ollama --model qwen3:4b-instruct \
  --rounds 8 --plateau 0 --seconds 500 --timeout 70 --llm-timeout 70 \
  --agent-retries 0 --agent-fallback ranked --out runs/wt_r3_repeat
bash run.sh smoke --goal STATE --provider deterministic --timeout 70 \
  --state-target cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_min_in_range \
  --out runs/wt_fp_cast_repeat
bash run.sh smoke --goal DATA --provider deterministic --timeout 70 --out runs/wt_data_repeat
```

`--post-r2` kiểm SHA của delta 7 ID rồi khởi tạo 1.664 observed/1.619 validated trên cùng 2.020 bin. Nếu bỏ cờ, WT khởi tạo ở stage F. C70 dùng checkpoint riêng. `--resume` dùng đúng các tham số ban đầu và kiểm lại evidence từng vòng.

WT DATA dùng profile ghim `rv64_fusiondv_wt_fp.toml` và binary `DRVFuzz-wt-fp`. Mã Rust và Cargo.lock có trong gói. Để build từ source dùng `CARGO_BUILD_JOBS=1 cargo build --locked --release --bin DRVFuzz` trong thư mục DRVFuzz. Các source crate lân cận đi kèm. Build trên máy này dùng dependency đã compile bằng cùng phiên bản Rust. Bản build từ đầu có thể cần thêm RAM hoặc thời gian. Gói giữ hash của binary đã chạy thực tế.

Cho phép `--goal STATE --state-target cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow` để tái hiện riêng PMP TOR/LR. Lượt này dự kiến phát hiện DEV_060/DEV_071 ở WT hiện tại và không được cấp credit. Các lượt held-out chỉ kiểm chính sách điều phối và replay cô lập. Xem `BAO_CAO_BAN_GIAO_VI.md` và `evidence/r3/` để biết kết quả đo và lý do chọn backend.
