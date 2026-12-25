# Giải thích cách làm

Python chọn một kịch bản có chủ đích theo tham số/seed rồi viết assembly `.S`. GCC dịch thành ELF. Cùng ELF chạy riêng trên Spike và CVA6 Verilator. Assembly chứa kiểm tra: thực hiện thao tác, đọc kết quả, so với expected, nhảy fail khi sai, ghi tohost khi kết thúc. Runner lưu assembly, ELF, commands, seed, SHA256, logs và coverage. Seed chỉ giúp tái lập generator; cần lưu phiên bản tool và source để tái lập toàn bộ.

| Mức bằng chứng | Nó chứng minh gì? | Chưa chứng minh gì? |
| --- | --- | --- |
| Bin hit | Collector SystemVerilog gọi sample đúng predicate và counter >0 trong .dat | Mọi yêu cầu của feature đều đúng |
| Test PASS | Các điều kiện tự kiểm tra trong bài đều vượt qua | Self-check không có lỗi hoặc không bỏ sót |
| Dual self-check | Cùng ELF tự kiểm tra qua trên cả RTL và Spike | Hai luồng lệnh/kết quả giống nhau |
| Trace match scoped | Chuỗi PC/opcode/privilege/GPR/FPR khớp trong phạm vi đã nêu | Full CSR, PTE, memory/trap equivalence và functional signoff |

Tự code test có thể sai. Guard hiện có: hai simulator độc lập, ELF/tohost validation, hash sources, expected constants, kiểm tra native coverage schema. Bổ sung cần thiết: review expected theo spec/FL, negative test cố ý làm sai để chắc self-check bắt được, kiểm tra collector/sampling, cấu hình ISS giống DUT, không bỏ mismatch và không coi exit0 là equivalence. Chưa chạy negative mutation của tất cả self-check trong phiên này.

Qwen là model ra quyết định, Ollama là chương trình phục vụ model trên Windows. FusionDV ở WSL đưa JSON tóm tắt coverage thiếu, backend được phép, feedback và kinh nghiệm vào prompt. Model trả một action; Python kiểm tra và thực thi. Trọng số model không tự được cộng/trừ hay học thêm qua mỗi lần chạy. Nếu muốn reward: cần định nghĩa reward ngoài model, thí dụ số bin mới đo được trên thời gian, phạt lỗi/timeout, rồi lưu history cho policy. Chất lượng Qwen 4B phải đo bằng benchmark cùng ngân sách; một response hợp lệ chưa chứng minh quyết định tốt.

Directed tests giúp mở các cơ chế khó và kiểm tra hạ tầng. FusionDV tiếp tục tìm phối hợp operand/sequence/state, chọn backend theo lỗ hổng và phản hồi. Không có ngưỡng 50% bắt buộc mới chạy được Agent và không có bảo đảm đóng đủ coverage. Phải xét reachable/unsupported bins và chất lượng collector.

So sánh khoa học E2/E3: cùng snapshot E0 856/2275, cùng ISA/config, seeds/budget, oracle và merge policy; nhiều repetitions. Tiếp tục closure thực dụng: có thể lấy logical observed 1240/2275 làm starting state, nhưng gắn nhãn phạm vi và không trộn với baseline của benchmark. Orchestrator legacy 506 phải được chuyển sang baseline mới bằng cấu hình/provenance rõ ràng trước campaign chính thức.

Bước tiếp theo: đồng bộ ISA/misa và phân loại mismatch SFENCE có chủ đích; giữ trace gate; chuyển baseline orchestrator; chạy pilot ngắn rồi E2/E3. +384 bin directed hiện có không được ghi thành cải thiện của Agent.
