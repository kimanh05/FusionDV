# Lịch sử kết quả được giữ nguyên

| Mốc | Phạm vi | Kết quả |
|---|---|---|
| Round1G | Demo FusionDV và simulator lịch sử | 506/2.275 native. SHA `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. |
| E0 frozen | Điểm xuất phát lịch sử | SHA đã kiểm `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836`. Bản gốc trong WSL và bản sao `evidence/E0_frozen.dat`. |
| C70, 05/11/2026 | Checkpoint traditional, đầu vào benchmark blind | SHA ZIP đã kiểm `424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc`. Protocol gốc ghi 1.554 observed, 1.189 validated, 2.219 native, 2.213 applicable theo scope C70. |
| WT, 05/11/2026 | Phân tích follow-up scope 2.020 | **1.664/2.020 observed (82,38%)** và **1.612/2.020 validated (79,80%)**. Tăng 13 observed và 216 validated. |
| HPDcache | Smoke cấu hình khác | 22 commit trong phép đối chiếu scoped. Không gộp vào số WT. |
| STATE v120, 26/10/2026 | Run formal lịch sử | Một target JALR đạt native HIT và RVFI. Báo cáo và artifact chỉ ghi credit candidate. |

Nguồn WT nằm trong `evidence/reaudit/followup_wt/`. Có 19 positive cases, 202 bin mới validated bằng trace RTL–Spike strict và 14 bin bằng oracle độc lập trên trace RTL. Coverage observed ghi sự kiện sampler. Coverage validated yêu cầu kiểm hành vi qua oracle theo phạm vi đã ghi. Bản `evidence/wt/` là snapshot self-check trước follow-up, còn các `.dat` và log của follow-up nằm trong `wt_evidence.tar.gz`.

`evidence/reaudit/protected_sha256.json` giữ bản kê lịch sử với đường dẫn máy cũ. SHA ở `SHA256SUMS` xác minh các file thực sự có trong release. Nhật ký smoke release là bộ artifact riêng. Các checkpoint gốc, raw traces và run history đầy đủ vẫn ở nơi cũ.

