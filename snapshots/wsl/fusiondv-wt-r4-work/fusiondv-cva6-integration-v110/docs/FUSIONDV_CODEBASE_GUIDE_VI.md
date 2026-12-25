# Hướng dẫn codebase FusionDV — đọc từ repo WSL thực tế

Repo: `/home/kiman/fusiondv-cva6-integration-v110`. Tài liệu phục vụ thực tập sinh, tạo sau khi đọc mã Python, import, hàm, cấu hình và các đường dẫn thực tế ngày 26/10/2026 (giờ Việt Nam).

## Hiểu hệ thống trước khi đọc file

FusionDV là lớp **điều phối các công cụ độc lập**. Qwen chọn hành động trong allowlist; generator tạo chương trình; CVA6 mới là DUT thực thi chương trình; coverage bridge đọc bin. Qwen không tự tạo bằng chứng HIT. Repository này chứa cả prototype ISS cũ và pipeline RTL mới, nên số phiên bản không đồng nghĩa toàn bộ file cũ đã bỏ.

Nếu mới thực tập, nhớ sáu từ: **ELF** là chương trình máy để CPU chạy; **DUT** là thiết kế CVA6 đang kiểm tra; **ISS/Spike** là mô hình thực thi lệnh tham chiếu; **bin** là một điều kiện cần quan sát trong coverage; **universe** là danh sách cố định tất cả bin; **pin/hash** giúp phát hiện input/tool/source đã đổi. 2275 bin không phải 2275 testcase. Một testcase có thể chạm nhiều bin, nhiều testcase có thể lặp cùng bin nên phải union theo exact ID, không cộng số HIT của các run.

Một vòng dễ hình dung: planner thấy một nhóm bin còn thiếu → chọn DATA hoặc SEQUENCE được phép → tool upstream sinh một ELF mới → worker khóa DUT và chạy ELF → đọc native `.dat` vừa tạo → trừ baseline và union của arm để biết bin **mới thật trong phép đo** → đưa kết quả cho vòng tiếp. Chọn strategy không có nghĩa điều khiển được chính xác operand hay bảo đảm trúng target.

```mermaid
flowchart LR
  B[Baseline native .dat + report JSON] --> P[Planner / Qwen]
  P --> G[Generator registry]
  G --> D[DRVFuzz DATA]
  G --> C[Cascade SEQUENCE]
  G --> S[Bounded JALR STATE proxy]
  D --> E[ELF + manifest]
  C --> E
  S --> E
  E --> W[DUT worker + resource lock]
  W --> V[CVA6 Verilator]
  V --> F[Native .dat + log + RVFI]
  F --> R[Reverified feedback / exact-bin union]
  R --> P
```

Luồng thường dùng hiện tại: `cva6_campaign_v117.py` → `cva6_orchestrator_v116.py` → `cva6_generators_v116.py` → `cva6_dut_adapter_v116.py` → `cva6_feedback_plan_v115.py` → `cva6_pending_coverage_v116.py`. Campaign này phục vụ phát triển có memory chung. Benchmark công bằng dùng runner v121 riêng, không lấy pending union/memory từ luồng này.

## Thư mục nào thuộc ai?

|Nơi|Vai trò / dữ liệu|
|---|---|
|`src/`|Prototype agent/router, adapter backend và coverage model; không chứa toàn bộ CVA6 hay generator upstream.|
|`tools/`|CLI/pipeline CVA6 hiện hành, utility và regression; nhiều thế hệ tồn tại cùng lúc.|
|`configs/`|Profile/pin công cụ và goal mẫu; thay hash không đồng nghĩa đã kiểm chứng tương thích.|
|`tests/`|Unit tests/prototype và vài integration checks; có script gọi model thật, không chạy bừa tất cả như unit thuần.|
|`experiments/`|Bằng chứng chạy: plan, log, ELF, native coverage, report; không phải source upstream.|
|`backups/`|Snapshot trước thay đổi; không import hay cộng coverage từ đây.|
|`__pycache__/`, `.bak*`, `.pre_history_fix`|Bytecode/bản sao lịch sử; không phải bản chạy chuẩn.|
|`/home/kiman/riscv-tools/cva6-pulp-v1.0.0`|DUT RTL, sampler coverage, bridge và binary `work-ver-cov/Variane_testharness`.|
|`/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz`|Generator DATA Rust độc lập, binary/config được pin.|
|`/home/kiman/riscv-tools/cascade-meta`|Generator SEQUENCE Cascade độc lập; venv/spike được pin trong profile v117.|
|`/home/kiman/riscv-tools/riscv-dv`|RISCV-DV PyFlow dùng trong prototype và dấu vết Round1G; không phải Cascade.|

STATE v120 dùng Yosys/SMTBMC/Z3 trên proxy branch-unit hẹp. Adapter native BMCFuzz v110 là luồng khác; không suy ra BMCFuzz đã hỗ trợ CVA6 full-core. BMC tốn tài nguyên nên chỉ cân nhắc khi stagnation và còn target hỗ trợ chưa HIT trong chính arm đó.

## Cách đọc đầu vào / đầu ra

