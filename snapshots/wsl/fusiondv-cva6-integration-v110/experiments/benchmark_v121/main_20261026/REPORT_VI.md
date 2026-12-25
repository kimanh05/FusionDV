# Benchmark CVA6 v121 — số đo sơ bộ

Baseline chính thức 506/2275; không merge. Mỗi nhánh bắt đầu từ baseline, không đọc ledger/memory phát triển. DATA không có seed CLI: chỉ tái lập DUT bằng corpus ELF đã lưu; không coi trial là seeded generation. Không kết luận ưu thế Qwen từ một trial. Chi phí tiền/điện không đo; thời gian và token Ollama được lưu.

|Arm|Trial|Attempts|Generated|Valid|DUT completed|New-HIT tests|Candidate hit|New unique|Seconds|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|E1|0|30|30|30|30|26|680|174|1145.59|
|E2|0|23|23|23|23|19|659|153|6454.13|
|E3|0|30|30|30|30|24|704|198|1237.67|
|E4|0|30|9|9|9|9|634|128|1210.89|

E0: DISABLED — có log PyFlow Round1G nhưng chưa chứng minh toàn bộ merged baseline là riscv-dv-only, chưa có adapter E0 được kiểm chứng.
E5: DEFERRED — target JALR đã được quan sát trong lịch sử phát triển, chưa chắc trong baseline hoặc từng arm mới. Runner này chưa có arm formal biệt lập được kiểm chứng; không gọi BMC hoặc công bố E5. Không nhập HIT từ lịch sử phát triển.

Các bin tăng là HIT_CANDIDATE; DUT completion và Spike completion không chứng minh tương đương kiến trúc. Đếm attempt gồm cả lỗi; lỗi không cộng coverage. Wall time gồm kiểm tra mỗi test, Qwen, generator/compile, simulation và đọc coverage; preflight toàn campaign và thời gian vẽ báo cáo chưa tính vào từng arm.