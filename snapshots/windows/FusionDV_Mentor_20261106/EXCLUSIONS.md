# Phạm vi gói và dọn dẹp

Release được dựng bằng allowlist. Repo FusionDV WSL gốc, CVA6 gốc, E0, C70 và run history không bị dọn hay ghi đè. Trong gói có mã Python và profile, tests chọn lọc, harness formal, overlay CVA6, binary simulator, DRVFuzz source + binary, Cascade source được pin + site-packages cần chạy, Spike và evidence đã chọn.

Loại khỏi archive gồm lịch sử Git, backup trùng, experiments/reports đầy đủ, raw traces lặp và log chiến dịch lớn, ELF generated không thuộc smoke, object/archive Verilator, build Rust trừ binary cần chạy, toàn bộ venv, bytecode và cache. OSS CAD Suite đầy đủ là dependency ngoài. Các mục loại trừ nằm nguyên ở nguồn. Chỉ cache hoặc thư mục giải nén staging do chính mình tạo là có thể bỏ sau khi xác minh bản lưu, vì không phải bằng chứng gốc.

Thay đổi của release nằm ở `cva6_coverage_plan_v114.py`, `cva6_execution_runner_v114.py`, `cva6_generators_v116.py`, `cva6_state_proxy_v120.py`, `cva6_dut_adapter_v116.py`, `cva6_orchestrator_v116.py`, `cva6_campaign_v117.py` và `cva6_qwen_compact_v116.py`. Thêm `fusiondv_release_paths.py`, bản Cascade có đường dẫn linh động `cva6_cascade_release.py` và `verify_release.py`. Bản Cascade v117 gốc vẫn giữ nguyên để kiểm pin. Bốn input lịch sử được khôi phục từ backup vào bản release theo SHA. RTL DUT gốc giữ nguyên.