Baseline chuẩn: CVA6 `logs/round1g/coverage_round1g_merged.dat`, **506/2275**, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`; normalized report `logs/round1g/bridge/round1g_coverage.json`. Native file và exact 2275 bin IDs phải khớp. Dấu vết PyFlow không đủ chứng minh merged baseline chỉ do riscv-dv tạo.

Plan JSON chọn action/profile và pin nguồn; manifest generator ghi hash `program.S`, `program.elf`, `testcase.json`; worker nhận ELF/manifest và xuất `dut.log`, `coverage_isolated.dat`, trace và `result.json`; feedback đọc lại bằng chứng rồi trả danh sách bin mới. `program.S` từ Cascade là disassembly, không phải source assembly ban đầu.

`DUT_COMPLETED` = thấy completion marker hợp lệ, không phải chứng minh ISA equivalence. `HIT_CANDIDATE` = quan sát native bin, chưa được independent architectural/sampling review. **690/2275 là union phát triển chưa merge qua nhiều run; không phải benchmark so sánh công bằng.** Không tự nâng thành HIT_VERIFIED hay sửa baseline.

## Cây source và tài liệu thực tế

Không liệt kê mọi ELF/log trong experiments và mọi bản backup để tránh chìm phần code. Danh sách source phía dưới lấy trực tiếp từ filesystem.


```text
fusiondv-cva6-integration-v110/
  configs/
    coverage_goals.json
    cva6_runner_profiles_v114.json
    cva6_sequence_cascade_v117.json
    cva6_sequence_pyflow_v116.json
    cva6_state_bmc_v118.json
    cva6_state_proxy_v120.json
  src/
    agent/fusiondv_agent_v07.py
    backends/data/fusiondv_directed_worker_v06.py
    backends/data/fusiondv_drvfuzz_adapter.py
    backends/sequence/fusiondv_riscvdv_pyflow.py
    backends/sequence/fusiondv_sequence_v091.py
    backends/state/bmcfuzz_adapter_v110.py
    backends/state/cva6_jalr_proxy_v120.sv.in
    backends/state/cva6_serdiv_v118.sv
    core/fusiondv_agent_v100.py
    core/fusiondv_agent_v110.py
    core/fusiondv_run_v093.py
    coverage/__init__.py
    coverage/closure_campaign.py
    coverage/coverage_adapter.py
    oracles/fusiondv_iss_goals.json
    oracles/fusiondv_trace_checker.py
  tools/
    README_cva6_feedback_v115.md
    README_cva6_orchestrator_v116.md
    README_cva6_state_v118.md
    README_cva6_v114.md
    README_cva6_v115.md
    README_fusiondv_experience_v1.md
    analyze_fusion_benchmark_v123.py
    audit_fusion_baseline_v123.py
    audit_fusion_environment_v123.py
    benchmark_iss_v100.py
    benchmark_router_v100.py
    benchmark_router_v110.py
    bmcfuzz_cli_v110.py
    cascade_cva6_handoff_v1.py
    closure_cli.py
    coverage_cli.py
    cva6_benchmark_replay_v121.py
    cva6_benchmark_resume_v123.py
    cva6_benchmark_v121.py
    cva6_benchmark_v122.py
    cva6_benchmark_worker_v121.py
    cva6_benchmark_worker_v122.py
    cva6_campaign_v117.py
    cva6_cascade_backend_v117.py
    cva6_coverage_plan_v111.py
    cva6_coverage_plan_v112.py
    cva6_coverage_plan_v113.py
    cva6_coverage_plan_v114.py
    cva6_deviation.py
    cva6_differential_gate.py
    cva6_dry_run_backends_v116.py
    cva6_dut_adapter_v116.py
    cva6_dut_worker_v115.py
    cva6_execution_runner_v114.py
    cva6_feedback_plan_v115.py
    cva6_generators_v116.py
    cva6_orchestrator_v116.py
    cva6_pending_coverage_v116.py
    cva6_qwen_compact_v116.py
    cva6_sequence_preflight_v116.py
    cva6_state_audit_v120.py
    cva6_state_bmc_v118.py
    cva6_state_jalr_v119.py
    cva6_state_proxy_v120.py
    cva6_state_replay_v118.py
    cva6_state_verify_v119.py
    fusiondv_experience_memory_v1.py
    queue_fusion_e5_v122.py
    sequence_pipeline_v093.py
    test_cva6_benchmark_e5_v122.py
    test_cva6_benchmark_v121.py
    test_cva6_campaign_regression.py
    test_cva6_candidate_state.py
    test_cva6_compact_v116.py
    test_cva6_deviation.py
    test_cva6_differential_gate.py
    test_cva6_dut_worker_v115.py
    test_cva6_feedback_plan_v115.py
    test_cva6_orchestrator_regression.py
    test_cva6_orchestrator_v116.py
    test_cva6_sequence_v116.py
    test_cva6_state_v118.py
    test_cva6_state_v119.py
    test_cva6_state_v120.py
    test_cva6_v114.py
    test_experience_memory.py
    verify_three_backends_v110.py
  tests/
    mock_tools.py
    test_cascade_v117.py
    test_closure_campaign.py
    test_coverage_adapter.py
    test_model.py
    test_tool_calling.py
    test_trace_checker.py
    test_v093.py
    test_v100.py
    test_v110.py
    test_worker.py
  docs/
    BENCHMARK_PROTOCOL_VI.md
    FUSIONDV_CODEBASE_GUIDE_VI.md
```

## File Python: chức năng, phụ thuộc, giao diện

Các hàm liệt kê dưới đây là định nghĩa cấp module thực tế. Import cho biết phụ thuộc; phần đầu vào/đầu ra chung ở trên áp dụng theo tầng. Test đọc fixture/mock hoặc bằng chứng được chỉ định và xuất pass/fail, không tự là kết quả benchmark.

### `fusiondv.py`

Cổng lệnh của prototype ISS: phân phối subcommand bằng runpy; doctor chỉ kiểm tra file. Có các đích trỏ tới file không hiện diện, nên không dùng launcher này thay cho pipeline CVA6 mới.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `doctor`, `route`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import importlib.util`; `from pathlib import Path`; `import runpy`; `import sys`.

### `src/agent/fusiondv_agent_v07.py`

Agent ISS thế hệ đầu: đọc lịch sử, chọn tham số DATA bằng Qwen hoặc luật, gọi adapter WSL và gộp goal ISS.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `FusionError`, `utc_now`, `append_history`, `latest_baseline`, `offered_tools`, `validate_plan`, `rule_plan`, `llm_plan`, `to_wsl_path`, `call_wsl`, `run_drvfuzz`, `run_legacy_directed`, `merge_iss_hits`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `from datetime import datetime, timezone`; `import json`; `from pathlib import Path`; `import secrets`; `import subprocess`; `import sys`; `import time`; `from typing import Any`; `import requests`.

### `src/backends/data/fusiondv_directed_worker_v06.py`

Generator directed Python cũ, dựng assembly từ request rồi GCC/Spike/checker. Là baseline thử nghiệm riêng, không phải DRVFuzz.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `validate_request`, `asm_text`, `run_checked`, `load_checker`, `process`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `from datetime import datetime, timezone`; `import importlib.util`; `import json`; `from pathlib import Path`; `import re`; `import shutil`; `import subprocess`; `import sys`; `import uuid`.

### `src/backends/data/fusiondv_drvfuzz_adapter.py`

Adapter DATA ISS: gọi DRVFuzz gốc và SDModel, xử lý tương thích ISA/binutils, GCC/Spike rồi kiểm tra trace. Không chạy RTL.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `PipelineError`, `step`, `require_ok`, `tohost_written`, `read_summary`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import datetime as dt`; `import json`; `import re`; `import subprocess`; `import sys`; `import uuid`; `from pathlib import Path`.

### `src/backends/sequence/fusiondv_riscvdv_pyflow.py`

Adapter RISCV-DV PyFlow: kiểm tra môi trường, dựng lệnh run.py, chỉ nhận assembly mới trong job riêng.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `has_module`, `resolve_repo`, `check_environment`, `make_command`, `fresh_assemblies`, `run_pyflow`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import hashlib`; `import importlib.util`; `import json`; `import os`; `import re`; `import shutil`; `import subprocess`; `import sys`; `import uuid`; `from datetime import datetime, timezone`; `from pathlib import Path`.

