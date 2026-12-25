# FusionDV — Báo cáo tiến độ prototype (bằng chứng tính đến 13/10/2026)

## Kết quả ĐÃ kiểm chứng trên máy cá nhân

**v0.8: DRVFuzz + Spike ISS corner goals.** 30 trial/chính sách, tối đa 2 testcase mới/trial, baseline 2/4 goals. `fixed_off` 0/30, `fixed_on p=.5` 14/30, `rule` 16/30, `Qwen` 27/30, `fixed_on p=1.0` 27/30. Mean elapsed trial Qwen 13.73 giây và fixed p=1.0 2.62 giây. Đây là các lần sinh ngẫu nhiên không paired; Qwen liên tục chọn p=1.0. **Kết luận đúng:** AI chưa chứng minh tốt hơn fixed p=1.0 trên 4 goals DATA hiện tại.

**v0.9.3:** đã PASS 5 unit tests; API `fusiondv.py execute` gọi DATA thực và SEQUENCE thực. Một DATA run `DIV_OVERFLOW` HIT (3.471 giây); một SEQUENCE run `LW_ADD_ADJACENT_RAW` MISS (13.72 giây), không có bằng chứng HIT. Phần SEQUENCE dùng **RISCV-DV PyFlow**, không phải SimFuzz.

**Đã refactor source:** CLI thống nhất, source trong `src/`, dữ liệu thí nghiệm lưu `experiments/`. Legacy benchmark giữ nguyên.

## v1.0 — demo/benchmark cần chạy TRÊN máy thật (CHƯA CÓ SỐ MỚI)

1. `agent-v1` với Qwen quyết định `DATA`/`SEQUENCE` rồi gọi executor v0.9.3. Từ chối route không tương thích để không thổi phồng kết quả.
2. Router benchmark (`bench-router`): độ chính xác định tuyến trên 5 goal hiện có, tính cả lỗi; baseline registry (100% từ nhãn) và always DATA (80% nếu 4/5 DATA). **Không** gọi route accuracy là functional coverage.
3. ISS backend benchmark (`bench-iss`): 5 cấu hình, cùng ngân sách 1 testcase/run, SEQUENCE paired seeds, DRVFuzz seed chưa được ràng buộc. Ghi HIT/MISS/ERROR, wall time, confidence interval mô tả.

### Bảng v1.0 (điền khi có output thật)

| Phép đo | Qwen/strategy | Rule/Fixed | Diễn giải |
|---|---|---|---|
| Router accuracy (5 goals × N lần) | Chưa chạy | Chưa chạy | Không đủ để chứng minh ưu thế AI |
| DATA DIV_OVERFLOW HIT budget=1 | Chưa chạy | Chưa chạy | ISS-level, no RTL DUT |
| SEQUENCE LW_ADD RAW HIT budget=1 | Chưa chạy | Chưa chạy | ISS-level; HIT có thể bằng 0 |
| Planner latency median/p95 | Chưa chạy | Chưa chạy | Thời gian suy luận Qwen |
| Backend wall-time median | Chưa chạy | Chưa chạy | Chi phí thực thi |

## Vẫn còn thiếu để gọi nghiên cứu "tối ưu coverage closure"

- Thêm nhiều goals thực và phong phú từ coverage matrix, không chỉ 4 DATA + 1 SEQUENCE.
- Dữ liệu thực từ DUT RTL, coverage bins, điểm sample, hierarchy và oracle scoreboarding.
- Kết nối tool family STATE, SimFuzz gốc chỉ khi code truy cập được; không được gọi PyFlow là SimFuzz.
- Thí nghiệm có baseline mạnh, cân bằng resources, kiểm soát RNG/seed hoặc paired replay. Thể hiện thất bại và số lần lỗi, không chỉ chọn demo đẹp.

**Đề nghị báo cáo mentor:** "Em đã triển khai và đo pipeline ISS thật; hiện đang đo xem Agent routing có mang lại lợi ích hay không. Kết quả hiện tại chưa cho thấy Qwen vượt fixed p=1.0 trên DATA; bằng chứng DUT functional coverage chưa có vì chưa kết nối DUT." 
