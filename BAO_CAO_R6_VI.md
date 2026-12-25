# FusionDV R6 · CVA6 PULP WT

**Trạng thái ngày 06/11/2026.** Ubuntu đã khởi động lại thành công sau `wsl --shutdown`. Cặp đối chiếu phát hành gồm hai lượt Qwen thật và hai lượt deterministic đã chạy qua DUT/Spike. ZIP được xuất sau bước xác minh trên bản giải nén Linux mới.

## Phạm vi

Checkpoint WT sau R3 có 2.020 bin applicable, 1.664 observed và 1.621 validated. R6 tách thành workspace riêng. Gói nguồn R5, lịch sử R3–R5, E0 và C70 được giữ nguyên.

R6 nạp 89 dòng Coverage Matrix, 82 feature và 46 mục Testplan cùng quy ước đồng mô phỏng của Testplan. Bản ghi giữ tên tệp, dòng và SHA-256. Crosswalk có 40 dòng COV có liên kết một phần và 49 dòng COV chưa ánh xạ tới 399 native hole. Liên kết một phần dựa trên tên covergroup và coverpoint hoặc thành phần của cross. Chưa xác minh được ánh xạ tương đương hoàn toàn giữa hai bản DUT.

Coverage Matrix mô tả VtCPU, cấu hình `cv64a6_sc_imafdc_sv39_wb` và nhiều sampler dự kiến `TBD`. Các trạng thái như `Not Started` thuộc tài liệu lập kế hoạch. Mọi số liệu thực nghiệm trong báo cáo đến từ native sampler CVA6 PULP WT và checkpoint đã ghim.

Chỉ mục giữ 68 lượt chạy WT từ ZIP, Work và thư mục WSL R5, sau khi gộp 62 bản sao. Mỗi lượt có liên kết tới feedback, cấu hình, summary và SHA-256. Lịch sử thiếu artifact hoặc trường dữ liệu được biểu diễn bằng `null`. Context live chỉ lấy các lượt lịch sử tương thích checkpoint `WT_R3_FINAL` và baseline `[1664, 1621]`. Các đường dẫn held-out, E0, C70 và benchmark bị loại khỏi việc truy xuất.

## Phân quyền quyết định

Python ghép COV, FL và TP, truy xuất predicate và provenance của sampler, cung cấp lịch sử cùng khả năng thực tế của các backend. Qwen hoặc Claude chọn native ID và viết phân tích, stimulus, kỳ vọng hit, oracle và đánh đổi. Quyết định có trích dẫn ngoài gói bằng chứng hoặc binding không hợp lệ sẽ bị từ chối. Các đề xuất `NEEDS_GENERATOR`, `NEEDS_HARNESS` và `NEEDS_ORACLE` được lưu riêng và không phát sinh credit.

Gói truy xuất chỉ giữ tối đa ba target mỗi vòng, cache chỉ mục đã đọc, và kiểm SHA chỉ mục ở mỗi vòng. Mỗi gói ghi SHA của chỉ mục và SHA nội dung. Lịch sử rút gọn giữ ID lượt chạy, nguồn, gate, delta và quan hệ exact hoặc backend-only. Hai gói dựng từ checkpoint và lịch sử deterministic đã lưu giảm từ 9.338 xuống 7.773 byte và từ 11.170 xuống 10.208 byte, đo trên JSON compact trước khi adapter thêm chỉ dẫn. Python trả lỗi có giới hạn lượt thử nếu Agent báo thiếu oracle/harness cho target đã có binding. Trạng thái `BLOCKED_NEEDS_EXTENSION` giữ các trường hợp cần mở rộng khi chưa phân loại cụ thể được.

R6 thêm hai binding DirectedFP cho `FCVT.D.S` và `FCVT.S.D`. Chúng dùng +1,5 biểu diễn chính xác ở cả hai format, bật FS, xóa fflags, so bit kết quả và kiểm tra fflags bằng assembly. Bộ chạy kiểm ELF, native target, trace CVA6–Spike trước first tohost và gate nghiêm ngặt của WT. Các tuyến DRVFuzz và Cascade trong R5 cung cấp lịch sử thăm dò theo profile. Chúng chưa có binding điều khiển operand cho các bin biên. BMC tiếp tục yêu cầu property đã đăng ký và qua preflight. Claude được kiểm qua mock.

## Kết quả replay định hướng

Nhánh deterministic dùng cùng giới hạn 2 vòng, 30.000 cycle mỗi lần thử và cùng checkpoint như nhánh Qwen. Hai lượt `FCVT.D.S` và `FCVT.S.D` đều hit đúng native ID, hoàn tất với first tohost bằng 1 và qua `PASS_SCOPED`. Tổng 742 cycle. Observed giữ nguyên 1.664. Validated tăng 2 từ 1.621 lên 1.623 trên 2.020 vì cả hai bin đã có raw hit ở checkpoint. Kết quả này đo khả năng của binding định hướng cùng oracle.

