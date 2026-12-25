# Bằng chứng E0/E1 và kiểm tra FusionDV — 30/10/2026

Thư mục WSL: `/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_evidence/20261030T060732Z`.

| Nội dung | Kết quả |
| --- | --- |
| E0 cố định | 856/2275 = 37.63%; PyFlow subset + Architectural + directed Atomic/LRSC |
| E0+E1 logical union | 1240/2275 = 54.51%; +384, còn 1035; RTL observed |
| Backup | source_and_runs.tar.gz; archive.sha256 đã kiểm tra OK |
| Toàn bộ file gốc | original_files.sha256; không chỉnh sửa E0/E1 cũ |
| Trace | 4 saved ELF replay; xem trace_diff_report.md và mismatch_analysis.md |
| Coverage nhóm | coverage_by_group.md: đủ 38 nhóm |
| Test và SHA256 | test_inventory.md + test_inventory.json; Architectural inventory riêng |
| Nguồn ngoài archive | external_sources.json + external_sources/: .S upstream, FL/Testplan/Matrix và collector snapshots |
| Agent | fusiondv_audit.md + agent_smoke*.log; baseline legacy chưa đồng bộ E0 |

Đọc `explanation_vi.md` để hiểu cách làm và `daily_status.md` để báo mentor. `reproduce.sh` chứa lệnh chạy lại chính xác, tạo thư mục mới. Không dùng số coverage làm functional signoff. Không gửi email cho mentor trong phiên này.
