# Feedback và planner v1.15

`tools/cva6_feedback_plan_v115.py` tạo feedback riêng từ DUT run v1.15 đã hoàn tất.
Không ghi đè cumulative report hay experience memory. Không generate, không DUT,
không merge. Planner v114 và runner v114 giữ nguyên.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 -m py_compile tools/cva6_feedback_plan_v115.py tools/test_cva6_feedback_plan_v115.py
python3 -m unittest discover -s tools -p test_cva6_feedback_plan_v115.py
python3 tools/cva6_feedback_plan_v115.py
python3 tools/cva6_feedback_plan_v115.py --llm --llm-timeout 180
```

Mỗi lần tạo `experiments/cva6_closure/round1h/feedback-v115-UTC-UUID/`.
Feedback được kiểm tra từ native coverage bằng bridge hiện có: SHA inputs,
coverage SHA, completion rc0 + marker, cùng bin universe, native baseline khớp
toàn bộ counts với JSON report. Recompute delta rồi so với DUT result đã lưu.
Official baseline vẫn 506/2275. 44 candidate new bins không phải cumulative gain
đã merge. 185 baseline hits vắng trong testcase riêng không phải regression.
Target max_signed vẫn 0; diagnostic không merge, equivalence NOT_CHECKED.

Planner v114 CLI hiện gửi feedback=None trong lời gọi Qwen. Wrapper v115 dùng
hàm bridge hiện có và truyền feedback đã xác minh trực tiếp vào Qwen, giữ
nguyên file v114 để bảo toàn provenance của plan/generator/DUT trước đó.

Candidate mới VERIFY_M_EXACT_OPERAND_INTERFACE chỉ là static capability audit:
đọc source/config DRVFuzz xem có API operand constraint/initialization hỗ trợ;
xác định cách chứng minh register dataflow tới MUL nhận 0x7fffffffffffffff.
Nếu chưa hỗ trợ thì báo gap và đề xuất adapter reviewable. Không khẳng định
interface đã tồn tại, không tái dùng diagnostic làm Agent testcase.

Các candidate trước vẫn có trong allowlist; response phải qua validator.
qwen_response.json là response thô không thực thi; qwen_plan.json chỉ xuất hiện
khi validation đạt. Schema v1.15 và execution_ready=false không phải đầu vào
execute của runner v114. Nếu Qwen lỗi, giữ candidates/feedback để xem lại.