### `src/backends/sequence/fusiondv_sequence_v091.py`

Chuẩn bị testlist RISCV-DV, sinh sequence và đọc trace Spike để tìm LW→ADD RAW liền nhau; chưa phải coverage DUT.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `Inst`, `regno`, `parse_commit_log`, `first_register`, `analyze`, `prepare`, `generate`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import json`; `import re`; `import subprocess`; `import sys`; `import time`; `from dataclasses import dataclass, field`; `from pathlib import Path`.

### `src/backends/state/bmcfuzz_adapter_v110.py`

Adapter native BMCFuzz cũ qua Windows→WSL, kiểm tra cấu hình và chạy opt-in; không chứng minh hỗ trợ CVA6 hay HIT từ exit code.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `BMCConfig`, `validate`, `_wsl`, `probe`, `run_native`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `from dataclasses import dataclass, asdict`; `import os`; `from pathlib import Path`; `import re`; `import shlex`; `import subprocess`; `import time`.

### `src/core/fusiondv_agent_v100.py`

Router Qwen/luật cho các goal ISS; chặn cặp goal/backend không hỗ trợ rồi gọi executor v093.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `goal_strategy`, `PlanError`, `validate_plan`, `registry_plan`, `_decode_response`, `llm_plan`, `choose`, `load_v093`, `execute_backend`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `from dataclasses import dataclass`; `from datetime import datetime, timezone`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import secrets`; `import sys`; `import time`; `from types import SimpleNamespace`; `from urllib.error import HTTPError, URLError`; `from urllib.request import Request, urlopen`.

### `src/core/fusiondv_agent_v110.py`

Router ba strategy DATA/SEQUENCE/STATE, tái dùng v100 cho ISS và adapter BMCFuzz cho STATE; khác nhánh CVA6 v120.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `expected_strategy`, `validate_plan`, `choose`, `execute_iss`, `build_parser`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `from datetime import datetime, timezone`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import secrets`; `import sys`; `import time`; `from types import SimpleNamespace`; `from urllib.request import Request, urlopen`; `from src.backends.state.bmcfuzz_adapter_v110 import BMCConfig, probe, run_native`; `from src.core import fusiondv_agent_v100 as v100`.

### `src/core/fusiondv_run_v093.py`

Runner ISS hợp nhất: phân loại goal rồi gọi DATA DRVFuzz hoặc SEQUENCE RISCV-DV. DATA llm chỉ chọn tham số SDModel.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `goal_strategy`, `plan_for_attempt`, `load_agent`, `execute_data`, `execute_sequence`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `from datetime import datetime, timezone`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import secrets`; `import subprocess`; `import sys`; `import time`.

### `src/coverage/__init__.py`

Đánh dấu package coverage; hiện không có logic cấp module.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: không có import.

### `src/coverage/closure_campaign.py`

Máy trạng thái planning: start/observe/next/summary trên snapshot đã chuẩn hóa; không tự chạy DUT hoặc generator.

- Đầu vào: session + normalized coverage snapshot + policy.
- Đầu ra: session mới, plan tiếp hoặc campaign summary.
- Hàm/lớp: `_timestamp`, `_snapshot`, `_known_missing`, `_manual_missing`, `_next_candidates`, `_choose_llm`, `_make_plan`, `_select`, `_validate_session`, `start_campaign`, `observe_report`, `next_plan`, `campaign_summary`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `from datetime import datetime, timezone`; `import json`; `import time`; `from typing import Any`; `from urllib.request import Request, urlopen`; `from src.coverage.coverage_adapter import CoverageFormatError, Report, compare_reports, parse_report, summarize`.

### `src/coverage/coverage_adapter.py`

Lớp Bin/Report và schema JSON coverage chuẩn hóa; kiểm tra, so sánh exact bin, tổng hợp và lập target. Không tự parse native Verilator.

- Đầu vào: normalized atomic-bin JSON.
- Đầu ra: Report/Bin hoặc lỗi schema, summary/delta/target plan.
- Hàm/lớp: `CoverageFormatError`, `Bin`, `Report`, `_string`, `parse_report`, `load_report`, `summarize`, `compare_reports`, `strategy_for_bin`, `plan_uncovered`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import json`; `from dataclasses import dataclass`; `from pathlib import Path`.

### `src/oracles/fusiondv_trace_checker.py`

Giải mã DIV/REM trong commit trace Spike và kiểm điều kiện operand/kết quả của goal ISS; không so sánh DUT với Spike.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `sx64`, `arithmetic_result`, `decode_rv64_div_rem`, `goal_matches`, `analyze`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `from collections import Counter`; `import hashlib`; `import json`; `from pathlib import Path`; `import re`.

### `tools/analyze_fusion_benchmark_v123.py`

Đọc checkpoint và tái kiểm native của từng DUT completed; xuất thống kê arm/trial/strategy và costs.csv gồm token/latency.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `import argparse, csv, json, sys`; `from pathlib import Path`; `import cva6_benchmark_v121 as b`.

### `tools/audit_fusion_baseline_v123.py`

Audit native .dat Round1G, hash/log/git HEAD/status và source RTL/Rust/TOML; kiểm reconstruction exact bin union; không chạy DUT.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: `from pathlib import Path`; `import sys, json, subprocess, hashlib`; `import cva6_benchmark_v121 as b`.

### `tools/audit_fusion_environment_v123.py`

Ghi môi trường CPU/RAM, phiên bản toolchain/Spike/Verilator và Ollama model digest vào JSON; chỉ đọc thông tin.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: `from pathlib import Path`; `import subprocess, json, sys`; `import cva6_benchmark_v121 as b`.

### `tools/benchmark_iss_v100.py`

Benchmark ISS thực với DRVFuzz và RISCV-DV, lưu HIT/MISS/ERROR. Seed DATA chỉ là metadata; không dùng số này làm coverage RTL.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `extract_result`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import csv`; `from datetime import datetime, timezone`; `import hashlib`; `import json`; `from pathlib import Path`; `import re`; `import statistics`; `import subprocess`; `import sys`; `import time`; `from benchmark_router_v100 import wilson, percentile`.

### `tools/benchmark_router_v100.py`

Benchmark chọn tool trên cùng tập goal, đo route hợp lệ và latency; không chạy backend.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `wilson`, `percentile`, `summarize`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import csv`; `from datetime import datetime, timezone`; `import json`; `import math`; `from pathlib import Path`; `import random`; `import statistics`; `import sys`; `import time`; `from src.core import fusiondv_agent_v100 as ag`.

### `tools/benchmark_router_v110.py`

So sánh router ba strategy trên sáu nhãn goal; không đo DUT.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse, csv, json, random, statistics, sys, time`; `from datetime import datetime, timezone`; `from pathlib import Path`; `from src.core import fusiondv_agent_v110 as agent`.

