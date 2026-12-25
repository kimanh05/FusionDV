Anh ơi, em đã đối chiếu đủ 38 covergroup, tổng 2275 bin. Collector ghi nhận 1516 bin (66,64%), còn 759 chưa hit. Tập strict ∪ semantic-scoped có 1397 bin (61,41%) có bằng chứng đạt gate strict hoặc semantic-scoped; strict riêng là 1195 (52,53%). Đây chưa phải full signoff.

- cg_perf: raw 110/259, còn 149; đạt gate 110/259, còn 149.
- cg_memory_map: raw 14/189, còn 175; đạt gate 12/189, còn 177.
- cg_compressed: raw 116/182, còn 66; đạt gate 115/182, còn 67.
- cg_csr: raw 88/130, còn 42; đạt gate 88/130, còn 42.
- cg_debug: raw 11/40, còn 29; đạt gate 0/40, còn 40.
- cg_fence_t: raw 1/69, còn 68; đạt gate 1/69, còn 68.

Các bin chưa hit gồm cả ignore/NA, khác cấu hình, thiếu stimulus hoặc hạn chế môi trường/monitor; em chưa quy thành bug RTL. FCVT.W.D(-2^31) có mismatch fflags lưu lại (RTL NV=1, Spike NV=0), đang quarantine và chờ root-cause review. COV-042, COV-017/071, COV-060 và các issue Debug vẫn ghi mentor-reported, chưa có reproducer trong register. Em gửi kèm bảng từng nhóm, danh sách từng bin chưa hit và trạng thái/hành động cho mỗi issue.
