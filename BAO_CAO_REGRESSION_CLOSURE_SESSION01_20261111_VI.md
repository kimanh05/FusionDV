# Closure regression session01 — thực thi bị chặn hạ tầng

Đã thực thi thật,0model calls, output r7/closure/regression_20261111_session01. Không chạy E0. Resources đầu phiên3054MiB available RAM,1606MiB free swap.

|Backend|Attempt|Kết quả|Gain|
|---|---:|---|---:|
|RISC-V DV PyFlow|1 completed generation attempt|riscv_arithmetic_basic_test generation timeout30s; chưa có DUT|0|
|DRVFuzz|1|Generator thành công; DUT abort trước testcase, remote_bitbang socket Operation not permitted|0|
|Cascade|0|Không chạy vì dùng cùng simulator bị chặn socket|chưa đo|

Không có testcase hoàn tất DUT+Spike replay, không có PASS-qualified gain hay plan-admitted gain. R7 recorded raw1664/1935,validated1539/1935, baseline qualified vẫnUNKNOWN. Chưa đạt1742, chưa kết luận plateau. Không cộng các diagnostic native hits hay mismatch. Không promotion checkpoint.

Runner mới r7/closure/regression_batch/run.py: tuần tự,20case/backend theo seed701+,0GPT calls,90s campaign/testcase,max1attempt,outer125s/testcase,30min/launch, continuous RAMavailable2GiB/swapfree1GiB watchdog,2GiB virtual-address/process. Completed case skipped, incomplete evidence preserved/skipped, no overwrite. Generator failure switches backend, simulator startup infrastructure failure stops. Per-case logs/events/summary; progress atomic unique sets. Driver syntax validated; live path exercised on timeout and socket abort. Không tuyên bố resume/acceptance production đã được đầy đủ test.

Lệnh resume từ normal WSL terminal có quyền socket (không cần API/model):
```
cd /home/kiman/fusiondv-r7-wip
python3 r7/closure/regression_batch/run.py --arms drvfuzz cascade --out r7/closure/regression_20261111_session01
```

Run đã ghi drvfuzz_00 và riscv_dv_00 là completed attempts, resume không chạy lại. Cần kiểm tra scope CSR của upstream generated ELFs trước khi công nhận PASS-qualified, main capability routing không phải exact scope proof. Runner chỉ union legacy recorded raw và validated; không tự cấp plan admission. Các chính sách raw historical baseline được giữ rõ. Chưa có báo cáo bins>90 vì mục tiêu chưa đạt. CLI được xác minh bằng --help bản cài hiện tại; có arm riscv_dv. Không sửa production,RTL/Spike/sampler/checkpoint; chỉ thêm runner/output/report. Không còn background job do phiên này khởi động.
