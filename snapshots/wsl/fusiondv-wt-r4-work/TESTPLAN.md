# Đánh giá khả năng chọn backend từ C70

Chưa chạy benchmark. Chỉ đưa `blind_c70_inputs.zip` cùng cấu hình hợp lệ cho cả hai arm. Giữ tài liệu phân tích hậu C70, E0 và ZIP C70 provenance ngoài runner. Arm conventional đóng băng chiến lược riscv-dv/human-directed trước khi chạy. Arm FusionDV dùng feedback riêng của chính arm với memory ban đầu rỗng. Để tách tác động của model, có thể đăng ký thêm arm dùng bộ chọn xác định theo cùng allowlist. Tách mọi kết quả plan-only khỏi số đo coverage.

- Đăng ký trước ba seed 12572, 12573, 12574 và simulator seed 20261028. Chạy hai arm xen kẽ thứ tự trên cùng máy và cùng phân bổ tài nguyên, một worker. Dừng ở giới hạn đầu tiên giữa 3.600 giây, 30 lần thử hoặc 6 triệu DUT cycles. Mỗi lần thử tối đa 200.000 cycles theo protocol C70. Tính cả failure, model latency và thời gian validation.
- Cùng universe, scope, DUT binary và oracle RTL–Spike hoặc self-check có negative control. Duyệt deviation độc lập. Ghi đủ thời gian, cycles, model/options, token, seed và hash ELF. Nếu backend không cho seed, giữ ELF để replay.
- Trước khi mở kết quả, gán nhãn hành động hợp lệ theo capability/predicate của từng nhóm lỗ. Đo tỷ lệ action hợp lệ, tỷ lệ chọn backend phù hợp với lỗ, khả năng đổi nhánh sau nhiều lần không thêm bin, mức lặp và tác động của việc bỏ STATE khi target đã HIT hoặc thiếu pin. Ghi reason và xem lại mà không biết arm.
- Điểm chính của protocol gốc là unique validated bin gain dưới ngân sách chung. Báo cáo thêm đường cong theo thời gian và cycles, observed riêng, số lỗi và chi phí routing. Nếu muốn kết luận plateau, đăng ký ngưỡng trước. Ba seed vẫn là pilot.

**Chặn trước phép đo C70**. Runner lịch sử v117/v127 kiểm baseline Round1G 2.275 bin, trong khi C70 có 2.219 native. Cần adapter C70 và gate kiến trúc áp dụng như nhau, cộng với giới hạn cycles theo protocol. Không trộn các mẫu số hoặc gắn nhãn candidate thành validated. Chứng minh backend STATE tương thích với đúng simulator/sampler C70 trước khi mở nó cho benchmark. Giữ nguyên `evidence/benchmark_protocol.json` làm protocol lịch sử.

