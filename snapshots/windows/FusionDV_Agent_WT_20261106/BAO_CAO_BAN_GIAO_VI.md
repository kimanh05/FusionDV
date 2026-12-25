# Bàn giao FusionDV chạy nhiều vòng trên CVA6 WT

Bộ điều phối đọc lỗ coverage WT, xếp hạng theo bin và phản hồi các vòng trước, rồi gọi giao diện Agent để chọn một backend đã qua preflight. Agent có thể là Claude API, Ollama trong Linux/Windows, hoặc bộ chọn deterministic. Orchestrator sở hữu policy, lệnh thực thi, kiểm ELF, RTL/Spike gate, merge và lịch sử. DATA dùng DRVFuzz, SEQUENCE dùng Cascade, STATE dùng registry BMC. Không dùng lịch xoay backend cố định.

## Coverage và bằng chứng

| Cấu hình | Scope và số đo |
|---|---|
| WT ngày 05/11/2026 | 2.219 native bin trừ 193 confirmed N/A và 6 native ignore = 2.020. Observed 1.664 (82,38%), validated 1.612 (79,80%). |
| Blind C70 | 2.213 applicable, 1.554 observed và 1.189 validated. Dùng riêng trong benchmark. |
| Round1G | 2.275 native key trong runtime lịch sử, được lưu riêng. |
| HPDcache | Smoke AMO lịch sử, 22 commit khớp. Cấu hình HPDcache có bằng chứng riêng. |

Observed cần DUT hoàn tất và exact native key khớp universe. Validated cần thêm PC, opcode, privilege và GPR/FPR writeback khớp theo thứ tự tới lần ghi `tohost=1` đầu tiên, cùng trạng thái chạy hợp lệ, không báo trap hoặc deviation cần review. Gate hiện chỉ xác nhận các trường này. Lịch sử lỗi FSQRT/FDIV, PMP TOR, LR/PMP, trap tval và ZEXT.H giữ trong `evidence/WT_BUG_LEDGER_VI.md` cùng log lịch sử.

E0 và hai artifact C70 được kiểm SHA-256.

| File | SHA-256 |
|---|---|
| E0_frozen.dat | `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836` |
| C70_traditional_20261105.zip | `424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc` |
| blind_c70_inputs.zip | `f3d74db475ffdd53b3f01026c49e53dfb7f14c91c9046dfd973b946889d1e9d3` |

## Kiểm thử và giới hạn

- Hai vòng dùng Qwen qua Windows Ollama và đều chọn Cascade. Số commit và delta của từng vòng có trong summary.json. Quyết định, ELF mới, trace và log ở `evidence/agent-release-wt/`. Kiểm phục hồi chạy lại cùng thư mục sau hai vòng để xác minh dựng lại coverage từ log.
- Smoke DRVFuzz sinh ELF thật, CVA6 và Spike khớp 841 commit. Gate WITHHELD nên không cấp validated credit. Xem `evidence/agent-release-data/`.
- Smoke STATE cho `preclear_bit0_0` ở `evidence/agent-release-even/`. BMC hai bước trên proxy RTL branch_unit đưa witness sang ELF, rồi kiểm RVFI, Spike và exact native target. Mục tiêu đã validated ở baseline nên delta có thể bằng 0 dù exact target hit.
- Registry có hai property indirect-control (JALR bit 0 bằng 0 và 1) và một property conditional-control (BEQ taken). Smoke BEQ dùng branch_unit RTL với mô hình so sánh bằng ở đầu vào, kiểm toán hạng và PC nhánh trên trace thực, cùng exact cross native. Xem `evidence/agent-final-beq/`. PMP, CSR, trap, IRQ, MMU và các nhóm ngoài registry cần property, harness, ánh xạ witness và oracle riêng. Kết quả BMC hiện chỉ giới hạn trên proxy branch_unit, chưa chứng minh FSM toàn lõi.
- Claude được kiểm bằng mô phỏng transport, gồm schema request và metrics. WSL thiếu API key nên chưa gọi dịch vụ Claude thật. 39/39 test qua. Log nằm trong `evidence/agent-unit-tests.log`.
- Không chạy chiến dịch directed closure. Benchmark dùng corpus conventional độc lập còn chờ dữ liệu đầu vào. OSS CAD Suite và compiler hệ thống là dependency cài riêng theo hướng dẫn. Full rebuild RTL từ snapshot chưa được chạy lại.

Gửi mentor file `FusionDV_Mentor_20261106_Agent_BMC_WT.zip` và file đi kèm `.zip.sha256`. Giải nén và đọc `README.md` trước khi chạy `bash setup.sh`. Nguồn WSL gốc và gói trước được giữ nguyên. Campaign chạy trong bản giải nén riêng.