### `tools/bmcfuzz_cli_v110.py`

CLI probe và thực thi native BMCFuzz opt-in; dùng adapter STATE cũ.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `from datetime import datetime, timezone`; `import json`; `from pathlib import Path`; `import secrets`; `import sys`; `from src.backends.state.bmcfuzz_adapter_v110 import BMCConfig, probe, run_native, UPSTREAM`.

### `tools/cascade_cva6_handoff_v1.py`

Gọi thư viện Cascade để sinh machine code/ELF, patch khối kết thúc và vùng reset cho CVA6. Không tự chạy DUT.

- Đầu vào: Cascade environment/seed và thư viện upstream.
- Đầu ra: ELF handoff đã patch và manifest; không tạo DUT coverage.
- Hàm/lớp: `reserved_reset`, `auipc_addi`, `store`, `build_final_block`, `patch_elf`, `main`.
- Phụ thuộc trực tiếp: `import hashlib`; `import json`; `import os`; `import shutil`; `import struct`; `import subprocess`; `from pathlib import Path`; `from common.spike import calibrate_spikespeed`; `from cascade.fuzzerstate import FuzzerState`; `from cascade.fuzzfromdescriptor import gen_fuzzerstate_elf_expectedvals`; `from cascade.cfinstructionclasses import IntStoreInstruction, FloatStoreInstruction, CSRRegInstruction`; `from params.fuzzparams import MAX_NUM_PICKABLE_REGS, MAX_NUM_PICKABLE_FLOATING_REGS`.

### `tools/closure_cli.py`

CLI start/observe/next/summary của planner coverage; đọc report JSON, ghi session và plan.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `_write_new`, `_write_atomic`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import json`; `from pathlib import Path`; `import os`; `import sys`; `import tempfile`; `from src.coverage.coverage_adapter import CoverageFormatError, load_report`; `from src.coverage.closure_campaign import start_campaign, observe_report, next_plan, campaign_summary`.

### `tools/coverage_cli.py`

CLI inspect/compare/plan report coverage chuẩn hóa; không gọi simulator.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `import argparse`; `import json`; `import sys`; `from pathlib import Path`; `from src.coverage.coverage_adapter import CoverageFormatError, compare_reports, load_report, plan_uncovered, summarize`.

### `tools/cva6_benchmark_replay_v121.py`

Tái chạy corpus ELF đã lưu trên DUT pin; copy manifest sang thư mục mới, không giả sinh testcase mới hoặc gọi Qwen. Source pin phải còn khớp.

- Đầu vào: generator directory đã lưu và output directory mới.
- Đầu ra: corpus copy, DUT evidence mới và replay.json; không đo generation/LLM gain.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `import argparse, json, shutil, sys, time`; `from pathlib import Path`; `import cva6_benchmark_v121 as b`.

### `tools/cva6_benchmark_resume_v123.py`

Helper resume v121 theo đúng tập source pin trong manifest gốc; vẫn chặn file cũ đổi hash, ghi resume audit riêng.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: `import json, sys, time`; `from pathlib import Path`; `import cva6_benchmark_v121 as b`.

### `tools/cva6_benchmark_v121.py`

Runner benchmark mới E1–E4: lịch sử riêng mỗi arm/trial, pin snapshot, corpus ELF/log/hash, native feedback, checkpoint JSON/CSV và SVG. E0/E5 chưa được thực thi.

- Đầu vào: CLI arms/tests/seconds/trials/seed; official baseline + pinned tools.
- Đầu ra: thư mục độc lập mỗi arm/trial/test, corpus, manifest, results.csv/json, overlap.json, SVG, REPORT_VI.md.
- Hàm/lớp: `save`, `pins`, `validate_plan`, `generate`, `summarize`, `main`.
- Phụ thuộc trực tiếp: `import argparse, csv, fcntl, hashlib, importlib.util, json, os, subprocess, sys, time`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_generators_v116 as g`; `import cva6_cascade_backend_v117 as cascade`; `import cva6_orchestrator_v116 as orch`; `import cva6_feedback_plan_v115 as feedback`; `import cva6_qwen_compact_v116 as qwen`.

### `tools/cva6_benchmark_v122.py`

Runner E1–E5 tách riêng bổ sung policy fallback: E5 chỉ xét bounded JALR sau 5 test hoàn tất không tăng bin và target chưa HIT trong arm; không import development ledger.

- Đầu vào: như v121, thêm arm E5 và gate stagnation/target.
- Đầu ra: như v121, thêm bmc_gate mỗi test E5 và formal evidence nếu đủ điều kiện.
- Hàm/lớp: `save`, `pins`, `bmc_gate`, `validate_plan`, `generate`, `summarize`, `main`.
- Phụ thuộc trực tiếp: `import argparse, csv, fcntl, hashlib, importlib.util, json, os, subprocess, sys, time`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_generators_v116 as g`; `import cva6_cascade_backend_v117 as cascade`; `import cva6_orchestrator_v116 as orch`; `import cva6_feedback_plan_v115 as feedback`; `import cva6_qwen_compact_v116 as qwen`; `import cva6_state_proxy_v120 as formal`.

### `tools/cva6_benchmark_worker_v121.py`

Worker riêng cho benchmark, tái dùng cơ chế DUT v116 nhưng xác nhận plan deterministic/live benchmark riêng; không đọc latest_feedback toàn cục, không sửa worker cũ.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `sha`, `classify`, `compare`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `import fcntl`; `import hashlib`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import shlex`; `import shutil`; `import signal`; `import subprocess`; `import time`; `import uuid`; `import cva6_deviation as deviation`.

### `tools/cva6_benchmark_worker_v122.py`

Worker cho runner v122; giữ lock/backup/shared coverage giống v116, hỗ trợ plan formal v114 đúng contract riêng khi E5 đủ điều kiện.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `sha`, `classify`, `compare`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `import fcntl`; `import hashlib`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import shlex`; `import shutil`; `import signal`; `import subprocess`; `import time`; `import uuid`; `import cva6_deviation as deviation`.

### `tools/cva6_campaign_v117.py`

Lặp orchestrator tối đa 20 vòng: goal chỉ áp dụng vòng đầu, các vòng sau AUTO. Không phù hợp làm nhánh DATA-only công bằng.

- Đầu vào: CLI goal/budget/timeouts.
- Đầu ra: result.json và log từng orchestrator round.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `import argparse, json, subprocess, sys, uuid`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_execution_runner_v114 as runner`.

### `tools/cva6_cascade_backend_v117.py`

Kiểm pin Cascade, dựng môi trường/seed, nhận ELF handoff, disassemble program.S và kiểm patched ELF kết thúc trên Spike.