Lượt deterministic lịch sử có wall time 8,170 giây với 2 lần thử. Hai bin được xác nhận sau khoảng 4,920 và 8,149 giây tính theo tổng thời gian từng vòng. Tốc độ quy đổi của riêng lượt này là 881,27 bin validated/giờ. Cặp đối chiếu live dùng lượt deterministic mới trên cùng bản giải nén và cùng ngân sách với Qwen.

### Quyết định Qwen thật trên Windows

`qwen3:4b-instruct` nhận gói bằng chứng ở checkpoint WT rồi chọn `cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S`. Quyết định đã qua bộ kiểm schema và trích dẫn. Qwen dùng `COV-029`, `FL-023`, `TP-014`, `src/cov/d_ext_cov.sv:97@5848b6e950cc` và `RUN-c177c405285037e5`. Lượt lịch sử này qua gate nhưng có delta rỗng và chưa xác nhận nhắm đúng bin. Qwen đề xuất +1,5, kiểm bit kết quả và fflags, rồi so với Spike.

Qwen đánh dấu `NEEDS_ORACLE` dù packet đã có binding và oracle cho testcase đó. Quyết định được lưu dưới dạng đề xuất. Không có replay hay credit từ quyết định Qwen này. Phản hồi trực tiếp đầu tiên cũng được giữ lại, với trạng thái bị từ chối do trích dẫn sai định dạng và lẫn target. Bản kiểm tiếp theo giới hạn tập ID hợp lệ trong schema và chuyển lỗi kiểm tra lại cho Agent.

Probe mới `qwen-r6-compact-live` gửi gói Windows trực tiếp 8.226 byte sau khi adapter thêm danh sách trích dẫn. Ollama nhận truy vấn danh sách model, nhưng truy vấn sinh kế hoạch dừng ở giới hạn 240 giây. Adapter ghi `TimeoutError` sau 240,266 giây và không có quyết định hay replay từ probe này. Probe cũ trả JSON sau 237,907 giây. Hai probe dùng cấu hình khác nhau và chỉ đo lập kế hoạch, nên chưa có căn cứ để kết luận gói rút gọn cải thiện độ trễ.

Probe JSON ngắn độc lập sau đó nhận đúng `{"ok":true}` trong 14,515 giây, với 12,726 giây nạp model, 16 token đầu vào và 6 token đầu ra. Windows ghi khoảng 1,9 GiB RAM khả dụng lúc nạp model. Nhật ký Ollama của probe 240 giây ghi tác vụ bị hủy tại deadline, chưa tách được thời gian xử lý prompt và thời gian sinh của tác vụ đó. Adapter giữ toàn bộ provenance trên đĩa và gửi dạng rút gọn hơn gồm predicate, binding, ID tài liệu, lịch sử và SHA gói. Giới hạn thời gian chờ giữ nguyên.

Bản đối chiếu live chạy tuần tự trên cùng máy và cùng bản giải nén Ubuntu, từ checkpoint WT R3-final `1664/1621`. Cả hai nhánh dùng tối đa 2 vòng, 900 giây, 30.000 cycle mỗi vòng, 90 giây mỗi bước replay và 240 giây mỗi yêu cầu model. Hai nhánh khởi tạo lại checkpoint độc lập. Cùng một bin được xác nhận ở hai nhánh vẫn là một bin khi báo cáo coverage, và lượt qua gate với delta rỗng có gain bằng 0.

Trong lần thử live đầu tiên sau khôi phục, Qwen trả kết quả có cấu trúc sau 208,863 và 150,454 giây. Cả hai đề xuất đều chọn `FCVT_D_S` và lặp lại các tham số của binding trong trường tùy chỉnh, nên validator từ chối trước khi chạy DUT. Trong lần sửa schema, Agent mô tả các tham số trong đề xuất, còn adapter lấy điều khiển thực thi từ binding đã đăng ký. Log và phản hồi của lần thử đầu được giữ riêng trong workspace.

Lần phản hồi 208,863 giây có 22,932 giây nạp model, 84,762 giây xử lý prompt 1.730 token và 94,599 giây sinh 343 token. Số đo cho thấy chi phí xử lý và sinh token có thể tiêu hết ngân sách với gói dài hơn, trong khi probe ngắn vẫn hoạt động. Tác vụ cũ hết hạn không có bộ đếm thời gian đầy đủ để quy chính xác từng phần.

Tái lập trên thư mục mới so SHA của ảnh ELF được nạp, SHA native coverage, native ID và trace. SHA toàn bộ ELF vẫn được kiểm đối với từng lượt. Khi build lại, GCC có thể thay tên tệp `cc*.o` trong bảng ký hiệu, tạo SHA toàn tệp khác dù phần chương trình được nạp giống nhau.

