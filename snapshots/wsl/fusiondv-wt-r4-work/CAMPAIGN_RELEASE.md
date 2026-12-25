# Bàn giao campaign CVA6 WT

## Kết quả đã chạy

| Vòng | Model chọn | DUT cycles | Commit CVA6/Spike | Gate | Δ observed | Δ validated |
|---|---|---:|---:|---|---:|---:|
| 1 | Cascade | 1.327 | 184/184 | PASS_SCOPED | 0 | 0 |
| 2 | Cascade | 1.543 | 246/246 | PASS_SCOPED | 0 | 0 |

Qwen3:4B qua Ollama Windows sinh quyết định mới ở cả hai vòng. Vòng 1 chọn Cascade vì còn 31 lỗ thuộc nhóm SEQUENCE. Vòng 2 nhận kết quả gate và hai delta của vòng 1 rồi vẫn chọn Cascade. Hai lượt dùng ELF riêng. DATA qua preflight tool nhưng không có lỗ phân loại phù hợp trong WT hiện tại. STATE báo thiếu Yosys đúng pin trong bản giải nén dùng để chạy. Target JALR duy nhất cũng đã validated tại stage F. Unit test mô phỏng model đổi từ DATA sang Cascade sau feedback và từ chối STATE sai pin.

Bridge đóng gói SHA-256 `9bbcca9ab4a2472e4303daf5658b00386a26623203a7c3534e2363abf67254b4` khớp pin BMC. Bridge trong repo WSL gốc là `0d843b02974893472dce9d7e4682e1c1027f1cd6fd613780e0dcb9562932eb4a`. Không sửa repo gốc. Lượt STATE lịch sử là proxy smoke Round1G. Chạy STATE live trên WT chưa được xác nhận. Claude chưa gọi live.

35 test Python chạy thành công, gồm bốn test mới về checkpoint, scope, union, strict gate và selector. Chế độ C70 được thử wiring một vòng mỗi arm với fixture Cascade đặt vào arm conventional, cả hai qua cùng gate. Fixture chỉ kiểm luồng. Kết quả không dùng để so ưu thế với conventional.

## Snapshot và provenance

- WT stage F ngày 05/11/2026 giữ nguyên **1.664/2.020 observed (82,38%)** và **1.612/2.020 validated (79,80%)**. Có 2.219 native ID, loại 193 confirmed N/A và 6 native ignore. HTML đi kèm là bản đã tính lại từ stage F.
- HPDcache giữ riêng ở `evidence/reaudit/followup_wt/` với smoke AMO 22 commit.
- E0 và C70 giữ nguyên SHA-256 `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836` và `424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc`.
- Pilot C70 có cùng oracle, simulator và scope giữa hai arm. Full benchmark vẫn cần corpus conventional đăng ký trước và accounting tài nguyên theo protocol gốc.

## Cây thư mục

~~~text
README.md · CAMPAIGN_RELEASE.md · TESTPLAN.md · SHA256SUMS · HTML
fusiondv-cva6-integration-v110/
  tools/cva6_campaign_wt.py, test_cva6_campaign_wt.py, các adapter và test kế thừa
  configs/ · src/ · docs/
riscv-tools/
  DRVFuzz-cva6-rv64imafdc/ · cascade-meta/ · cascade-designs/
  cva6-pulp-v1.0.0/work-ver-wt/ · CVA6 coverage overlay
evidence/
  wt_stage_f/ · blind_c70_inputs.zip · E0_frozen.dat · C70_traditional_20261105.zip
  live-wt-verified/ · campaign-unit-tests.log · smoke-final/ · reaudit/
~~~

