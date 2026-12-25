# Benchmark CVA6 v121 — số đo sơ bộ

Baseline chính thức 506/2275; không merge. Mỗi nhánh bắt đầu từ baseline, không đọc ledger/memory phát triển. DATA không có seed CLI: chỉ tái lập DUT bằng corpus ELF đã lưu; không coi trial là seeded generation. Không kết luận ưu thế Qwen từ một trial. Chi phí tiền/điện không đo; thời gian và token Ollama được lưu.

|Arm|Trial|Attempts|Generated|Valid|DUT completed|New-HIT tests|Candidate hit|New unique|Seconds|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|E5|0|30|8|8|8|8|637|131|991.56|

E0: DISABLED — có log PyFlow Round1G nhưng chưa chứng minh toàn bộ merged baseline là riscv-dv-only, chưa có adapter E0 được kiểm chứng.
E5: nhánh riêng, dùng Qwen DATA/SEQUENCE; chỉ gọi bounded JALR proxy khi 5 test hoàn tất liên tiếp không tăng bin và target duy nhất chưa HIT trong chính arm. Target đã HIT thì SKIP; không nhập lịch sử phát triển. Không phải BMC full-core.

Các bin tăng là HIT_CANDIDATE; DUT completion và Spike completion không chứng minh tương đương kiến trúc. Đếm attempt gồm cả lỗi; lỗi không cộng coverage. Wall time gồm kiểm tra mỗi test, Qwen, generator/compile, simulation và đọc coverage; preflight toàn campaign và thời gian vẽ báo cáo chưa tính vào từng arm.