- Đầu vào: profile Cascade, output dir, integer seed.
- Đầu ra: environment/command, handoff ELF/disassembly/testcase, Spike log/validation.
- Hàm/lớp: `preflight`, `command`, `finish`, `verify_spike`.
- Phụ thuộc trực tiếp: `import hashlib, json, os, shutil, subprocess`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`.

### `tools/cva6_coverage_plan_v111.py`

Planner CVA6 đầu tiên: nhóm bin thiếu, tùy chọn hỏi Ollama; chỉ PLAN_ONLY.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `make_candidates`, `windows_ollama_choose`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import base64`; `import json`; `from pathlib import Path`; `import shutil`; `import subprocess`; `import sys`; `from datetime import datetime, timezone`; `from src.coverage.coverage_adapter import load_report`.

### `tools/cva6_coverage_plan_v112.py`

Planner thêm kiểm tra feedback vòng trước trước khi gửi Qwen.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `make_candidates`, `validated_feedback`, `windows_ollama_choose`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import base64`; `import json`; `from pathlib import Path`; `import shutil`; `import subprocess`; `import sys`; `from datetime import datetime, timezone`; `from src.coverage.coverage_adapter import load_report`.

### `tools/cva6_coverage_plan_v113.py`

Planner thêm experience memory, ghép lịch sử với coverage thật; ROOT của nhiều module mới kế thừa từ đây.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `make_candidates`, `validated_experience`, `apply_experience`, `validated_feedback`, `windows_ollama_choose`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import base64`; `import json`; `from pathlib import Path`; `import shutil`; `import subprocess`; `import sys`; `from datetime import datetime, timezone`; `from src.coverage.coverage_adapter import load_report`.

### `tools/cva6_coverage_plan_v114.py`

Planner có bằng chứng: đối chiếu RTL sampler và matrix COV, dựng candidate và kiểm lựa chọn; sha/write_new cũng được nhiều tool dùng.

- Đầu vào: normalized report, RTL sampler, matrix TSV, experience tùy chọn.
- Đầu ra: candidate/decision JSON PLAN_ONLY và provenance.
- Hàm/lớp: `sha`, `write_new`, `evidence`, `make_candidates`, `compact`, `rows`, `validate_choice`, `build`, `windows_ollama_choose`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse, csv, hashlib, json, re, shutil, subprocess, sys`; `from pathlib import Path`; `from datetime import datetime, timezone`; `import cva6_coverage_plan_v113 as old`.

### `tools/cva6_deviation.py`

Parser diagnostic/monitor bảo thủ; trả deviation IDs và trạng thái review. Summary zero không chứng minh equivalence.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `parse`, `has_differential_failure`.
- Phụ thuộc trực tiếp: `import re`; `import hashlib`.

### `tools/cva6_differential_gate.py`

Kiểm commit stream có thứ tự trong giới hạn; không cho phép tự promote coverage.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `commits`, `validate`.
- Phụ thuộc trực tiếp: `import re, hashlib`.

### `tools/cva6_dry_run_backends_v116.py`

Lệnh kiểm wiring hai backend bằng dry-run orchestrator, không sinh ELF hay chạy DUT.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: `import subprocess, sys`; `from pathlib import Path`.

### `tools/cva6_dut_adapter_v116.py`

Worker mở rộng manifest generator v116 và live plan/resume. Dùng lock chung CVA6; lưu log, trace, .dat, result; không merge.

- Đầu vào: runner generator directory, plan/manifest, ELF, baseline, binary.
- Đầu ra: dut.log, coverage_isolated.dat, RVFI trace và result.json; khôi phục shared artifacts.
- Hàm/lớp: `sha`, `classify`, `compare`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `import fcntl`; `import hashlib`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import shlex`; `import shutil`; `import signal`; `import subprocess`; `import time`; `import uuid`; `import cva6_deviation as deviation`.

### `tools/cva6_dut_worker_v115.py`

Worker DUT một lần thế hệ v115: kiểm ELF/input, flock, bảo toàn file coverage chung, simulator timeout, đọc .dat cô lập và compare baseline.

- Đầu vào: ELF/provenance kiểu v115, baseline và DUT binary.
- Đầu ra: log, .dat cô lập, comparison và result.json.
- Hàm/lớp: `sha`, `classify`, `compare`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `import fcntl`; `import hashlib`; `import importlib.util`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import shlex`; `import shutil`; `import signal`; `import subprocess`; `import time`; `import uuid`; `import cva6_deviation as deviation`.

### `tools/cva6_execution_runner_v114.py`

Kiểm provenance/candidate và profile DRVFuzz, chạy generator bounded/process group; chưa có DUT trong runner này.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `checked_plan`, `preflight`, `run_bounded`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse, json, os, re, signal, subprocess, sys, time, uuid`; `from pathlib import Path`; `from datetime import datetime, timezone`; `import cva6_coverage_plan_v114 as planner`.

### `tools/cva6_feedback_plan_v115.py`

verified_feedback tái đọc log/native .dat/input hash; trả bin mới so baseline, deviation và nhãn HIT_CANDIDATE; main là luồng preflight cũ.

- Đầu vào: completed DUT directory + CVA6 root + Report.
- Đầu ra: verified_feedback dictionary: candidate_new_bins, target, deviations, provenance.
- Hàm/lớp: `observation_state`, `measured_lesson`, `verified_feedback`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `from collections import Counter`; `import importlib.util`; `import json`; `from pathlib import Path`; `import re`; `import time`; `import uuid`; `import cva6_coverage_plan_v114 as planner`; `import cva6_dut_worker_v115 as worker`; `import cva6_deviation as deviation`.

### `tools/cva6_generators_v116.py`

Registry DATA/SEQUENCE/STATE: preflight pin, dựng command, sinh và kiểm ELF entry/tohost, manifest. Cascade được nối qua backend v117.

- Đầu vào: action, profile registry, plan path, round, timeout.
- Đầu ra: program.S/program.elf/testcase.json, elf_validation.json, result.json; STATE có thêm formal artifacts.
- Hàm/lớp: `profile`, `preflight`, `candidate`, `command`, `elf_check`, `generate`, `validate_manifest`.
- Phụ thuộc trực tiếp: `import json, os, re, shutil, subprocess`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_execution_runner_v114 as runner`.

### `tools/cva6_orchestrator_v116.py`

Một vòng live: baseline→collect memory→pending→Qwen→validate→generator→DUT adapter→feedback→memory→advisory plan tiếp. Đọc lịch sử phát triển toàn cục.

- Đầu vào: baseline report/native, experience, pending và goal.
- Đầu ra: plan.json, generator manifest, DUT result, feedback, pending trước/sau và next_plan_only.
- Hàm/lớp: `PlannerRejected`, `PlannerUnavailable`, `write`, `load`, `bridge_at`, `baseline_check`, `feasible`, `bounded`, `collect`, `latest_feedback`, `evidence_claims`, `choose`, `resume`, `main`.
- Phụ thuộc trực tiếp: `import argparse`; `import fcntl`; `import importlib.util`; `import json`; `import re`; `import sys`; `import time`; `import uuid`; `from datetime import datetime, timezone`; `import cva6_qwen_compact_v116 as compact`; `import cva6_generators_v116 as generators`; `import cva6_pending_coverage_v116 as ledger`; `import cva6_state_proxy_v120 as state`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_execution_runner_v114 as runner`; `import cva6_dut_worker_v115 as worker`; `import cva6_feedback_plan_v115 as feedback_tool`.

