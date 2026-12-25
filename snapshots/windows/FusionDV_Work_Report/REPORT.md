# FusionDV / Cascade — kết quả Work mode

Đã đọc trực tiếp project Ubuntu `/home/kiman/fusiondv-cva6-integration-v110` và tar `/home/kiman/riscv-tools/fusiondv-integration-inputs.tar.gz`. Sáu file trong tar khớp source tại thời điểm bắt đầu. Project không có Git. Bản sao trước sửa: `/home/kiman/fusiondv-cva6-integration-v110/backups/cascade-work-20261025T114313Z`.

## Thay đổi

- Orchestrator v116 và context Qwen dùng `EXPLORE_SEQUENCE_CASCADE` / `CASCADE_CVA6_HANDOFF_V117`; không fallback sang RISCV-DV. DATA giữ profile DRVFuzz đã có.
- Thêm `tools/cva6_cascade_backend_v117.py` và profile pin SHA256 cho source Cascade, thiết kế, handoff, compiler và Spike. Seed thay đổi theo run/plan; dữ liệu mỗi lượt tách riêng.
- Handoff thêm symbol `fromhost` trong vùng RAM dự trữ, giữ entry 0x80000000 và tohost 0x80004000. Không áp dụng patch x11 riêng seed12572.
- ELF qua readelf/nm; ELF sau handoff phải chạy Spike kết thúc mã 0. Manifest ràng buộc ELF, Spike, log và testcase bằng hash; DUT kiểm tra lại bằng chứng trước chạy.
- Thêm `tools/cva6_campaign_v117.py`, budget 1..20, ID mới mỗi lượt, dừng khi lỗi, mỗi lượt đọc lại feedback DUT đã xác thực. Không có bước merge.
- Bộ lọc planner nhận biết hai dạng phủ định về inspection; vẫn từ chối yêu cầu inspect thực sự. Cho phép tối đa hai lần phản hồi planner.
- Agent v110 truyền thêm feedback chi tiết. Entry point v110 cũ chặn SEQUENCE thay vì gọi RISCV-DV; chạy tích hợp CVA6 qua campaign mới. Chưa nối Cascade vào checker mục tiêu RAW của entry point ISS cũ.

## Kiểm chứng

| Lượt thật | Backend | DUT | Isolated hit | Bin mới so baseline |
|---|---|---|---:|---:|
| campaign_92a2d2889cad_1 | Cascade SEQUENCE | DUT_COMPLETED | 249 | 42 |
| campaign_86f64441e024_1 | DRVFuzz DATA | DUT_COMPLETED | 359 | 53 |

Lượt DATA nhận đúng feedback của lượt Cascade. Hợp hai tập ứng viên mới là 93 bin, chưa merge. Đây không phải coverage chính thức tăng thêm 93 bin.

Baseline vẫn 506/2275, 38 covergroup. SHA256 native baseline sau kiểm thử: `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`.

Smoke sinh DATA thật và Cascade ELF/Spike thật đều qua. 5 kiểm thử mới qua; 10 test v100, 12 test v110 và 7 test trace checker qua. Campaign mô phỏng cuối `campaign_935b43e82f2f` hoàn tất hai lượt. Regression tổng trước bản sửa cuối: 60 test qua, 2 lỗi import; trace checker sau đó qua khi thêm PYTHONPATH, còn `fusiondv_iss_worker.py` thiếu tại vị trí test_worker yêu cầu. Không tuyên bố toàn bộ suite xanh.

## Giới hạn và trạng thái

Hai lần DUT thật đã thành công, nhưng campaign thật chưa hoàn tất liên tục nhiều lượt: kế hoạch tiếp theo bị bộ lọc từ chối câu phủ định về inspection. Các biến thể này đã có sửa và regression test; chưa chạy lại campaign DUT nhiều lượt sau bản sửa cuối. Lịch sử FAILED được giữ nguyên.

`architectural_equivalence=NOT_CHECKED`. Spike completion và DUT completion chưa chứng minh tương đương Spike–RTL. Chưa so sánh register dump/signature; chưa xác thực exact RAW sequence hoặc max_signed operand. `program.S` của Cascade là disassembly có chú thích, không phải assembly nguồn để build lại.

Thay đổi source làm plan cũ hết hiệu lực theo provenance. Không tái sử dụng plan cũ. Khi chạy tiếp, tạo plan mới bằng:

```bash
cd ~/fusiondv-cva6-integration-v110
python3 tools/cva6_campaign_v117.py --budget 2 --execute
```

Lệnh này cho Qwen chọn DATA hoặc Cascade trong mỗi lượt. Coverage vẫn cô lập, không merge. Bản diff và source mới nằm cùng báo cáo; `verification.json` và hai file feedback chứa số liệu kiểm chứng.