## Cặp đối chiếu dùng cho bản phát hành

| Nhánh | Lượt DUT/Spike | Observed cuối | Validated cuối | Wall time | Tới FCVT_D_S | Tới FCVT_S_D | Bin validated/giờ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Deterministic | 2 | 1.664 | 1.623 | 8,147 s | 5,231 s | 8,128 s | 883,76 |
| Qwen Windows Ollama | 2 | 1.664 | 1.623 | 313,534 s | 148,272 s | 313,502 s | 22,96 |

Mỗi nhánh tăng 2 bin validated và 0 bin observed. Mỗi bin qua `PASS_SCOPED` với đúng native ID, 17 commit DUT/Spike trùng nhau, first tohost bằng 1 và 371 cycle. Hai nhánh có cùng SHA ảnh chương trình được nạp và cùng SHA native coverage theo target. Qwen gọi model đúng hai lần, mất 142,825 và 157,793 giây. Hai lượt dùng lần lượt 1.729/298 và 2.212/297 token vào/ra. Prompt, JSON trả về và phản hồi thực thi nằm trong `evidence/r6/r6-windows-ollama`.

Cặp thử này cho thấy deterministic nhanh hơn khi hai binding đã có sẵn và cả hai nhánh tìm cùng hai bin. Thời gian Qwen gồm nạp và suy luận model. Đây là một cặp chạy trên một máy với thứ tự cố định, nên tỷ lệ bin/giờ chỉ mô tả hai lượt này. Cặp thử chưa đo lợi thế của Agent khi phải thiết kế binding cho một hole mới. Claude chỉ được kiểm bằng mock trong bộ regression.

Regression Linux đạt 29/29. Resume của cả hai nhánh kiểm lại 82 SHA artifact. Bản sao deterministic có `native_bins.json` bị sửa bị từ chối khi resume. Lượt deterministic độc lập tái tạo được SHA ảnh load, SHA native coverage và delta. Xem `evidence/r6/reproducibility.log`, `environment.log` và `comparison.json`.

### Kiểm chứng và phần còn mở

- Bản giải nén WSL đã qua 27 regression. Sau lần sửa schema và phản hồi, 10 bài test tập trung chạy qua trên Windows. Chỉ mục dựng hai lần có cùng SHA-256 `216cb074c0763b1bb1800161ed0b8f8d93007c163f5a5ef2370ccb31c6e8b52e`.
- Đã đối chiếu lại 38 hash artifact từ hai lượt deterministic, 17 commit trùng khớp mỗi lượt và đúng một native ID mới được validate mỗi lượt.
- Kiểm tra Windows hiện tại đọc trực tiếp 4.045 mục ZIP R5 theo SHA manifest, kiểm SHA ba tài liệu nguồn và chạy 29 regression. C70 được kiểm riêng bằng SHA và số đếm đã ghim. Trình đọc resume của R6 chạy trên bản sao hai vòng deterministic, kiểm 38 SHA và dựng lại 1.664 observed / 1.623 validated. Sau khi thêm một byte vào bản sao `native_bins.json`, resume trả `Resume evidence mismatch`. Đây là kiểm tra đọc lại artifact, chưa chạy lại DUT.
- Ubuntu WSL từng báo `HCS_E_CONNECTION_TIMEOUT` khi mở shell, kể cả sau khi dừng riêng distro. Lần kiểm tra tiếp theo, `WslService`, `vmcompute` và `hns` đều chạy. `wsl --shutdown` thoát mã 0 và `wsl -d Ubuntu --exec /bin/true` sau đó cũng thoát mã 0. Chưa có sự kiện đủ cụ thể để quy lỗi HCS cho một thành phần Windows.

## Chạy lại

`compile_index_r6.sh` xây chỉ mục hai lần và so byte. `check_r6_offline.py` kiểm artifact đã lưu. `run_fresh_r6.sh` giải nén R5 vào thư mục WSL mới, kiểm SHA, áp dụng mã R6, chạy regression và chạy hai nhánh cùng ngân sách. `verify_replay_r6.sh` kiểm resume, kiểm từ chối artifact bị sửa và phát lại nhánh deterministic. Xem thêm `README_R6_VI.md`. Bên trong bản giải nén có thể dùng:

```bash
bash run.sh campaign --post-r3 --wt-evidence wt_evidence.json \
    --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 \
    --provider windows-ollama --out runs/qwen
bash run.sh campaign --post-r3 --wt-evidence wt_evidence.json \
    --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 \
    --provider deterministic --out runs/deterministic
```

Đọc `selector_context.json`, `decision_*.json`, `feedback.json` và `summary.json` trong thư mục của từng nhánh để đối chiếu. Chế độ mặc định dừng khi provider dùng hết lượt thử. `--agent-fallback ranked` là fallback tùy chọn và ghi nguồn quyết định riêng.