### `tools/cva6_pending_coverage_v116.py`

Quét run đủ điều kiện, tái kiểm chứng feedback rồi union exact bin ID; không merge. compact_summary là context cho Qwen.

- Đầu vào: result.json của run phát triển và native evidence được reverify.
- Đầu ra: snapshot entries/distinct_candidate_bins, compact summary.
- Hàm/lớp: `union`, `snapshot`, `compact_summary`.
- Phụ thuộc trực tiếp: `import json`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_feedback_plan_v115 as feedback`.

### `tools/cva6_qwen_compact_v116.py`

Rút context theo capability/goal, gọi Ollama Windows local qua bridge PowerShell, lưu request/response/token/latency, chặn response cắt ngắn.

- Đầu vào: compact context, model qwen3:4b-instruct, token/time bounds.
- Đầu ra: request/response JSON, Ollama raw response và metrics; trả choice chưa tự chạy.
- Hàm/lớp: `digest`, `retrieval`, `live_choose`.
- Phụ thuộc trực tiếp: `from pathlib import Path`; `import json, subprocess, time, shutil, tempfile, hashlib`.

### `tools/cva6_sequence_preflight_v116.py`

Smoke audit generator-only; không tính là agent coverage gain.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `import json, sys, time, uuid`; `from pathlib import Path`; `import cva6_generators_v116 as g`; `import cva6_coverage_plan_v114 as p`.

### `tools/cva6_state_audit_v120.py`

Audit read-only và negative tests trên bản sao bằng chứng STATE, không sửa evidence gốc.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `main`.
- Phụ thuộc trực tiếp: `import argparse, copy, json, shutil, tempfile`; `from pathlib import Path`; `import cva6_state_proxy_v120 as s`; `import cva6_feedback_plan_v115 as f`; `import cva6_orchestrator_v116 as o`; `import cva6_pending_coverage_v116 as l`.

### `tools/cva6_state_bmc_v118.py`

Feasibility formal cấp unit serdiv, preflight/run; cố ý không cho live agent dùng trực tiếp.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `sha`, `preflight`, `run`, `main`.
- Phụ thuộc trực tiếp: `import argparse, hashlib, json, os, subprocess, time, uuid`; `from pathlib import Path`.

### `tools/cva6_state_jalr_v119.py`

Audit proxy JALR bounded nối witness với native coverage, vẫn fail-closed cho STATE.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `witness`, `main`.
- Phụ thuộc trực tiếp: `import sys, json, time, uuid, os, importlib.util, re, shlex, fcntl`; `from pathlib import Path`; `import cva6_state_bmc_v118 as b`; `import cva6_coverage_plan_v114 as p`; `import cva6_pending_coverage_v116 as ledger`.

### `tools/cva6_state_proxy_v120.py`

STATE hiện tại: bounded branch_unit JALR, solver witness→ELF→DUT/RVFI/native target. Chỉ một target pin, không phải BMC full-core.

- Đầu vào: plan STATE pin + profile/harness/branch_unit + bounded solver.
- Đầu ra: formal model/log/witness, ELF, manifest; validate_dut trả chứng cứ RVFI/native.
- Hàm/lớp: `preflight`, `candidate`, `validate_plan`, `parameters`, `harness`, `assembly`, `check_witness`, `build_script`, `run`, `compile_cmd`, `generate`, `validate_manifest`, `validate_dut`.
- Phụ thuộc trực tiếp: `import json, os, re, subprocess, tempfile, time`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `from cva6_state_jalr_v119 import witness`; `from cva6_state_verify_v119 import check_trace`.

### `tools/cva6_state_replay_v118.py`

Chuyển witness sang ELF và audit RTL độc lập; không tự được tính là STATE agent-qualified.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `operands`, `main`.
- Phụ thuộc trực tiếp: `import argparse, importlib.util, json, re, shlex, subprocess, fcntl`; `from pathlib import Path`; `import cva6_state_bmc_v118 as bmc`.

### `tools/cva6_state_verify_v119.py`

Đọc lại witness/trace của audit v119; không promote ledger.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `check_trace`, `verify`.
- Phụ thuộc trực tiếp: `import json, re, sys, importlib.util`; `from pathlib import Path`; `import cva6_state_bmc_v118 as b`; `import cva6_coverage_plan_v114 as p`; `import cva6_pending_coverage_v116 as ledger`; `from cva6_state_jalr_v119 import witness, TARGET`.

### `tools/fusiondv_experience_memory_v1.py`

Collector đọc artifacts CVA6/DRVFuzz/FusionDV, hash/path, coverage timeline và plan/feedback; không huấn luyện lại Qwen.

- Đầu vào: cva6-root, fusion-root, drv-root và artifacts hiện có.
- Đầu ra: memory JSON đầy đủ và context JSON rút gọn.
- Hàm/lớp: `sha256`, `read_coverage`, `fingerprint`, `round_label`, `walk_files`, `log_facts`, `summarize_bins`, `load_json`, `current_repository_state`, `link_plans`, `read_matrix`, `collect`, `context`, `output_summary`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import csv`; `from collections import Counter, defaultdict`; `from datetime import datetime, timezone`; `import hashlib`; `import json`; `import os`; `from pathlib import Path`; `import re`; `import sys`; `import subprocess`.

### `tools/queue_fusion_e5_v122.py`

Chờ resource lock của campaign chính rồi chạy E5 riêng với budget cố định; không phải recurring automation.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: `from pathlib import Path`; `import fcntl, subprocess, sys, time, json`.

### `tools/sequence_pipeline_v093.py`

