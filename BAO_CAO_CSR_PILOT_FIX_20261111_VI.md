# CSR pilot fix và memory-boundary preflight

Chỉ sửa pilot, tests, README; không chạy compile/simulator/solver/model. Backup tại r7/review/csr_pilot_fix_20261111/backup. Giữ nguyên live01 và prepared cũ; đó là historical artifacts, không phải target đang phát sinh.

## CSR scope thực thi

Allowlist hẹp: 0x305 mtvec (setup trap-to-fail),0x340 mscratch (M-mode storage readback). RTL frozen csr_regfile và nhóm CSR chuẩn trong verification plan hỗ trợ hai CSR này. Không tuyên bố đây là toàn bộ CSR của core. Generator chỉ có contract storage cho mscratch; mtvec không được dùng như storage target. Custom0x7C0–0x7C4, debug và mọi CSR khác mặc định reject, chờ contract riêng.

0x7C3/0x7C4 đã bỏ khỏi generator hiện tại. TP045/FL080 vẫn mâu thuẫn scope directed cũ: cần quyết định riêng nếu muốn mở lại, không sửa1935 hoặc checkpoint. priority30 lịch sử giữ nguyên,20 custom entries tạm hoãn theo báo cáo scope.

## Exit và acceptance

Runner trả2 khi admission WITHHELD. DUT completion không đủ: sidecar kiểm exit/status DUT+Spike, raw tohost[1,1], gate, blockers, required checker statuses và mọi FAIL. Thiếu field không PASS. Không còn review boolean có thể blanket-admit raw hits. Hiện chưa có per-target sampling evidence checker, nên ngay cả CHECKS_PASS_ADMISSION_PENDING cũng exit2; chưa có path auto-admit coverage. Đây là giới hạn rõ ràng, chưa hoàn thành bộ acceptance production.

Negative tests: outside-scope/custom CSR, unsupported storage contract, boolean waiver, thiếu evidence, trap checker FAIL, tohost fail, Spike fail, gate withheld và live01 thực tế. Backup cho phép rollback nguồn mà không đụng dữ liệu.

## 10 targets memory: không có target đủ điều kiện hiện tại

Mỗi dòng dưới bao gồm đúng2 target R và W trong priority30. Candidate instruction LB/SB (alignment1), M-mode; không dùng misalignment để thay ý nghĩa boundary. Expected peripheral success không xác lập vì không có slave; expected access fault cũng chưa là contract hợp lệ của feature.

| Target pair | Sampler base | Testbench thực tế | Quyết định |
|---|---:|---|---|
| CC_start_x_R/W |0x08000000|Không có CC slave|Hoãn; không giả cache-controlled region tồn tại|
| UART_start_x_R/W |0x10020000|UART tại0x10000000 length0x1000; target ngoài window|Hoãn; không đổi địa chỉ thành UART thật rồi tuyên bố hit bin cũ|
| clock_start_x_R/W |0x00100000|Không có clock slave|Hoãn|
| peripheral_start_x_R/W |0x00001000|Ngoài Debug window0..0xfff; không có slave peripheral tương ứng|Hoãn|
| reset_start_x_R/W |0x00110000|Không có reset slave|Hoãn|

Nguồn: r7/build/src-r7/corev_apu/tb/ariane_soc_pkg.sv:20–75 và ariane_testharness.sv address routing; frozen memory_map sampler trong audit271. OL-PLATFORM, TL-HARNESS và SI-UNMAPPED ảnh hưởng: AXI error không đảm bảo DUT trap giống Spike. PMP denied trước bus có thể tạo request/trap bin nhưng không chứng minh peripheral functional PASS; không dùng thủ thuật đó khi chưa chốt plan.

Các vùng có model: RAM base0x80000000 (SoC range1GiB, backing/harness resource cần kiểm riêng), BOOTROM0x10000 length0x10000 (read/execute, không giả writable), CLINT0x02000000 length0xc0000, PLIC0x0c000000 length0x3ffffff. Peripheral register offsets/side effects không phải mọi byte trong range đều hợp lệ; Spike platform còn khác. Chúng không trùng10 targets trên. Có thể chọn exact hole mới trong nhóm này ở bước sau, nhưng chưa có preflight để chuẩn bị live target mới trong lượt này.

## Đề xuất tiếp theo

Chọn0/10 target, thay vì tạo testcase với giả định thiết bị. Chưa có lệnh closure live đủ căn cứ để khuyến nghị. Nếu cần kiểm cơ chế runner riêng, command diagnostic mscratch nằm trong README:1attempt,0GPT,100s outer,15s compile,30s mỗi replay,2GiB address-space/process và RAM/swap preflight. Đây không phải coverage closure và sẽ exit2 khi admission còn pending. Nên ưu tiên bổ sung evidence checker offline trước lệnh diagnostic này.

Files sửa: r7/closure/csr_pilot/{pilot.py,test_pilot.py,README.md}. Files mới: báo cáo này, backup và logs trong r7/review/csr_pilot_fix_20261111. 6 unit tests PASS;12 historical accounting regression tests PASS. Không có gain mới được đo.