Pipeline SEQUENCE ISS: adapter v091→RISCV-DV→GCC→Spike→trace checker LW→ADD; không phải Cascade/RTL.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `get_adapter`, `executable`, `run_external`, `diagnostic`, `find_asm`, `process_assembly`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse`; `import collections`; `import importlib.util`; `import json`; `import re`; `import shutil`; `import subprocess`; `import sys`; `import time`; `from pathlib import Path`; `from types import SimpleNamespace`.

### `tools/test_cva6_benchmark_e5_v122.py`

Kiểm thử import cva6_benchmark_v122 as b. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `Gate`.
- Phụ thuộc trực tiếp: `import unittest`; `import cva6_benchmark_v122 as b`.

### `tools/test_cva6_benchmark_v121.py`

Kiểm thử import cva6_benchmark_v121 as b. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `Contract`.
- Phụ thuộc trực tiếp: `import json, tempfile, unittest`; `from pathlib import Path`; `from unittest.mock import patch`; `import cva6_benchmark_v121 as b`.

### `tools/test_cva6_campaign_regression.py`

Kiểm thử import cva6_campaign_v117 as c; import cva6_orchestrator_v116 as o. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `CampaignRegression`.
- Phụ thuộc trực tiếp: `import io, tempfile, unittest, json`; `from pathlib import Path`; `from unittest.mock import patch`; `from contextlib import redirect_stdout`; `import cva6_campaign_v117 as c`; `import cva6_orchestrator_v116 as o`.

### `tools/test_cva6_candidate_state.py`

Kiểm thử import cva6_feedback_plan_v115 as f; import cva6_pending_coverage_v116 as l; import cva6_qwen_compact_v116 as c. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `CandidateStateTests`.
- Phụ thuộc trực tiếp: `import unittest`; `from types import SimpleNamespace`; `import cva6_feedback_plan_v115 as f`; `import cva6_pending_coverage_v116 as l`; `import cva6_qwen_compact_v116 as c`.

### `tools/test_cva6_compact_v116.py`

Kiểm thử import cva6_qwen_compact_v116 as c; import cva6_orchestrator_v116 as o. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `CompactSafety`.
- Phụ thuộc trực tiếp: `import json, tempfile, unittest, subprocess`; `from pathlib import Path`; `from types import SimpleNamespace`; `from datetime import datetime, timezone, timedelta`; `from unittest.mock import patch`; `import cva6_qwen_compact_v116 as c`; `import cva6_orchestrator_v116 as o`.

### `tools/test_cva6_deviation.py`

Kiểm thử from cva6_deviation import parse, has_differential_failure. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `summary`, `event`, `ParserTests`.
- Phụ thuộc trực tiếp: `import unittest`; `from cva6_deviation import parse, has_differential_failure`.

### `tools/test_cva6_differential_gate.py`

Kiểm thử from cva6_differential_gate import validate, commits. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `GateTests`.
- Phụ thuộc trực tiếp: `import unittest`; `from cva6_differential_gate import validate, commits`.

### `tools/test_cva6_dut_worker_v115.py`

Kiểm thử import cva6_dut_worker_v115 as w. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `WorkerTests`.
- Phụ thuộc trực tiếp: `import importlib.util`; `from pathlib import Path`; `import tempfile`; `import unittest`; `import subprocess`; `import sys`; `import cva6_dut_worker_v115 as w`.

### `tools/test_cva6_feedback_plan_v115.py`

Kiểm thử import cva6_feedback_plan_v115 as p. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `FeedbackTests`.
- Phụ thuộc trực tiếp: `import json`; `from pathlib import Path`; `import tempfile`; `import unittest`; `import cva6_feedback_plan_v115 as p`.

### `tools/test_cva6_orchestrator_regression.py`

Kiểm thử import cva6_orchestrator_v116 as o. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `Regression`.
- Phụ thuộc trực tiếp: `import io, json, tempfile, unittest`; `from pathlib import Path`; `from types import SimpleNamespace`; `from contextlib import ExitStack, redirect_stdout`; `from unittest.mock import patch`; `import cva6_orchestrator_v116 as o`.

### `tools/test_cva6_orchestrator_v116.py`

Kiểm thử import cva6_dut_adapter_v116 as adapter; import cva6_orchestrator_v116 as o. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `Safety`.
- Phụ thuộc trực tiếp: `import copy`; `import json`; `from pathlib import Path`; `import tempfile`; `import unittest`; `import fcntl`; `import shutil`; `import io`; `from contextlib import redirect_stdout`; `import cva6_dut_adapter_v116 as adapter`; `from unittest.mock import patch`; `import cva6_orchestrator_v116 as o`.

### `tools/test_cva6_sequence_v116.py`

Kiểm thử import cva6_generators_v116 as g; import cva6_pending_coverage_v116 as ledger; import cva6_orchestrator_v116 as o; import cva6_qwen_compact_v116 as compact. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `Sequence`.
- Phụ thuộc trực tiếp: `import json, tempfile, unittest`; `from pathlib import Path`; `from unittest.mock import patch`; `from types import SimpleNamespace`; `import cva6_generators_v116 as g`; `import cva6_pending_coverage_v116 as ledger`; `import cva6_orchestrator_v116 as o`; `import cva6_qwen_compact_v116 as compact`.

### `tools/test_cva6_state_v118.py`

Kiểm thử import cva6_state_bmc_v118 as b; from cva6_state_replay_v118 import operands. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `StateContract`.
- Phụ thuộc trực tiếp: `import copy, unittest`; `import cva6_state_bmc_v118 as b`; `from cva6_state_replay_v118 import operands`.

### `tools/test_cva6_state_v119.py`

Kiểm thử from cva6_state_verify_v119 import check_trace, verify; from cva6_state_jalr_v119 import witness; import cva6_state_bmc_v118 as b. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `StateReplayGuards`.
- Phụ thuộc trực tiếp: `import unittest`; `from pathlib import Path`; `from cva6_state_verify_v119 import check_trace, verify`; `from cva6_state_jalr_v119 import witness`; `import cva6_state_bmc_v118 as b`.

### `tools/test_cva6_state_v120.py`

Kiểm thử import cva6_state_proxy_v120 as s; import cva6_generators_v116 as g; import cva6_qwen_compact_v116 as q; import cva6_orchestrator_v116 as o. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `plan`, `StateContract`, `RealBoundedGenerator`.
- Phụ thuộc trực tiếp: `import copy, json, tempfile, unittest`; `from pathlib import Path`; `from unittest.mock import patch`; `from types import SimpleNamespace`; `import cva6_state_proxy_v120 as s`; `import cva6_generators_v116 as g`; `import cva6_qwen_compact_v116 as q`; `import cva6_orchestrator_v116 as o`.

### `tools/test_cva6_v114.py`

Kiểm thử import cva6_coverage_plan_v114 as p; import cva6_execution_runner_v114 as r. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `SafetyTests`.
- Phụ thuộc trực tiếp: `import copy, json, sys, tempfile, unittest`; `from pathlib import Path`; `import cva6_coverage_plan_v114 as p`; `import cva6_execution_runner_v114 as r`.

### `tools/test_experience_memory.py`

Kiểm thử các contract/fixture trong file. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `LinkingTests`.
- Phụ thuộc trực tiếp: `import copy`; `import importlib.util`; `from pathlib import Path`; `import unittest`.

### `tools/verify_three_backends_v110.py`

Smoke wiring ba backend thế hệ v110; không tự launch BMC native.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `execute`, `main`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import argparse, json, os, subprocess, sys, time, secrets`; `from datetime import datetime, timezone`; `from pathlib import Path`.

### `tests/mock_tools.py`

Công cụ giả phục vụ kiểm thử tool calling; không chạy DUT hay tạo HIT thật.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `load_goals`, `execute_mock_tool`.
- Phụ thuộc trực tiếp: `import json`; `from pathlib import Path`.

### `tests/test_cascade_v117.py`

Kiểm thử import cva6_generators_v116 as g; import cva6_cascade_backend_v117 as c; import cva6_coverage_plan_v114 as p. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `CascadeTests`.
- Phụ thuộc trực tiếp: `import json, sys, tempfile, unittest`; `from pathlib import Path`; `from unittest.mock import patch`; `import cva6_generators_v116 as g`; `import cva6_cascade_backend_v117 as c`; `import cva6_coverage_plan_v114 as p`.

### `tests/test_closure_campaign.py`

Kiểm thử from src.coverage.coverage_adapter import CoverageFormatError, parse_report; from src.coverage.closure_campaign import start_campaign, observe_report, next_plan, campaign_summary, _choose_llm. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `report`, `CampaignUnitTests`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import copy`; `import json`; `import subprocess`; `import sys`; `import tempfile`; `import unittest`; `from pathlib import Path`; `from unittest.mock import patch`; `from src.coverage.coverage_adapter import CoverageFormatError, parse_report`; `from src.coverage.closure_campaign import start_campaign, observe_report, next_plan, campaign_summary, _choose_llm`.

### `tests/test_coverage_adapter.py`

Kiểm thử from src.coverage.coverage_adapter import CoverageFormatError, compare_reports, parse_report, plan_uncovered, summarize. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `make`, `AdapterTests`.
- Phụ thuộc trực tiếp: `import copy`; `import unittest`; `from src.coverage.coverage_adapter import CoverageFormatError, compare_reports, parse_report, plan_uncovered, summarize`.

### `tests/test_model.py`

Kiểm thử các contract/fixture trong file. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: không có định nghĩa cấp module.
- Phụ thuộc trực tiếp: `import requests`.

### `tests/test_tool_calling.py`

Kiểm thử các contract/fixture trong file. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `ask_agent`, `main`.
- Phụ thuộc trực tiếp: `import json`; `import requests`; `from mock_tools import load_goals, execute_mock_tool`.

### `tests/test_trace_checker.py`

Kiểm thử from fusiondv_trace_checker import analyze, arithmetic_result, decode_rv64_div_rem, MASK, INT_MIN. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `enc`, `line`, `commit`, `raw_reg`, `TraceTests`.
- Phụ thuộc trực tiếp: `import tempfile`; `import unittest`; `from pathlib import Path`; `from fusiondv_trace_checker import analyze, arithmetic_result, decode_rv64_div_rem, MASK, INT_MIN`.

### `tests/test_v093.py`

Kiểm thử các contract/fixture trong file. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `TestRouting`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import importlib.util`; `import json`; `from pathlib import Path`; `import subprocess`; `import sys`; `import unittest`.

### `tests/test_v100.py`

Kiểm thử from src.core import fusiondv_agent_v100 as ag; from tools import benchmark_router_v100 as br; from tools import benchmark_iss_v100 as bi. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `TestV100`.
- Phụ thuộc trực tiếp: `from __future__ import annotations`; `import json`; `from pathlib import Path`; `import subprocess`; `import sys`; `import unittest`; `from unittest.mock import patch`; `from src.core import fusiondv_agent_v100 as ag`; `from tools import benchmark_router_v100 as br`; `from tools import benchmark_iss_v100 as bi`.

### `tests/test_v110.py`

Kiểm thử from src.core import fusiondv_agent_v110 as ag. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `TestThreeStrategy`.
- Phụ thuộc trực tiếp: `import json`; `from pathlib import Path`; `import sys`; `import subprocess`; `import unittest`; `from unittest.mock import patch`; `from src.core import fusiondv_agent_v110 as ag`; `from src.backends.state import bmcfuzz_adapter_v110 as bmc`.

### `tests/test_worker.py`

Kiểm thử các contract/fixture trong file. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.

- Đầu vào: fixture/mock hoặc tham số của các hàm/CLI nêu dưới.
- Đầu ra: assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên.
- Hàm/lớp: `WorkerTest`.
- Phụ thuộc trực tiếp: `import importlib.util`; `import pathlib`; `import unittest`.

## Cấu hình và harness

- `configs/coverage_goals.json`: Goal mẫu cho router (DATA/SEQUENCE/STATE), không phải 2275-bin universe DUT.
- `configs/cva6_runner_profiles_v114.json`: Binary/config/evidence log DRVFuzz và SHA pin cho DATA.
- `configs/cva6_sequence_cascade_v117.json`: Cascade root/python/Spike và source pins cho SEQUENCE hiện hành.
- `configs/cva6_sequence_pyflow_v116.json`: Profile PyFlow RV64 branch 300 và pin; tồn tại không đồng nghĩa executable E0 đã được xác minh.
- `configs/cva6_state_bmc_v118.json`: Profile feasibility serdiv unit cũ.
- `configs/cva6_state_proxy_v120.json`: Profile branch-unit JALR v120, target/scope/tool/source pins.

- `src/backends/state/cva6_jalr_proxy_v120.sv.in`: template shim package + formal harness branch_unit; thay @LOW@/@HIGH@ theo plan, giới hạn raw target/link.
- `src/backends/state/cva6_serdiv_v118.sv`: formal unit harness serdiv có assume operand/stable handshake và cycle bounded.
- `src/oracles/fusiondv_iss_goals.json`: dữ liệu goal ISS DIV/REM cho trace checker; khác schema native DUT.

## Mở và chạy từng bước

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
code docs/FUSIONDV_CODEBASE_GUIDE_VI.md
python3 tools/cva6_benchmark_v121.py --help
```

Đọc trước theo thứ tự: guide này → generators → DUT adapter → feedback → orchestrator → campaign. Đừng sửa các script backup. Các README_cva6_* trong tools giải thích hợp đồng của từng thế hệ; REPORT_STATE_V120_VI.md mô tả bằng chứng STATE phát triển trước benchmark.

Backup trước phiên triển khai benchmark: `backups/benchmark_v121_initial/source_before.tar.gz` và `source_manifest.json`. Code mới v121 tách riêng để không làm drift các pin module cũ.